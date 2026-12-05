import std/io
import std/grid

std/grid:new(VX, size: 256) { v: 0.0[f64] }
std/grid:new(VY, size: 256) { v: 0.0[f64] }
std/grid:new(VZ, size: 256) { v: 0.0[f64] }
std/grid:new(ST, size: 4) { v: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0
pub tor idv { v: i64 } -> i64
idv -> v
pub tor idf { v: f64 } -> f64
idf -> v

// ST: 0=i 1=t 2=acc handled via ACC grid? use f64 grid cell — ACC as grid size1
std/grid:new(ACC, size: 1) { v: 0.0[f64] }

// fill{i}: VX[i]=f64(i&7) VY[i]=f64((i*3)&7) VZ[i]=f64((i*5)&7)
pub tor fill { i: i64 } -> i64
fill = if(i >= 256)
| then -> 0
| else
    |> idv(v: i & 7): x
    |> idv(v: (i * 3) & 7): y
    |> idv(v: (i * 5) & 7): z
    |> std/grid:stored {
        VX[@as(usize, @intCast(i))].v: @floatFromInt(x),
        VY[@as(usize, @intCast(i))].v: @floatFromInt(y),
        VZ[@as(usize, @intCast(i))].v: @floatFromInt(z),
        ST[0].v: i + 1 }
    |> fill(i: i + 1): r -> r

// inner{i,t}: acc += x^2+y^2+z^2 over i<256
pub tor inner { i: i64, t: i64 } -> i64
inner = if(i >= 256)
| then -> 0
| else
    |> idf(v: VX[@as(usize, @intCast(i))].v * VX[@as(usize, @intCast(i))].v
        + VY[@as(usize, @intCast(i))].v * VY[@as(usize, @intCast(i))].v
        + VZ[@as(usize, @intCast(i))].v * VZ[@as(usize, @intCast(i))].v): d
    |> idf(v: ACC[0].v + d): na
    |> std/grid:stored { ACC[0].v: na }
    |> inner(i: i + 1, t): r -> r

// outer{t}: inner then t++ until 40000
pub tor outer { t: i64 } -> i64
outer = if(t >= 40000)
| then -> 0
| else
    |> inner(i: 0, t): _
    |> outer(t: t + 1): r -> r

fill(i: 0): _
|> outer(t: 0): _
|> idv(v: @as(i64, @intFromFloat(ACC[0].v))): ai
|> std/io:print.ln("{{ ai:d }}")
