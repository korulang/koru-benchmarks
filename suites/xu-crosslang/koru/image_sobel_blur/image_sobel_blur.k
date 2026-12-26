import std/io
import std/grid

std/grid:new(IMG, size: 262144) { v: 0[i64] }
std/grid:new(BLU, size: 262144) { v: 0[i64] }
std/grid:new(EDG, size: 262144) { v: 0[i64] }
std/grid:new(ST, size: 12) { v: 0[i64] }

// slice borrows — raw i64 views over the same columns; the index
// obligation is the program's, matching the C ref's raw array (the
// per-access __koru_at floor is declined on the hot grids).
std/grid:slice(imgv) { IMG.v }
std/grid:slice(bluv) { BLU.v }
std/grid:slice(edgv) { EDG.v }
std/grid:slice(stv) { ST.v }

pub tor ret0 {} -> i64
ret0 -> 0
pub tor idv { v: i64 } -> i64
idv -> v

// stv cells: 0=rng (gen only) 4=edge_cnt (accumulates across the 6
// passes) 5=ck. Loop vars ride the for-each bindings; per-iteration
// temps stay idv-bound inside each bodies — no ST traffic.

// ---- image gen: 512x512 counted-for; rng carried in stv[0] ----
pub tor genall {} -> i64
genall = for(0..512)
    ! each y |> genrow(y: @as(i64, @intCast(y))): _
    | done
    |> ret0(): _ -> 0

pub tor genrow { y: i64 } -> i64
genrow = for(0..512)
    ! each x |> genpix(y, x: @as(i64, @intCast(x))): _
    | done
    |> ret0(): _ -> 0

// per-pixel: LCG step, v0 gradient, circle lift -> pixv
pub tor genpix { y: i64, x: i64 } -> i64
genpix = idv(v: (stv[0] * 1103515245 + 12345) & 2147483647): nr
    |> std/grid:stored { stv[0]: nr }
    // v0 = ((x*3+y*5)>>3)&255
    |> idv(v: ((x * 3 + y * 5) >> 3) & 255): v0
    // circle test: dx=x-256 dy=y-256 d2=dx*dx+dy*dy
    |> idv(v: x - 256): dx
    |> idv(v: y - 256): dy
    |> idv(v: dx * dx + dy * dy): d2
    |> if(d2 < 16384)
        | then
            |> pixv(y, x, nr, v: (v0 + 110) & 255): _
            |> ret0(): _ -> 0
        | else
            |> pixv(y, x, nr, v: v0): _
            |> ret0(): _ -> 0

// rect test as one clamp-arithmetic condition (was the ifgp1a-e
// border tor-chain): inrect = x in [80,200) and y in [80,220)
pub tor pixv { y: i64, x: i64, nr: i64, v: i64 } -> i64
pixv = if(x >= 80 and x < 200 and y >= 80 and y < 220)
| then
    |> pixr(y, x, nr, v, f: 1): _
    |> ret0(): _ -> 0
| else
    |> pixr(y, x, nr, v, f: 0): _
    |> ret0(): _ -> 0

// pattern test: rem = ((x>>5)+(y>>5)) % 4 == 0, or inrect -> xor flag
pub tor pixr { y: i64, x: i64, nr: i64, v: i64, f: i64 } -> i64
pixr = idv(v: @rem((x >> 5) + (y >> 5), 4)): rem
    |> if(rem == 0 or f == 1)
        | then
            |> pixw(y, x, nr, v, xr: 1): _
            |> ret0(): _ -> 0
        | else
            |> pixw(y, x, nr, v, xr: 0): _
            |> ret0(): _ -> 0

// xor applied arithmetically (v ^ (xr*96), &255 is a no-op on
// v in [0,255]); IMG[y*512+x] = (vv + (rng & 15)) & 255
pub tor pixw { y: i64, x: i64, nr: i64, v: i64, xr: i64 } -> i64
pixw = idv(v: y * 512 + x): idx
    |> std/grid:stored { imgv[@as(usize, @intCast(idx))]: ((v ^ (xr * 96)) + (nr & 15)) & 255 }
    |> ret0(): _ -> 0

// ---- pass driver: p in [0,6) — border copy, blur, edges, blend ----
pub tor passall {} -> i64
passall = for(0..6)
    ! each _ |> passone(): _
    | done
    |> ret0(): _ -> 0

pub tor passone {} -> i64
passone = bordxall(): _
    |> bordyall(): _
    |> blurall(): _
    |> edgeall(): _
    |> blendall(): _
    |> ret0(): _ -> 0

// top+bottom rows: BLU[x]=IMG[x], BLU[511*512+x]=IMG[511*512+x]
pub tor bordxall {} -> i64
bordxall = for(0..512)
    ! each x |> bordxstep(x: @as(i64, @intCast(x))): _
    | done
    |> ret0(): _ -> 0

pub tor bordxstep { x: i64 } -> i64
bordxstep = std/grid:stored {
        bluv[@as(usize, @intCast(x))]: imgv[@as(usize, @intCast(x))],
        bluv[@as(usize, @intCast(511 * 512 + x))]: imgv[@as(usize, @intCast(511 * 512 + x))] }
    |> ret0(): _ -> 0

// left+right cols for y=1..510
pub tor bordyall {} -> i64
bordyall = for(1..511)
    ! each y |> bordystep(y: @as(i64, @intCast(y))): _
    | done
    |> ret0(): _ -> 0

pub tor bordystep { y: i64 } -> i64
bordystep = std/grid:stored {
        bluv[@as(usize, @intCast(y * 512))]: imgv[@as(usize, @intCast(y * 512))],
        bluv[@as(usize, @intCast(y * 512 + 511))]: imgv[@as(usize, @intCast(y * 512 + 511))] }
    |> ret0(): _ -> 0

// blur interior y=1..510 x=1..510: s=9-tap sum >>4
pub tor blurall {} -> i64
blurall = for(1..511)
    ! each y |> blurrow(y: @as(i64, @intCast(y))): _
    | done
    |> ret0(): _ -> 0

pub tor blurrow { y: i64 } -> i64
blurrow = for(1..511)
    ! each x
        |> idv(v: @as(i64, @intCast(x))): xi
        |> idv(v: y * 512 + xi): idx
        // 9 taps: idx-w-1,idx-w,idx-w+1, idx-1,idx,idx+1, idx+w-1,idx+w,idx+w+1
        |> idv(v: imgv[@as(usize, @intCast(idx - 513))] + 2 * imgv[@as(usize, @intCast(idx - 512))] + imgv[@as(usize, @intCast(idx - 511))]
            + 2 * imgv[@as(usize, @intCast(idx - 1))] + 4 * imgv[@as(usize, @intCast(idx))] + 2 * imgv[@as(usize, @intCast(idx + 1))]
            + imgv[@as(usize, @intCast(idx + 511))] + 2 * imgv[@as(usize, @intCast(idx + 512))] + imgv[@as(usize, @intCast(idx + 513))]): s
        |> std/grid:stored { bluv[@as(usize, @intCast(idx))]: s >> 4 }
    | done
    |> ret0(): _ -> 0

// edges interior: gx,gy -> mag=min(|gx|+|gy|,255); edge_cnt if mag>=64
pub tor edgeall {} -> i64
edgeall = for(1..511)
    ! each y |> edgerow(y: @as(i64, @intCast(y))): _
    | done
    |> ret0(): _ -> 0

pub tor edgerow { y: i64 } -> i64
edgerow = for(1..511)
    ! each x
        |> idv(v: @as(i64, @intCast(x))): xi
        |> idv(v: y * 512 + xi): idx
        // gx = -ul +ur -2l +2r -dl +dr ; gy = -ul -2u -ur +dl +2d +dr
        |> idv(v: -bluv[@as(usize, @intCast(idx - 513))] + bluv[@as(usize, @intCast(idx - 511))]
            - 2 * bluv[@as(usize, @intCast(idx - 1))] + 2 * bluv[@as(usize, @intCast(idx + 1))]
            - bluv[@as(usize, @intCast(idx + 511))] + bluv[@as(usize, @intCast(idx + 513))]): gx
        |> idv(v: -bluv[@as(usize, @intCast(idx - 513))] - 2 * bluv[@as(usize, @intCast(idx - 512))] - bluv[@as(usize, @intCast(idx - 511))]
            + bluv[@as(usize, @intCast(idx + 511))] + 2 * bluv[@as(usize, @intCast(idx + 512))] + bluv[@as(usize, @intCast(idx + 513))]): gy
        // |gx|,|gy| via @max(g,0-g); mag=|gx|+|gy|
        |> idv(v: @max(gx, 0 - gx)): ax
        |> idv(v: @max(gy, 0 - gy)): ay
        |> idv(v: ax + ay): mg
        |> std/grid:stored { edgv[@as(usize, @intCast(idx))]: @min(mg, 255) }
        // count via ST[4].v field access — a direct global ref LLVM can
        // prove non-aliasing with edgv stores; the stv[4] slice form kept
        // a store per hit and blocked the whole loop's vectorization
        |> if(mg >= 64)
            | then
                |> std/grid:stored { ST[4].v: ST[4].v + 1 }
                |> ret0(): _
            | else |> ret0(): _
    | done
    |> ret0(): _ -> 0

// blend all pixels: IMG[i] = (BLU[i]*3 + EDG[i]) >> 2
pub tor blendall {} -> i64
blendall = for(0..512)
    ! each y |> blendrow(y: @as(i64, @intCast(y))): _
    | done
    |> ret0(): _ -> 0

pub tor blendrow { y: i64 } -> i64
blendrow = for(0..512)
    ! each x
        |> idv(v: @as(i64, @intCast(x))): xi
        |> idv(v: y * 512 + xi): idx
        |> idv(v: (bluv[@as(usize, @intCast(idx))] * 3 + edgv[@as(usize, @intCast(idx))]) >> 2): nv
        |> std/grid:stored { imgv[@as(usize, @intCast(idx))]: nv }
    | done
    |> ret0(): _ -> 0

// ck{i}: ck=(ck*131+EDG[i])%mod over all 262144, carried in ST[5].v
pub tor ckall {} -> i64
ckall = for(0..262144)
    ! each i
        |> idv(v: @as(i64, @intCast(i))): xi
        |> idv(v: @rem(ST[5].v * 131 + edgv[@as(usize, @intCast(xi))], 1000000007)): nc
        |> std/grid:stored { ST[5].v: nc }
    | done
    |> ret0(): _ -> 0

std/grid:stored { stv[0]: 51515151, ST[4].v: 0, ST[5].v: 0 }
|> genall(): _
|> passall(): _
|> ckall(): _
|> idv(v: ST[4].v): ec
|> std/io:print.ln("{{ ec:d }}")
|> idv(v: ST[5].v): ckv
|> std/io:print.ln("{{ ckv:d }}")
