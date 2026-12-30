// hbench 04_mandelbrot (../../LICENSE). Eight pixels per byte, MSB first.
import std/io
import std/grid

const { width: 2048 }
std/grid:new(image, size: 524288) { bits: 0[u8] }

// Test the old orbit before updating both coordinates. Reaching 256
// counts as inside even when the final update crosses the radius.
pub tor orbit { cr: f64, ci: f64, zr: f64, zi: f64, iter: i64 } -> i64
orbit = if(iter < 256 and zr * zr + zi * zi <= 4.0)
| then |> orbit(cr, ci, zr: zr * zr - zi * zi + cr, zi: 2.0 * zr * zi + ci, iter: iter + 1): r -> r
| else -> iter

pub tor coordinate { pos: usize, offset: f64 } -> f64
coordinate -> @as(f64, @floatFromInt(pos)) * (2.0 / 2048.0) - offset

pub tor fnv { hash: u64, octet: u8 } -> u64
fnv -> (hash ^ @as(u64, octet)) *% 1099511628211

capture { inside: 0[i64], byte: 0[u8] }
! as state |> for(0..width)
    ! each y |> coordinate(pos: y, offset: 1.0): ci |> for(0..width)
        ! each x |> coordinate(pos: x, offset: 1.5): cr
            |> orbit(cr, ci, zr: 0.0, zi: 0.0, iter: 0): steps
            |> captured { inside: state.inside + @as(i64, @intFromBool(steps == 256)), byte: (state.byte << 1) | @as(u8, @intFromBool(steps == 256)) }
            |> if((x & 7) == 7)
            | then |> std/grid:stored { image[y * 256 + x / 8].bits: state.byte }
                |> captured { byte: 0 }
| captured result |> capture { hash: 14695981039346656037[u64] }
    ! as h |> for(0..524288)
        ! each i |> fnv(h.hash, octet: image[i].bits): next |> captured { hash: next }
    | captured digest |> std/io:print.ln("RESULT={{ result.inside:d }}:{{ digest.hash:d }}")
