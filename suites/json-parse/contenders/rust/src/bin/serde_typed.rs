// Contender: Rust `serde` + derive — SPECIALIZED JSON deserializer, the
// SCHEMA-EXTRACT lane's reference implementation. Same work posture as
// `std/json:parse`: validate the whole document (undeclared keys are
// tolerated — serde skips them, not ignores them), bind declared typed
// fields, no Value tree. This is the honest same-work peer for
// koru_stdjson/bench.k — NOT the weaker `serde_build` full-tree-Value lane.
//
// Two modes, argv-driven, matching the koru contender exactly:
//   serde_typed partial <doc>  — doc.json: bind {meta{name,version}} only;
//                                 `items` rides serde's unknown-field skip
//   serde_typed full <doc>     — uniform.json: every field typed and bound
// sink = integer-only checksum of bound fields, identical arithmetic to the
// koru bench (the suite's free-correctness oracle — a mode must print the
// same sink-per-pass the python-computed expectation pins).
//
// Protocol identical to every contender: 3s in-process timed-pass loop,
// print `passes=<n> seconds=<s>`; on an invalid doc print `INVALID`, exit 1.
use serde::Deserialize;
use std::time::{Duration, Instant};

#[derive(Deserialize)]
struct ItemMeta {
    k: i64,
    note: String,
}

#[derive(Deserialize)]
struct Item {
    id: i64,
    name: String,
    email: String,
    score: f64,
    active: bool,
    tags: Vec<String>,
    meta: ItemMeta,
}

#[derive(Deserialize)]
struct DocMeta {
    title: String,
    version: i64,
}

#[derive(Deserialize)]
struct FullDoc {
    items: Vec<Item>,
    meta: DocMeta,
}

#[derive(Deserialize)]
struct PartialMeta {
    name: String,
    version: i64,
}

#[derive(Deserialize)]
struct PartialDoc {
    meta: PartialMeta,
}

fn main() {
    let mode = std::env::args().nth(1).expect("usage: serde_typed <partial|full> <doc.json>");
    let path = std::env::args().nth(2).expect("usage: serde_typed <partial|full> <doc.json>");
    let doc = std::fs::read(&path).expect("read doc");

    // Reject-gate probe first: one parse, INVALID on failure.
    let ok = match mode.as_str() {
        "full" => serde_json::from_slice::<FullDoc>(&doc).is_ok(),
        "partial" => serde_json::from_slice::<PartialDoc>(&doc).is_ok(),
        _ => {
            eprintln!("unknown mode {mode}");
            std::process::exit(2);
        }
    };
    if !ok {
        println!("INVALID");
        std::process::exit(1);
    }

    let start = Instant::now();
    let deadline = Duration::from_secs(3);
    let mut passes: u64 = 0;
    let mut sink: i64 = 0;
    while start.elapsed() < deadline {
        match mode.as_str() {
            "full" => {
                let v: FullDoc = serde_json::from_slice(&doc).expect("valid");
                for it in &v.items {
                    sink += it.id
                        + it.name.len() as i64
                        + it.email.len() as i64
                        + it.tags.len() as i64
                        + it.meta.k
                        + it.meta.note.len() as i64;
                }
                sink += v.meta.title.len() as i64 + v.meta.version;
            }
            _ => {
                let v: PartialDoc = serde_json::from_slice(&doc).expect("valid");
                sink += v.meta.name.len() as i64 + v.meta.version;
            }
        }
        passes += 1;
    }
    let secs = start.elapsed().as_secs_f64();
    println!("passes={} seconds={:.6} sink={}", passes, secs, sink);
}
