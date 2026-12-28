// One odds-only sieve for primes below 200000. Bit i represents 2*i+1.
// The last possible odd factor is 447 (i=223). Start each prime at
// its square, skip bit zero (1), and count the even prime 2 separately.
import std/io
import std/field

const { sieve_bits: 100000 }

std/field:new(bits: sieve_bits)
| field f |> for(1..224)
    ! each i |> std/field:test(f, i): pv |> if(pv == 0)
        | then |> std/field:mark-multiples(f, from: 2 * i * (i + 1), stride: 2 * i + 1, limit: sieve_bits - 1)
    | done |> std/field:count-zeros(f, lo: 1, hi: sieve_bits): c
        |> std/field:free(f)
        |> std/io:print.ln("{{ c + 1:d }}")
| err e |> std/io:print.ln("ERR {{ e:s }}")
