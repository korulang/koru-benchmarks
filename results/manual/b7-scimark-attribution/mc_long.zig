// Access compiler flags via the per-user compiler_env module
const CompilerEnv = @import("compiler_env").CompilerEnv;

pub const panic = if (@import("builtin").mode == .Debug)
    @import("std").debug.FullPanic(@import("std").debug.defaultPanic)
else
    @import("std").debug.simple_panic;


const __koru_bare = struct {
    extern fn posix_memalign(memptr: *?*anyopaque, alignment: usize, size: usize) c_int;
    extern fn free(ptr: ?*anyopaque) void;
    fn bareAlloc(_: *anyopaque, len: usize, alignment: @import("std").mem.Alignment, _: usize) ?[*]u8 {
        var p: ?*anyopaque = null;
        const a = @max(alignment.toByteUnits(), @sizeOf(usize));
        if (posix_memalign(&p, a, len) != 0) return null;
        return @ptrCast(p);
    }
    fn bareResize(_: *anyopaque, _: []u8, _: @import("std").mem.Alignment, _: usize, _: usize) bool { return false; }
    fn bareRemap(_: *anyopaque, _: []u8, _: @import("std").mem.Alignment, _: usize, _: usize) ?[*]u8 { return null; }
    fn bareFree(_: *anyopaque, memory: []u8, _: @import("std").mem.Alignment, _: usize) void { free(@ptrCast(memory.ptr)); }
    const vtable = @import("std").mem.Allocator.VTable{ .alloc = bareAlloc, .resize = bareResize, .remap = bareRemap, .free = bareFree };
    const allocator = @import("std").mem.Allocator{ .ptr = undefined, .vtable = &vtable };
};
const __koru_backing = if (@import("builtin").link_libc) @import("std").heap.c_allocator else if (@import("builtin").os.tag == .freestanding and !@import("builtin").cpu.arch.isWasm()) __koru_bare.allocator else @import("std").heap.page_allocator;
const __koru_leak_mode = false;
var __koru_gpa: @import("std").heap.DebugAllocator(.{ .stack_trace_frames = 16 }) = .init;
fn __koru_deref_value(x: anytype) if (@typeInfo(@TypeOf(x)) == .pointer and @typeInfo(@typeInfo(@TypeOf(x)).pointer.child) == .array) @typeInfo(@TypeOf(x)).pointer.child else @TypeOf(x) {
    if (@typeInfo(@TypeOf(x)) == .pointer and @typeInfo(@typeInfo(@TypeOf(x)).pointer.child) == .array) return x.*;
    return x;
}
fn __koru_adapt_produce(x: anytype) if (@typeInfo(@TypeOf(x)) == .array) *const @TypeOf(x) else @TypeOf(x) {
    if (@typeInfo(@TypeOf(x)) == .array) return __koru_materialize_array(x);
    return x;
}
const __koru_use_mmap_cow = @import("builtin").os.tag != .freestanding and @import("builtin").os.tag != .windows and !@import("builtin").cpu.arch.isWasm();
const __KORU_COW_ARENA_CAP: usize = 512 * 1024 * 1024;
const __KORU_COW_MAX_CHUNKS: usize = 32;
var __koru_cow_chunks: [__KORU_COW_MAX_CHUNKS]struct { base: usize, pos: usize } = undefined;
var __koru_cow_chunk_count: usize = 0;
var __koru_cow_base: usize = 0;
var __koru_cow_pos: usize = 0;
var __koru_cow_end: usize = 0;
var __koru_mat_owner: @import("std").AutoHashMapUnmanaged(usize, usize) = .{};
var __koru_mat_arena: @import("std").heap.ArenaAllocator = undefined;
var __koru_mat_arena_ready: bool = false;
fn __koru_cow_init_chunk() void {
    if (__koru_cow_chunk_count > 0) __koru_cow_chunks[__koru_cow_chunk_count - 1].pos = __koru_cow_pos;
    if (__koru_cow_chunk_count >= __KORU_COW_MAX_CHUNKS) @panic("koru: cow arena chunks exhausted");
    const mem = @import("std").posix.mmap(null, __KORU_COW_ARENA_CAP, @import("std").posix.PROT.READ | @import("std").posix.PROT.WRITE, .{ .TYPE = .PRIVATE, .ANONYMOUS = true }, -1, 0) catch @panic("koru: cow arena mmap failed");
    const base = @intFromPtr(mem.ptr);
    __koru_cow_chunks[__koru_cow_chunk_count] = .{ .base = base, .pos = base };
    __koru_cow_chunk_count += 1;
    __koru_cow_base = base;
    __koru_cow_pos = base;
    __koru_cow_end = base + __KORU_COW_ARENA_CAP;
}
inline fn __koru_cow_in_arena(addr: usize) bool {
    if (addr >= __koru_cow_base and addr < __koru_cow_pos) return true;
    if (__koru_cow_chunk_count > 1) {
        for (0..__koru_cow_chunk_count - 1) |i| {
            const c = __koru_cow_chunks[i];
            if (addr >= c.base and addr < c.pos) return true;
        }
    }
    return false;
}
inline fn __koru_cow_alloc(comptime T: type, owner_key: usize) *T {
    const alignment: usize = @max(@alignOf(T), 16);
    if (__koru_cow_pos == 0) __koru_cow_init_chunk();
    var p = (__koru_cow_pos + 16 + (alignment - 1)) & ~(alignment - 1);
    if (p + @sizeOf(T) > __koru_cow_end) {
        __koru_cow_init_chunk();
        p = (__koru_cow_pos + 16 + (alignment - 1)) & ~(alignment - 1);
    }
    @as(*usize, @ptrFromInt(p - 16)).* = owner_key;
    __koru_cow_pos = p + @sizeOf(T);
    return @ptrFromInt(p);
}
inline fn __koru_mat_create(comptime T: type, owner_key: usize) *T {
    if (comptime __koru_use_mmap_cow) return __koru_cow_alloc(T, owner_key);
    if (!__koru_mat_arena_ready) { __koru_mat_arena = @import("std").heap.ArenaAllocator.init(@import("std").heap.page_allocator); __koru_mat_arena_ready = true; }
    const m = __koru_mat_arena.allocator().create(T) catch @panic("koru: oom");
    __koru_mat_owner.put(__koru_mat_arena.allocator(), @intFromPtr(m), owner_key) catch @panic("koru: oom");
    return m;
}
fn __koru_materialize_mut(x: anytype) if (@typeInfo(@TypeOf(x)) == .pointer and @typeInfo(@typeInfo(@TypeOf(x)).pointer.child) == .array) *@typeInfo(@TypeOf(x)).pointer.child else if (@typeInfo(@TypeOf(x)) == .array) *@TypeOf(x) else @TypeOf(x) {
    if (@typeInfo(@TypeOf(x)) == .pointer and @typeInfo(@typeInfo(@TypeOf(x)).pointer.child) == .array) {
        const m = __koru_mat_create(@typeInfo(@TypeOf(x)).pointer.child, 0);
        m.* = x.*;
        return m;
    }
    if (@typeInfo(@TypeOf(x)) == .array) {
        const m = __koru_mat_create(@TypeOf(x), 0);
        m.* = x;
        return m;
    }
    return x;
}
inline fn __koru_cow_disown_ptr(key: usize, owner_slot: usize) void {
    if (comptime __koru_use_mmap_cow) {
        if (__koru_cow_in_arena(key)) {
            const hdr = @as(*usize, @ptrFromInt(key - 16));
            if (owner_slot == 0 or hdr.* == owner_slot) hdr.* = 0;
        }
    } else {
        if (__koru_mat_owner.get(key)) |cur| {
            if (owner_slot == 0 or cur == owner_slot) _ = __koru_mat_owner.remove(key);
        }
    }
}
inline fn __koru_cow_disown(cell: anytype) void {
    const T = @typeInfo(@TypeOf(cell)).pointer.child;
    if (@typeInfo(T) == .@"struct") {
        inline for (@typeInfo(T).@"struct".fields) |f| {
            const FT = f.type;
            if (@typeInfo(FT) == .pointer and @typeInfo(@typeInfo(FT).pointer.child) == .array) {
                __koru_cow_disown_ptr(@intFromPtr(@field(cell.*, f.name)), @intFromPtr(&@field(cell.*, f.name)));
            }
        }
    } else if (@typeInfo(T) == .pointer and @typeInfo(@typeInfo(T).pointer.child) == .array) {
        __koru_cow_disown_ptr(@intFromPtr(cell.*), @intFromPtr(cell));
    }
}
inline fn __koru_assign(target: anytype, value: anytype) void {
    const T = @typeInfo(@TypeOf(target)).pointer.child;
    if (@typeInfo(T) == .pointer and @typeInfo(@typeInfo(T).pointer.child) == .array) {
        if (@typeInfo(@TypeOf(value)) == .pointer) {
            if (@typeInfo(T).pointer.is_const or !@typeInfo(@TypeOf(value)).pointer.is_const) {
                const old_key = @intFromPtr(target.*);
                const new_key = @intFromPtr(value);
                if (old_key != new_key) {
                    const slot = @intFromPtr(target);
                    __koru_cow_disown_ptr(old_key, slot);
                    if (comptime __koru_use_mmap_cow) {
                        if (__koru_cow_in_arena(new_key)) {
                            const hdr = @as(*usize, @ptrFromInt(new_key - 16));
                            if (hdr.* != 0 and hdr.* != slot) hdr.* = 0;
                        }
                    } else {
                        if (__koru_mat_owner.get(new_key)) |cur| {
                            if (cur != 0 and cur != slot) _ = __koru_mat_owner.remove(new_key);
                        }
                    }
                }
                target.* = value;
                return;
            }
        }
        target.* = __koru_materialize_mut(value);
        return;
    }
    if (@typeInfo(T) == .array and @typeInfo(@TypeOf(value)) == .pointer) {
        target.* = value.*;
        return;
    }
    target.* = value;
}
inline fn __koru_cow_elem(arr_ptr: anytype, idx: anytype) blk: {
    const P = @typeInfo(@TypeOf(arr_ptr)).pointer.child;
    const ArrT = if (@typeInfo(P) == .pointer) @typeInfo(P).pointer.child else P;
    break :blk *@typeInfo(ArrT).array.child;
} {
    const P = @typeInfo(@TypeOf(arr_ptr)).pointer.child;
    if (@typeInfo(P) == .pointer and @typeInfo(@typeInfo(P).pointer.child) == .array) {
        const key = @intFromPtr(arr_ptr.*);
        const owner_key = @intFromPtr(arr_ptr);
        const owned = if (comptime __koru_use_mmap_cow)
            (__koru_cow_in_arena(key) and @as(*const usize, @ptrFromInt(key - 16)).* == owner_key)
        else
            (__koru_mat_owner.get(key) == owner_key);
        if (!owned) {
            const m = __koru_mat_create(@typeInfo(P).pointer.child, owner_key);
            m.* = arr_ptr.*.*;
            arr_ptr.* = m;
        }
        return &@constCast(arr_ptr.*)[@intCast(idx)];
    }
    if (@typeInfo(P) == .array) {
        return &arr_ptr.*[@intCast(idx)];
    }
    _ = .{ arr_ptr, idx };
    unreachable;
}
inline fn __koru_write_same_value(old: anytype, value: anytype) bool {
    return switch (@typeInfo(@TypeOf(old))) {
        .int, .bool, .@"enum" => old == value,
        else => false,
    };
}
inline fn __koru_cow_elem_write(arr_ptr: anytype, idx: anytype, value: anytype) void {
    const P = @typeInfo(@TypeOf(arr_ptr)).pointer.child;
    const ii: usize = @intCast(idx);
    if (@typeInfo(P) == .pointer and @typeInfo(@typeInfo(P).pointer.child) == .array) {
        if (__koru_write_same_value(arr_ptr.*[ii], value)) return;
        __koru_assign(__koru_cow_elem(arr_ptr, ii), value);
        return;
    }
    if (@typeInfo(P) == .array) {
        if (__koru_write_same_value(arr_ptr.*[ii], value)) return;
        __koru_assign(&arr_ptr.*[ii], value);
        return;
    }
    unreachable;
}
fn __koru_materialize_array(x: anytype) *const @TypeOf(x) {
    const m = __koru_mat_create(@TypeOf(x), 0);
    m.* = x;
    return m;
}
fn __koruBacking() @import("std").mem.Allocator {
    if (comptime __koru_leak_mode) return __koru_gpa.allocator();
    return __koru_backing;
}
var __koru_leak_watch_started: @import("std").atomic.Value(bool) = .init(false);
fn __koru_leak_watch_maybe_start() void {
    if (comptime !__koru_leak_mode) return;
    if (__koru_leak_watch_started.swap(true, .acq_rel)) return;
    _ = @import("std").Thread.spawn(.{}, __koru_leak_watch, .{}) catch {};
}
fn __koru_leak_watch() void {
    var tick: usize = 0;
    while (true) : (tick += 1) {
        @import("std").Thread.sleep(5 * @import("std").time.ns_per_s);
        @import("std").debug.print("[koru-leak] outstanding allocs: {}\n", .{__koru_leak_count.load(.acquire)});
        if (tick % 12 == 11) {
            @import("std").debug.print("[koru-leak] GPA scan — sites still holding allocs:\n", .{});
            _ = __koru_gpa.detectLeaks();
        }
    }
}
var __koru_leak_count: @import("std").atomic.Value(usize) = .init(0);
var __koru_par_tasks: @import("std").atomic.Value(usize) = .init(0);
const __koru_par_CAP: usize = 128;
threadlocal var __koru_par_depth: usize = 0;
const __koru_par_DEPTH_CAP: usize = 7;
threadlocal var __koru_par_probe: usize = 0;
threadlocal var __koru_par_permit: usize = 0;
const __koru_par_PROBE: usize = 32;
const __koru_par_SIZE_FLOOR = 28;
fn __koru_par_fork_ok() bool {
    if (__koru_par_probe == 0) {
        __koru_par_probe = __koru_par_PROBE;
        __koru_par_permit = if (__koru_par_tasks.load(.monotonic) < __koru_par_CAP) __koru_par_PROBE else 0;
    }
    __koru_par_probe -= 1;
    if (__koru_par_permit == 0) return false;
    __koru_par_permit -= 1;
    return true;
}
var __koru_par_pool: @import("std").Thread.Pool = undefined;
var __koru_par_pool_ready: bool = false;
var __koru_par_pool_mtx: @import("std").Thread.Mutex = .{};
fn __koru_par_pool_ensure() *@import("std").Thread.Pool {
    __koru_par_pool_mtx.lock();
    defer __koru_par_pool_mtx.unlock();
    if (!__koru_par_pool_ready) {
        @import("std").Thread.Pool.init(&__koru_par_pool, .{ .allocator = @import("std").heap.smp_allocator }) catch @panic("koru: thread pool init failed");
        __koru_par_pool_ready = true;
    }
    return &__koru_par_pool;
}
fn __koru_alloc(ctx: *anyopaque, len: usize, alignment: @import("std").mem.Alignment, ret_addr: usize) ?[*]u8 {
    _ = ctx;
    __koru_leak_watch_maybe_start();
    const r = __koruBacking().rawAlloc(len, alignment, ret_addr);
    if (comptime @import("builtin").mode == .Debug or __koru_leak_mode) {
        if (r != null) _ = __koru_leak_count.fetchAdd(1, .monotonic);
    }
    return r;
}
fn __koru_resize(ctx: *anyopaque, memory: []u8, alignment: @import("std").mem.Alignment, new_len: usize, ret_addr: usize) bool {
    _ = ctx;
    return __koruBacking().rawResize(memory, alignment, new_len, ret_addr);
}
fn __koru_remap(ctx: *anyopaque, memory: []u8, alignment: @import("std").mem.Alignment, new_len: usize, ret_addr: usize) ?[*]u8 {
    _ = ctx;
    return __koruBacking().rawRemap(memory, alignment, new_len, ret_addr);
}
fn __koru_free(ctx: *anyopaque, memory: []u8, alignment: @import("std").mem.Alignment, ret_addr: usize) void {
    _ = ctx;
    __koruBacking().rawFree(memory, alignment, ret_addr);
    if (comptime @import("builtin").mode == .Debug or __koru_leak_mode) {
        _ = __koru_leak_count.fetchSub(1, .monotonic);
    }
}
const __koru_vtable = @import("std").mem.Allocator.VTable{ .alloc = __koru_alloc, .resize = __koru_resize, .remap = __koru_remap, .free = __koru_free };
pub fn koru_allocator() @import("std").mem.Allocator {
    return .{ .ptr = undefined, .vtable = &__koru_vtable };
}

pub inline fn __koru_intcast(comptime T: type, x: anytype) T {
    if (comptime (@import("builtin").mode == .Debug or @import("builtin").mode == .ReleaseSafe))
        return @as(T, @intCast(x));
    const dst = @typeInfo(T);
    const src = @typeInfo(@TypeOf(x));
    if (comptime (dst == .int and src == .int and dst.int.bits == src.int.bits and dst.int.signedness != src.int.signedness))
        return @as(T, @bitCast(x));
    return @as(T, @intCast(x));
}

fn __KoruPadI(comptime T: type) type {
    const V = switch (@typeInfo(T)) { .comptime_int => i64, .comptime_float => f64, else => T };
    return struct {
        v: V,
        width: usize,
        pub fn format(self: @This(), w: *@import("std").Io.Writer) @import("std").Io.Writer.Error!void {
            const rendered = @import("std").fmt.count("{d}", .{self.v});
            const pad = self.width -| rendered;
            for (0..pad) |_| try w.writeByte(' ');
            try w.print("{d}", .{self.v});
        }
    };
}
pub fn __koru_pad_i(width: usize, value: anytype) __KoruPadI(@TypeOf(value)) {
    return .{ .v = value, .width = width };
}

pub fn koru_leak_check() void {
    if (comptime @import("builtin").mode != .Debug) return;
    if (__koru_leak_count.load(.acquire) == 0) return;
    if (comptime @import("builtin").target.os.tag == .freestanding) {
        if (comptime @import("builtin").cpu.arch == .wasm32 or @import("builtin").cpu.arch == .wasm64) {
            @panic("KORU LEAK CHECK FAILED: the produced program leaked");
        } else {
            const __klc = struct { extern var stdout: ?*anyopaque; extern fn fputs(__s: [*:0]const u8, __st: ?*anyopaque) c_int; };
            var __lb: [128]u8 = undefined;
            const __lm = "KORU LEAK CHECK FAILED: allocations still outstanding at end of run: ";
            @memcpy(__lb[0..__lm.len], __lm);
            var __ln: usize = __lm.len;
            var __lv = __koru_leak_count.load(.acquire);
            var __ld: [20]u8 = undefined;
            var __lk: usize = 0;
            while (__lv > 0) : (__lk += 1) { __ld[__lk] = @intCast('0' + __lv % 10); __lv /= 10; }
            for (0..__lk) |__li| { __lb[__ln] = __ld[__lk - 1 - __li]; __ln += 1; }
            __lb[__ln] = '\n'; __ln += 1; __lb[__ln] = 0;
            _ = __klc.fputs(@as([*:0]const u8, @ptrCast(&__lb)), __klc.stdout);
            @trap();
        }
    } else {
        @import("std").debug.print("KORU LEAK CHECK FAILED: the produced program leaked count={d}\n", .{__koru_leak_count.load(.acquire)});
        @import("std").process.exit(1);
    }
}

pub const main_module = struct {
    const __KoruGridT_M = struct {
    v: [17]i64 = [_]i64{0} ** 17,
    const __koru_size: usize = 17;
    fn __koru_wide(v: anytype) i64 {
        return if (@TypeOf(v) == comptime_int) v else @intCast(v);
    }
    fn __koru_at(i_raw: anytype) usize {
        const i = __koru_wide(i_raw);
        if (i < 0 or @as(usize, @intCast(i)) >= 17) @panic("std/grid: index out of range for grid 'M' (size 17) - a grid is addressed by position, and wrapping is the program's to write as `% 17`");
        return @as(usize, @intCast(i));
    }
};
var __koru_grid_M: __KoruGridT_M = .{};
    const __KoruGridT_II = struct {
    v: [1]i64 = [_]i64{4} ** 1,
    const __koru_size: usize = 1;
    fn __koru_wide(v: anytype) i64 {
        return if (@TypeOf(v) == comptime_int) v else @intCast(v);
    }
    fn __koru_at(i_raw: anytype) usize {
        const i = __koru_wide(i_raw);
        if (i < 0 or @as(usize, @intCast(i)) >= 1) @panic("std/grid: index out of range for grid 'II' (size 1) - a grid is addressed by position, and wrapping is the program's to write as `% 1`");
        return @as(usize, @intCast(i));
    }
};
var __koru_grid_II: __KoruGridT_II = .{};
    const __KoruGridT_JJ = struct {
    v: [1]i64 = [_]i64{16} ** 1,
    const __koru_size: usize = 1;
    fn __koru_wide(v: anytype) i64 {
        return if (@TypeOf(v) == comptime_int) v else @intCast(v);
    }
    fn __koru_at(i_raw: anytype) usize {
        const i = __koru_wide(i_raw);
        if (i < 0 or @as(usize, @intCast(i)) >= 1) @panic("std/grid: index out of range for grid 'JJ' (size 1) - a grid is addressed by position, and wrapping is the program's to write as `% 1`");
        return @as(usize, @intCast(i));
    }
};
var __koru_grid_JJ: __KoruGridT_JJ = .{};
    const __KoruGridT_UNDER = struct {
    v: [1]i64 = [_]i64{0} ** 1,
    const __koru_size: usize = 1;
    fn __koru_wide(v: anytype) i64 {
        return if (@TypeOf(v) == comptime_int) v else @intCast(v);
    }
    fn __koru_at(i_raw: anytype) usize {
        const i = __koru_wide(i_raw);
        if (i < 0 or @as(usize, @intCast(i)) >= 1) @panic("std/grid: index out of range for grid 'UNDER' (size 1) - a grid is addressed by position, and wrapping is the program's to write as `% 1`");
        return @as(usize, @intCast(i));
    }
};
var __koru_grid_UNDER: __KoruGridT_UNDER = .{};
    const __KoruGridT_IT = struct {
    v: [1]i64 = [_]i64{0} ** 1,
    const __koru_size: usize = 1;
    fn __koru_wide(v: anytype) i64 {
        return if (@TypeOf(v) == comptime_int) v else @intCast(v);
    }
    fn __koru_at(i_raw: anytype) usize {
        const i = __koru_wide(i_raw);
        if (i < 0 or @as(usize, @intCast(i)) >= 1) @panic("std/grid: index out of range for grid 'IT' (size 1) - a grid is addressed by position, and wrapping is the program's to write as `% 1`");
        return @as(usize, @intCast(i));
    }
};
var __koru_grid_IT: __KoruGridT_IT = .{};
    pub const ret0_event = struct {
        pub const Input = struct {
        };
        pub const Output = i64;
        pub fn handler(__koru_event_input: *const @This().Input) @This().Output {
            @setEvalBranchQuota(100_000_000);
            _ = &__koru_event_input;
            return 0;
        }
    };
    pub const idv_event = struct {
        pub const Input = struct {
            v: i64,
        };
        pub const Output = i64;
        pub inline fn handler(__koru_event_input: *const @This().Input) @This().Output {
            return __koru_handler_impl(__koru_event_input.v);
        }
        fn __koru_handler_impl(__koru_p_0: i64) @This().Output {
            @setEvalBranchQuota(100_000_000);
            const __koru_event_input: @This().Input = .{ .v = __koru_p_0 };
            const v = __koru_event_input.v;
            _ = &v;
            return v;
        }
    };
    const __KoruGridT_J0 = struct {
    v: [1]i64 = [_]i64{0} ** 1,
    const __koru_size: usize = 1;
    fn __koru_wide(v: anytype) i64 {
        return if (@TypeOf(v) == comptime_int) v else @intCast(v);
    }
    fn __koru_at(i_raw: anytype) usize {
        const i = __koru_wide(i_raw);
        if (i < 0 or @as(usize, @intCast(i)) >= 1) @panic("std/grid: index out of range for grid 'J0' (size 1) - a grid is addressed by position, and wrapping is the program's to write as `% 1`");
        return @as(usize, @intCast(i));
    }
};
var __koru_grid_J0: __KoruGridT_J0 = .{};
    const __KoruGridT_J1 = struct {
    v: [1]i64 = [_]i64{0} ** 1,
    const __koru_size: usize = 1;
    fn __koru_wide(v: anytype) i64 {
        return if (@TypeOf(v) == comptime_int) v else @intCast(v);
    }
    fn __koru_at(i_raw: anytype) usize {
        const i = __koru_wide(i_raw);
        if (i < 0 or @as(usize, @intCast(i)) >= 1) @panic("std/grid: index out of range for grid 'J1' (size 1) - a grid is addressed by position, and wrapping is the program's to write as `% 1`");
        return @as(usize, @intCast(i));
    }
};
var __koru_grid_J1: __KoruGridT_J1 = .{};
    const __KoruGridT_JS = struct {
    v: [1]i64 = [_]i64{0} ** 1,
    const __koru_size: usize = 1;
    fn __koru_wide(v: anytype) i64 {
        return if (@TypeOf(v) == comptime_int) v else @intCast(v);
    }
    fn __koru_at(i_raw: anytype) usize {
        const i = __koru_wide(i_raw);
        if (i < 0 or @as(usize, @intCast(i)) >= 1) @panic("std/grid: index out of range for grid 'JS' (size 1) - a grid is addressed by position, and wrapping is the program's to write as `% 1`");
        return @as(usize, @intCast(i));
    }
};
var __koru_grid_JS: __KoruGridT_JS = .{};
    pub const initf_event = struct {
        pub const Input = struct {
            il: i64,
        };
        pub const Output = i64;
        pub inline fn handler(__koru_event_input: *const @This().Input) @This().Output {
            return __koru_handler_impl(__koru_event_input.il);
        }
        fn __koru_handler_impl(__koru_p_0: i64) @This().Output {
            @setEvalBranchQuota(100_000_000);
            const __koru_event_input: @This().Input = .{ .il = __koru_p_0 };
            // >>> SUBFLOW: scimark_montecarlo.k:26
            var il = __koru_event_input.il;
            _ = &il;
            _ = &__koru_event_input;
            __koru_self_loop: while (true) {
                
    if (il >= 17) {
        {                 return 0;
 }
    } else {
        {                 const js: i64 = blk: {
                    break :blk (&main_module.__koru_grid_J0.v)[main_module.__KoruGridT_J0.__koru_at(0)] * 9069;
                };
                _ = &js;
                const __koru_result_c1_1 = main_module.__grid_write_L31_68c9_event.handler(&.{ .__koru_gwx0 = main_module.__KoruGridT_JS.__koru_wide(0), .__koru_gwv0 = if (@typeInfo(@TypeOf(js)) == .array) &(js) else js });
                _ = &__koru_result_c1_1;
                const t1: i64 = blk: {
                    break :blk @divTrunc(js, 65536) + (&main_module.__koru_grid_J0.v)[main_module.__KoruGridT_J0.__koru_at(0)] * 0 + (&main_module.__koru_grid_J1.v)[main_module.__KoruGridT_J1.__koru_at(0)] * 9069;
                };
                _ = &t1;
                const nj1: i64 = blk: {
                    break :blk @rem(t1, 32768);
                };
                _ = &nj1;
                const nj0: i64 = blk: {
                    break :blk @rem(js, 65536);
                };
                _ = &nj0;
                const __koru_result_c1_5 = main_module.__grid_write_L37_4626_event.handler(&.{ .__koru_gwx0 = main_module.__KoruGridT_J1.__koru_wide(0), .__koru_gwv0 = if (@typeInfo(@TypeOf(nj1)) == .array) &(nj1) else nj1, .__koru_gwx1 = main_module.__KoruGridT_J0.__koru_wide(0), .__koru_gwv1 = if (@typeInfo(@TypeOf(nj0)) == .array) &(nj0) else nj0 });
                _ = &__koru_result_c1_5;
                const mv: i64 = blk: {
                    break :blk nj0 + 65536 * nj1;
                };
                _ = &mv;
                const __koru_result_c1_7 = main_module.__grid_write_L40_4b48_event.handler(&.{ .__koru_gwx0 = main_module.__KoruGridT_M.__koru_wide(__koru_intcast(usize, il)), .__koru_gwv0 = if (@typeInfo(@TypeOf(mv)) == .array) &(mv) else mv });
                _ = &__koru_result_c1_7;
                il = il + 1;
                continue :__koru_self_loop;
 }
    }
            }
            unreachable;
        }
    };
    const __KoruGridT_KD = struct {
    v: [1]i64 = [_]i64{0} ** 1,
    const __koru_size: usize = 1;
    fn __koru_wide(v: anytype) i64 {
        return if (@TypeOf(v) == comptime_int) v else @intCast(v);
    }
    fn __koru_at(i_raw: anytype) usize {
        const i = __koru_wide(i_raw);
        if (i < 0 or @as(usize, @intCast(i)) >= 1) @panic("std/grid: index out of range for grid 'KD' (size 1) - a grid is addressed by position, and wrapping is the program's to write as `% 1`");
        return @as(usize, @intCast(i));
    }
};
var __koru_grid_KD: __KoruGridT_KD = .{};
    pub const nd_event = struct {
        pub const Input = struct {
            d: i64,
        };
        pub const Output = i64;
        pub inline fn handler(__koru_event_input: *const @This().Input) @This().Output {
            return __koru_handler_impl(__koru_event_input.d);
        }
        fn __koru_handler_impl(__koru_p_0: i64) @This().Output {
            @setEvalBranchQuota(100_000_000);
            const __koru_event_input: @This().Input = .{ .d = __koru_p_0 };
            // >>> SUBFLOW: scimark_montecarlo.k:48
            const d = __koru_event_input.d;
            _ = &d;
            _ = &__koru_event_input;
            const __koru_result = main_module.idv_event.handler(&.{ .v = (&main_module.__koru_grid_M.v)[main_module.__KoruGridT_M.__koru_at(@as(usize, @intCast((&main_module.__koru_grid_II.v)[main_module.__KoruGridT_II.__koru_at(0)])))] - (&main_module.__koru_grid_M.v)[main_module.__KoruGridT_M.__koru_at(@as(usize, @intCast((&main_module.__koru_grid_JJ.v)[main_module.__KoruGridT_JJ.__koru_at(0)])))] });
            const k = __koru_result;
            _ = &__koru_result;
            _ = main_module.ifnd1_event.handler(&.{ .k = if (@typeInfo(@TypeOf(k)) == .array) &(k) else k });
            _ = &__koru_result;
            _ = main_module.ret0_event.handler(&.{  });
            _ = &__koru_result;
            return 0;
        }
    };
    pub const ifnd1_event = struct {
        pub const Input = struct {
            k: i64,
        };
        pub const Output = i64;
        pub inline fn handler(__koru_event_input: *const @This().Input) @This().Output {
            return __koru_handler_impl(__koru_event_input.k);
        }
        fn __koru_handler_impl(__koru_p_0: i64) @This().Output {
            @setEvalBranchQuota(100_000_000);
            const __koru_event_input: @This().Input = .{ .k = __koru_p_0 };
            // >>> SUBFLOW: scimark_montecarlo.k:53
            const k = __koru_event_input.k;
            _ = &k;
            _ = &__koru_event_input;
            
    if (k < 0) {
        {             const __koru_result_c0_0 = main_module.__grid_write_L54_77c3_event.handler(&.{ .__koru_gwx0 = main_module.__KoruGridT_KD.__koru_wide(0), .__koru_gwv0 = k + 2147483647 });
            _ = &__koru_result_c0_0;
            _ = main_module.swapii_event.handler(&.{  });
            const __koru_imm_disc_0: i64 = blk: {
                break :blk 0;
            };
            _ = __koru_imm_disc_0;
            return 0;
 }
    } else {
        {             const __koru_result_c1_0 = main_module.__grid_write_L58_b45d_event.handler(&.{ .__koru_gwx0 = main_module.__KoruGridT_KD.__koru_wide(0), .__koru_gwv0 = if (@typeInfo(@TypeOf(k)) == .array) &(k) else k });
            _ = &__koru_result_c1_0;
            _ = main_module.swapii_event.handler(&.{  });
            const __koru_imm_disc_1: i64 = blk: {
                break :blk 0;
            };
            _ = __koru_imm_disc_1;
            return 0;
 }
    }
        }
    };
    pub const swapii_event = struct {
        pub const Input = struct {
        };
        pub const Output = i64;
        pub fn handler(__koru_event_input: *const @This().Input) @This().Output {
            @setEvalBranchQuota(100_000_000);
            // >>> SUBFLOW: scimark_montecarlo.k:64
            _ = &__koru_event_input;
            const __koru_result = main_module.idv_event.handler(&.{ .v = (&main_module.__koru_grid_II.v)[main_module.__KoruGridT_II.__koru_at(0)] });
            const ii = __koru_result;
            _ = &__koru_result;
            _ = main_module.__grid_write_L64_3f10_event.handler(&.{ .__koru_gwx0 = main_module.__KoruGridT_M.__koru_wide(__koru_intcast(usize, (&main_module.__koru_grid_JJ.v)[main_module.__KoruGridT_JJ.__koru_at(0)])), .__koru_gwv0 = (&main_module.__koru_grid_KD.v)[main_module.__KoruGridT_KD.__koru_at(0)] });
            _ = &__koru_result;
            _ = main_module.ifs1_event.handler(&.{ .ii = if (@typeInfo(@TypeOf(ii)) == .array) &(ii) else ii });
            _ = &__koru_result;
            _ = main_module.ifs2_event.handler(&.{  });
            _ = &__koru_result;
            _ = main_module.ret0_event.handler(&.{  });
            _ = &__koru_result;
            return 0;
        }
    };
    pub const ifs1_event = struct {
        pub const Input = struct {
            ii: i64,
        };
        pub const Output = i64;
        pub inline fn handler(__koru_event_input: *const @This().Input) @This().Output {
            return __koru_handler_impl(__koru_event_input.ii);
        }
        fn __koru_handler_impl(__koru_p_0: i64) @This().Output {
            @setEvalBranchQuota(100_000_000);
            const __koru_event_input: @This().Input = .{ .ii = __koru_p_0 };
            // >>> SUBFLOW: scimark_montecarlo.k:71
            const ii = __koru_event_input.ii;
            _ = &ii;
            _ = &__koru_event_input;
            
    if (ii == 0) {
        {             const __koru_result_c0_0 = main_module.__grid_write_L72_18f3_event.handler(&.{ .__koru_gwx0 = main_module.__KoruGridT_II.__koru_wide(0), .__koru_gwv0 = 16 });
            _ = &__koru_result_c0_0;
            const __koru_imm_disc_0: i64 = blk: {
                break :blk 0;
            };
            _ = __koru_imm_disc_0;
            return 0;
 }
    } else {
        {             const __koru_result_c1_0 = main_module.__grid_write_L75_56ec_event.handler(&.{ .__koru_gwx0 = main_module.__KoruGridT_II.__koru_wide(0), .__koru_gwv0 = ii - 1 });
            _ = &__koru_result_c1_0;
            const __koru_imm_disc_1: i64 = blk: {
                break :blk 0;
            };
            _ = __koru_imm_disc_1;
            return 0;
 }
    }
        }
    };
    pub const ifs2_event = struct {
        pub const Input = struct {
        };
        pub const Output = i64;
        pub fn handler(__koru_event_input: *const @This().Input) @This().Output {
            @setEvalBranchQuota(100_000_000);
            // >>> SUBFLOW: scimark_montecarlo.k:80
            _ = &__koru_event_input;
            const __koru_result = main_module.idv_event.handler(&.{ .v = (&main_module.__koru_grid_JJ.v)[main_module.__KoruGridT_JJ.__koru_at(0)] });
            const jj = __koru_result;
            _ = &__koru_result;
            _ = main_module.ifs3_event.handler(&.{ .jj = if (@typeInfo(@TypeOf(jj)) == .array) &(jj) else jj });
            _ = &__koru_result;
            _ = main_module.ret0_event.handler(&.{  });
            _ = &__koru_result;
            return 0;
        }
    };
    pub const ifs3_event = struct {
        pub const Input = struct {
            jj: i64,
        };
        pub const Output = i64;
        pub inline fn handler(__koru_event_input: *const @This().Input) @This().Output {
            return __koru_handler_impl(__koru_event_input.jj);
        }
        fn __koru_handler_impl(__koru_p_0: i64) @This().Output {
            @setEvalBranchQuota(100_000_000);
            const __koru_event_input: @This().Input = .{ .jj = __koru_p_0 };
            // >>> SUBFLOW: scimark_montecarlo.k:85
            const jj = __koru_event_input.jj;
            _ = &jj;
            _ = &__koru_event_input;
            
    if (jj == 0) {
        {             const __koru_result_c0_0 = main_module.__grid_write_L86_f733_event.handler(&.{ .__koru_gwx0 = main_module.__KoruGridT_JJ.__koru_wide(0), .__koru_gwv0 = 16 });
            _ = &__koru_result_c0_0;
            const __koru_imm_disc_0: i64 = blk: {
                break :blk 0;
            };
            _ = __koru_imm_disc_0;
            return 0;
 }
    } else {
        {             const __koru_result_c1_0 = main_module.__grid_write_L89_c576_event.handler(&.{ .__koru_gwx0 = main_module.__KoruGridT_JJ.__koru_wide(0), .__koru_gwv0 = jj - 1 });
            _ = &__koru_result_c1_0;
            const __koru_imm_disc_1: i64 = blk: {
                break :blk 0;
            };
            _ = __koru_imm_disc_1;
            return 0;
 }
    }
        }
    };
    pub const mc_event = struct {
        pub const Input = struct {
            i: i64,
        };
        pub const Output = i64;
        pub inline fn handler(__koru_event_input: *const @This().Input) @This().Output {
            return __koru_handler_impl(__koru_event_input.i);
        }
        fn __koru_handler_impl(__koru_p_0: i64) @This().Output {
            @setEvalBranchQuota(100_000_000);
            const __koru_event_input: @This().Input = .{ .i = __koru_p_0 };
            // >>> SUBFLOW: scimark_montecarlo.k:95
            var i = __koru_event_input.i;
            _ = &i;
            _ = &__koru_event_input;
            __koru_self_loop: while (true) {
                
    if (i >= 2000000000) {
        {                 return 0;
 }
    } else {
        {                 _ = main_module.nd_event.handler(&.{ .d = 0 });
                const xf: f64 = blk: {
                    break :blk @as(f64, @floatFromInt((&main_module.__koru_grid_KD.v)[main_module.__KoruGridT_KD.__koru_at(0)])) * (1.0 / 2147483647.0);
                };
                _ = &xf;
                _ = main_module.nd_event.handler(&.{ .d = 0 });
                const yf: f64 = blk: {
                    break :blk @as(f64, @floatFromInt((&main_module.__koru_grid_KD.v)[main_module.__KoruGridT_KD.__koru_at(0)])) * (1.0 / 2147483647.0);
                };
                _ = &yf;
                const rr: f64 = blk: {
                    break :blk xf * xf + yf * yf;
                };
                _ = &rr;
                _ = main_module.ifmc1_event.handler(&.{ .rr = if (@typeInfo(@TypeOf(rr)) == .array) &(rr) else rr, .i = if (@typeInfo(@TypeOf(i)) == .array) &(i) else i });
                i = i + 1;
                continue :__koru_self_loop;
 }
    }
            }
            unreachable;
        }
    };
    pub const ifmc1_event = struct {
        pub const Input = struct {
            rr: f64,
            i: i64,
        };
        pub const Output = i64;
        pub inline fn handler(__koru_event_input: *const @This().Input) @This().Output {
            return __koru_handler_impl(__koru_event_input.rr, __koru_event_input.i);
        }
        fn __koru_handler_impl(__koru_p_0: f64, __koru_p_1: i64) @This().Output {
            @setEvalBranchQuota(100_000_000);
            const __koru_event_input: @This().Input = .{ .rr = __koru_p_0, .i = __koru_p_1 };
            // >>> SUBFLOW: scimark_montecarlo.k:107
            const rr = __koru_event_input.rr;
            const i = __koru_event_input.i;
            _ = &rr;
            _ = &i;
            _ = &__koru_event_input;
            
    if (rr <= 1.0) {
        {             const __koru_result_c0_0 = main_module.__grid_write_L108_4994_event.handler(&.{ .__koru_gwx0 = main_module.__KoruGridT_UNDER.__koru_wide(0), .__koru_gwv0 = (&main_module.__koru_grid_UNDER.v)[main_module.__KoruGridT_UNDER.__koru_at(0)] + 1 });
            _ = &__koru_result_c0_0;
            const __koru_imm_disc_0: i64 = blk: {
                break :blk 0;
            };
            _ = __koru_imm_disc_0;
            return 0;
 }
    } else {
        {             const __koru_imm_disc_1: i64 = blk: {
                break :blk 0;
            };
            _ = __koru_imm_disc_1;
            return 0;
 }
    }
        }
    };
    pub const idf_event = struct {
        pub const Input = struct {
            v: f64,
        };
        pub const Output = f64;
        pub inline fn handler(__koru_event_input: *const @This().Input) @This().Output {
            return __koru_handler_impl(__koru_event_input.v);
        }
        fn __koru_handler_impl(__koru_p_0: f64) @This().Output {
            @setEvalBranchQuota(100_000_000);
            const __koru_event_input: @This().Input = .{ .v = __koru_p_0 };
            const v = __koru_event_input.v;
            _ = &v;
            return v;
        }
    };
    // >>> FLOW: scimark_montecarlo.k:118  ~scimark_montecarlo:__grid_write_L118_9239()
    pub fn flow0() void {
        _ = main_module.__grid_write_L118_9239_event.handler(&.{ .__koru_gwx0 = main_module.__KoruGridT_J0.__koru_wide(0), .__koru_gwv0 = 113, .__koru_gwx1 = main_module.__KoruGridT_J1.__koru_wide(0), .__koru_gwv1 = 0 });
        _ = main_module.initf_event.handler(&.{ .il = 0 });
        _ = main_module.mc_event.handler(&.{ .i = 0 });
        (struct { fn __kout(__fd: i32, __b: []const u8) void { if (@import("builtin").os.tag == .freestanding) { const __kc = struct { extern var stdout: ?*anyopaque; extern var stderr: ?*anyopaque; extern fn fputs(__s: [*:0]const u8, __st: ?*anyopaque) c_int; }; var __kt: [4096]u8 = undefined; for (0..(__b.len + __kt.len - 2) / (__kt.len - 1)) |__ki| { const __kn = @min(__kt.len - 1, __b.len - __ki * (__kt.len - 1)); @memcpy(__kt[0..__kn], __b[__ki * (__kt.len - 1)..][0..__kn]); __kt[__kn] = 0; @import("std").mem.doNotOptimizeAway(__kc.fputs(@as([*:0]const u8, @ptrCast(&__kt)), if (__fd == 2) __kc.stderr else __kc.stdout)); } } else if (@import("builtin").os.tag == .windows) { const __w32 = @import("std").os.windows; const __wh = __w32.kernel32.GetStdHandle(if (__fd == 2) __w32.STD_ERROR_HANDLE else __w32.STD_OUTPUT_HANDLE) orelse return; var __wo: u32 = 0; @import("std").mem.doNotOptimizeAway(__w32.kernel32.WriteFile(__wh, __b.ptr, @intCast(__b.len), &__wo, null)); } else { @import("std").mem.doNotOptimizeAway(@import("std").posix.write(__fd, __b) catch @as(usize, 0)); } } fn __kw(comptime __f: []const u8, __a: anytype) void { var __kb: [65536]u8 = undefined; const __ks = @import("std").fmt.bufPrint(&__kb, __f, __a) catch __kb[0..0]; __kout(1, __ks); } }).__kw("{d}\n", .{(&main_module.__koru_grid_UNDER.v)[main_module.__KoruGridT_UNDER.__koru_at(0)]});
    }
    pub fn koru_start_flow() void {
        const __koru_result_0 = koru_koru.start_event.handler(&.{  });
        const __koru_result_0_done = __koru_result_0.done;
        _ = &__koru_result_0_done;
    }
    pub fn koru_end_flow() void {
        const __koru_result_0 = koru_koru.end_event.handler(&.{  });
        const __koru_result_0_done = __koru_result_0.done;
        _ = &__koru_result_0_done;
    }
    pub const __grid_write_L40_4b48_event = struct {
        pub const Input = struct {
            __koru_gwx0: i64,
            __koru_gwv0: i64,
        };
        pub const Output = void;
        pub inline fn handler(__koru_event_input: *const @This().Input) @This().Output {
            return __koru_handler_impl(__koru_event_input.__koru_gwx0, __koru_event_input.__koru_gwv0);
        }
        fn __koru_handler_impl(__koru_p_0: i64, __koru_p_1: i64) @This().Output {
            @setEvalBranchQuota(100_000_000);
            const __koru_event_input: @This().Input = .{ .__koru_gwx0 = __koru_p_0, .__koru_gwv0 = __koru_p_1 };
            // >>> PROC: __grid_write_L40_4b48  [scimark_montecarlo.k:40]
            const __koru_gwx0 = __koru_event_input.__koru_gwx0;
            const __koru_gwv0 = __koru_event_input.__koru_gwv0;
            _ = &__koru_gwx0;
            _ = &__koru_gwv0;
            _ = &__koru_event_input;
            (&main_module.__koru_grid_M.v)[main_module.__KoruGridT_M.__koru_at(__koru_gwx0)] = __koru_gwv0;

        }
    };
    pub const __grid_write_L37_4626_event = struct {
        pub const Input = struct {
            __koru_gwx0: i64,
            __koru_gwv0: i64,
            __koru_gwx1: i64,
            __koru_gwv1: i64,
        };
        pub const Output = void;
        pub inline fn handler(__koru_event_input: *const @This().Input) @This().Output {
            return __koru_handler_impl(__koru_event_input.__koru_gwx0, __koru_event_input.__koru_gwv0, __koru_event_input.__koru_gwx1, __koru_event_input.__koru_gwv1);
        }
        fn __koru_handler_impl(__koru_p_0: i64, __koru_p_1: i64, __koru_p_2: i64, __koru_p_3: i64) @This().Output {
            @setEvalBranchQuota(100_000_000);
            const __koru_event_input: @This().Input = .{ .__koru_gwx0 = __koru_p_0, .__koru_gwv0 = __koru_p_1, .__koru_gwx1 = __koru_p_2, .__koru_gwv1 = __koru_p_3 };
            // >>> PROC: __grid_write_L37_4626  [scimark_montecarlo.k:37]
            const __koru_gwx0 = __koru_event_input.__koru_gwx0;
            const __koru_gwv0 = __koru_event_input.__koru_gwv0;
            const __koru_gwx1 = __koru_event_input.__koru_gwx1;
            const __koru_gwv1 = __koru_event_input.__koru_gwv1;
            _ = &__koru_gwx0;
            _ = &__koru_gwv0;
            _ = &__koru_gwx1;
            _ = &__koru_gwv1;
            _ = &__koru_event_input;
            (&main_module.__koru_grid_J1.v)[main_module.__KoruGridT_J1.__koru_at(__koru_gwx0)] = __koru_gwv0;
            (&main_module.__koru_grid_J0.v)[main_module.__KoruGridT_J0.__koru_at(__koru_gwx1)] = __koru_gwv1;

        }
    };
    pub const __grid_write_L31_68c9_event = struct {
        pub const Input = struct {
            __koru_gwx0: i64,
            __koru_gwv0: i64,
        };
        pub const Output = void;
        pub inline fn handler(__koru_event_input: *const @This().Input) @This().Output {
            return __koru_handler_impl(__koru_event_input.__koru_gwx0, __koru_event_input.__koru_gwv0);
        }
        fn __koru_handler_impl(__koru_p_0: i64, __koru_p_1: i64) @This().Output {
            @setEvalBranchQuota(100_000_000);
            const __koru_event_input: @This().Input = .{ .__koru_gwx0 = __koru_p_0, .__koru_gwv0 = __koru_p_1 };
            // >>> PROC: __grid_write_L31_68c9  [scimark_montecarlo.k:31]
            const __koru_gwx0 = __koru_event_input.__koru_gwx0;
            const __koru_gwv0 = __koru_event_input.__koru_gwv0;
            _ = &__koru_gwx0;
            _ = &__koru_gwv0;
            _ = &__koru_event_input;
            (&main_module.__koru_grid_JS.v)[main_module.__KoruGridT_JS.__koru_at(__koru_gwx0)] = __koru_gwv0;

        }
    };
    pub const __grid_write_L54_77c3_event = struct {
        pub const Input = struct {
            __koru_gwx0: i64,
            __koru_gwv0: i64,
        };
        pub const Output = void;
        pub inline fn handler(__koru_event_input: *const @This().Input) @This().Output {
            return __koru_handler_impl(__koru_event_input.__koru_gwx0, __koru_event_input.__koru_gwv0);
        }
        fn __koru_handler_impl(__koru_p_0: i64, __koru_p_1: i64) @This().Output {
            @setEvalBranchQuota(100_000_000);
            const __koru_event_input: @This().Input = .{ .__koru_gwx0 = __koru_p_0, .__koru_gwv0 = __koru_p_1 };
            // >>> PROC: __grid_write_L54_77c3  [scimark_montecarlo.k:54]
            const __koru_gwx0 = __koru_event_input.__koru_gwx0;
            const __koru_gwv0 = __koru_event_input.__koru_gwv0;
            _ = &__koru_gwx0;
            _ = &__koru_gwv0;
            _ = &__koru_event_input;
            (&main_module.__koru_grid_KD.v)[main_module.__KoruGridT_KD.__koru_at(__koru_gwx0)] = __koru_gwv0;

        }
    };
    pub const __grid_write_L58_b45d_event = struct {
        pub const Input = struct {
            __koru_gwx0: i64,
            __koru_gwv0: i64,
        };
        pub const Output = void;
        pub inline fn handler(__koru_event_input: *const @This().Input) @This().Output {
            return __koru_handler_impl(__koru_event_input.__koru_gwx0, __koru_event_input.__koru_gwv0);
        }
        fn __koru_handler_impl(__koru_p_0: i64, __koru_p_1: i64) @This().Output {
            @setEvalBranchQuota(100_000_000);
            const __koru_event_input: @This().Input = .{ .__koru_gwx0 = __koru_p_0, .__koru_gwv0 = __koru_p_1 };
            // >>> PROC: __grid_write_L58_b45d  [scimark_montecarlo.k:58]
            const __koru_gwx0 = __koru_event_input.__koru_gwx0;
            const __koru_gwv0 = __koru_event_input.__koru_gwv0;
            _ = &__koru_gwx0;
            _ = &__koru_gwv0;
            _ = &__koru_event_input;
            (&main_module.__koru_grid_KD.v)[main_module.__KoruGridT_KD.__koru_at(__koru_gwx0)] = __koru_gwv0;

        }
    };
    pub const __grid_write_L64_3f10_event = struct {
        pub const Input = struct {
            __koru_gwx0: i64,
            __koru_gwv0: i64,
        };
        pub const Output = void;
        pub inline fn handler(__koru_event_input: *const @This().Input) @This().Output {
            return __koru_handler_impl(__koru_event_input.__koru_gwx0, __koru_event_input.__koru_gwv0);
        }
        fn __koru_handler_impl(__koru_p_0: i64, __koru_p_1: i64) @This().Output {
            @setEvalBranchQuota(100_000_000);
            const __koru_event_input: @This().Input = .{ .__koru_gwx0 = __koru_p_0, .__koru_gwv0 = __koru_p_1 };
            // >>> PROC: __grid_write_L64_3f10  [scimark_montecarlo.k:64]
            const __koru_gwx0 = __koru_event_input.__koru_gwx0;
            const __koru_gwv0 = __koru_event_input.__koru_gwv0;
            _ = &__koru_gwx0;
            _ = &__koru_gwv0;
            _ = &__koru_event_input;
            (&main_module.__koru_grid_M.v)[main_module.__KoruGridT_M.__koru_at(__koru_gwx0)] = __koru_gwv0;

        }
    };
    pub const __grid_write_L72_18f3_event = struct {
        pub const Input = struct {
            __koru_gwx0: i64,
            __koru_gwv0: i64,
        };
        pub const Output = void;
        pub inline fn handler(__koru_event_input: *const @This().Input) @This().Output {
            return __koru_handler_impl(__koru_event_input.__koru_gwx0, __koru_event_input.__koru_gwv0);
        }
        fn __koru_handler_impl(__koru_p_0: i64, __koru_p_1: i64) @This().Output {
            @setEvalBranchQuota(100_000_000);
            const __koru_event_input: @This().Input = .{ .__koru_gwx0 = __koru_p_0, .__koru_gwv0 = __koru_p_1 };
            // >>> PROC: __grid_write_L72_18f3  [scimark_montecarlo.k:72]
            const __koru_gwx0 = __koru_event_input.__koru_gwx0;
            const __koru_gwv0 = __koru_event_input.__koru_gwv0;
            _ = &__koru_gwx0;
            _ = &__koru_gwv0;
            _ = &__koru_event_input;
            (&main_module.__koru_grid_II.v)[main_module.__KoruGridT_II.__koru_at(__koru_gwx0)] = __koru_gwv0;

        }
    };
    pub const __grid_write_L75_56ec_event = struct {
        pub const Input = struct {
            __koru_gwx0: i64,
            __koru_gwv0: i64,
        };
        pub const Output = void;
        pub inline fn handler(__koru_event_input: *const @This().Input) @This().Output {
            return __koru_handler_impl(__koru_event_input.__koru_gwx0, __koru_event_input.__koru_gwv0);
        }
        fn __koru_handler_impl(__koru_p_0: i64, __koru_p_1: i64) @This().Output {
            @setEvalBranchQuota(100_000_000);
            const __koru_event_input: @This().Input = .{ .__koru_gwx0 = __koru_p_0, .__koru_gwv0 = __koru_p_1 };
            // >>> PROC: __grid_write_L75_56ec  [scimark_montecarlo.k:75]
            const __koru_gwx0 = __koru_event_input.__koru_gwx0;
            const __koru_gwv0 = __koru_event_input.__koru_gwv0;
            _ = &__koru_gwx0;
            _ = &__koru_gwv0;
            _ = &__koru_event_input;
            (&main_module.__koru_grid_II.v)[main_module.__KoruGridT_II.__koru_at(__koru_gwx0)] = __koru_gwv0;

        }
    };
    pub const __grid_write_L86_f733_event = struct {
        pub const Input = struct {
            __koru_gwx0: i64,
            __koru_gwv0: i64,
        };
        pub const Output = void;
        pub inline fn handler(__koru_event_input: *const @This().Input) @This().Output {
            return __koru_handler_impl(__koru_event_input.__koru_gwx0, __koru_event_input.__koru_gwv0);
        }
        fn __koru_handler_impl(__koru_p_0: i64, __koru_p_1: i64) @This().Output {
            @setEvalBranchQuota(100_000_000);
            const __koru_event_input: @This().Input = .{ .__koru_gwx0 = __koru_p_0, .__koru_gwv0 = __koru_p_1 };
            // >>> PROC: __grid_write_L86_f733  [scimark_montecarlo.k:86]
            const __koru_gwx0 = __koru_event_input.__koru_gwx0;
            const __koru_gwv0 = __koru_event_input.__koru_gwv0;
            _ = &__koru_gwx0;
            _ = &__koru_gwv0;
            _ = &__koru_event_input;
            (&main_module.__koru_grid_JJ.v)[main_module.__KoruGridT_JJ.__koru_at(__koru_gwx0)] = __koru_gwv0;

        }
    };
    pub const __grid_write_L89_c576_event = struct {
        pub const Input = struct {
            __koru_gwx0: i64,
            __koru_gwv0: i64,
        };
        pub const Output = void;
        pub inline fn handler(__koru_event_input: *const @This().Input) @This().Output {
            return __koru_handler_impl(__koru_event_input.__koru_gwx0, __koru_event_input.__koru_gwv0);
        }
        fn __koru_handler_impl(__koru_p_0: i64, __koru_p_1: i64) @This().Output {
            @setEvalBranchQuota(100_000_000);
            const __koru_event_input: @This().Input = .{ .__koru_gwx0 = __koru_p_0, .__koru_gwv0 = __koru_p_1 };
            // >>> PROC: __grid_write_L89_c576  [scimark_montecarlo.k:89]
            const __koru_gwx0 = __koru_event_input.__koru_gwx0;
            const __koru_gwv0 = __koru_event_input.__koru_gwv0;
            _ = &__koru_gwx0;
            _ = &__koru_gwv0;
            _ = &__koru_event_input;
            (&main_module.__koru_grid_JJ.v)[main_module.__KoruGridT_JJ.__koru_at(__koru_gwx0)] = __koru_gwv0;

        }
    };
    pub const __grid_write_L108_4994_event = struct {
        pub const Input = struct {
            __koru_gwx0: i64,
            __koru_gwv0: i64,
        };
        pub const Output = void;
        pub inline fn handler(__koru_event_input: *const @This().Input) @This().Output {
            return __koru_handler_impl(__koru_event_input.__koru_gwx0, __koru_event_input.__koru_gwv0);
        }
        fn __koru_handler_impl(__koru_p_0: i64, __koru_p_1: i64) @This().Output {
            @setEvalBranchQuota(100_000_000);
            const __koru_event_input: @This().Input = .{ .__koru_gwx0 = __koru_p_0, .__koru_gwv0 = __koru_p_1 };
            // >>> PROC: __grid_write_L108_4994  [scimark_montecarlo.k:108]
            const __koru_gwx0 = __koru_event_input.__koru_gwx0;
            const __koru_gwv0 = __koru_event_input.__koru_gwv0;
            _ = &__koru_gwx0;
            _ = &__koru_gwv0;
            _ = &__koru_event_input;
            (&main_module.__koru_grid_UNDER.v)[main_module.__KoruGridT_UNDER.__koru_at(__koru_gwx0)] = __koru_gwv0;

        }
    };
    pub const __grid_write_L118_9239_event = struct {
        pub const Input = struct {
            __koru_gwx0: i64,
            __koru_gwv0: i64,
            __koru_gwx1: i64,
            __koru_gwv1: i64,
        };
        pub const Output = void;
        pub inline fn handler(__koru_event_input: *const @This().Input) @This().Output {
            return __koru_handler_impl(__koru_event_input.__koru_gwx0, __koru_event_input.__koru_gwv0, __koru_event_input.__koru_gwx1, __koru_event_input.__koru_gwv1);
        }
        fn __koru_handler_impl(__koru_p_0: i64, __koru_p_1: i64, __koru_p_2: i64, __koru_p_3: i64) @This().Output {
            @setEvalBranchQuota(100_000_000);
            const __koru_event_input: @This().Input = .{ .__koru_gwx0 = __koru_p_0, .__koru_gwv0 = __koru_p_1, .__koru_gwx1 = __koru_p_2, .__koru_gwv1 = __koru_p_3 };
            // >>> PROC: __grid_write_L118_9239  [scimark_montecarlo.k:118]
            const __koru_gwx0 = __koru_event_input.__koru_gwx0;
            const __koru_gwv0 = __koru_event_input.__koru_gwv0;
            const __koru_gwx1 = __koru_event_input.__koru_gwx1;
            const __koru_gwv1 = __koru_event_input.__koru_gwv1;
            _ = &__koru_gwx0;
            _ = &__koru_gwv0;
            _ = &__koru_gwx1;
            _ = &__koru_gwv1;
            _ = &__koru_event_input;
            (&main_module.__koru_grid_J0.v)[main_module.__KoruGridT_J0.__koru_at(__koru_gwx0)] = __koru_gwv0;
            (&main_module.__koru_grid_J1.v)[main_module.__KoruGridT_J1.__koru_at(__koru_gwx1)] = __koru_gwv1;

        }
    };
};

pub const koru_koru = struct {
    pub const start_event = struct {
        pub const Input = struct {
        };
        pub const Output = union(enum(u8)) {
            done: struct {
            },
        };
        pub fn handler(__koru_event_input: *const @This().Input) @This().Output {
            @setEvalBranchQuota(100_000_000);
            _ = &__koru_event_input;
            return .{ .done = .{} };
        }
    };
    pub const end_event = struct {
        pub const Input = struct {
        };
        pub const Output = union(enum(u8)) {
            done: struct {
            },
        };
        pub fn handler(__koru_event_input: *const @This().Input) @This().Output {
            @setEvalBranchQuota(100_000_000);
            _ = &__koru_event_input;
            return .{ .done = .{} };
        }
    };
};
pub fn main() void {
    main_module.koru_start_flow();
    main_module.flow0();
    main_module.koru_end_flow();
    if (comptime @import("builtin").mode == .Debug) koru_leak_check();
}

test {
    @import("std").testing.refAllDeclsRecursive(@This());
}
