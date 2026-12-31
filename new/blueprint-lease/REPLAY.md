# 20.2 · Run the experiment

Unpack the archive and verify `sha256sum --check --quiet SHA256SUMS` at its root. Enter `new/blueprint-lease`. Use Python 3.12 with assertions, Bash, Rust and Cargo 1.90 with access to the locked dependencies, Lean 4.36.0 with its bundled solver and Node 24. For the offline display checks use Python Playwright and Chromium. Installed tools and package caches are external.

~~~sh
python3 -Bu replay.py --browser
~~~

This verifies the [48 Git and byte receipts](evidence/dependencies.tsv), recovers the untouched Dec 21 compiler to scratch, replays 77 archived programs and 289 judgments, rebuilds it in release mode, and links [the scheduler](host.rs) against the existing library. It compares outputs and regenerated native jobs with the archive. The ordinary checks skip browser work if `--browser` is omitted. To use an existing Cargo build, pass `--exe /absolute/path/to/obelisk-lang`. The matching dependency directory must be adjacent to that executable. No edits to the engine are made. A test build uses temporary work space and can take several minutes.

## Try a continuing bank

The example below uses a prebuilt original executable in `$exe`. The registered host expects compiler-generated programs with no trailing proof directives. The static CLI specimens in `native/` add one deliberately scored judgment each. They are supplied for inspection and standalone checks.

~~~sh
bash build.sh "$exe" ./registered
python3 -B - <<'PY'
from bank import Bank
from pathlib import Path
for name,mode,sched,job in [
    ('stored','Sealed','dual','data'),
    ('present','Live','stagger','reuse'),
    ('broken','Live','stagger','reuse')]:
    raw,meta=Bank(6).emit(mode,sched,job,fault='copy' if name=='broken' else '')
    Path(name+'.obl').write_bytes(raw)
PY
printf '0 1 21 4 8\n1 1 21 4 8\n2 1 21 4 8\n0 1 21 4 8\nEND\n' |
  ./registered 5 stored.obl present.obl broken.obl
~~~

The five command fields are installed continuation index, current authorization, X, Y and Z. The first two jobs give `11`, meaning acceptance and true. The copied live intervention is refused. A later request to the valid snapshot is also refused because this episode has ended. Use quota 1 with two well-formed requests to test expiry. Send grant 0 to revoke. A delivered `10` means a genuine false scalar. END is external and explicit. A malformed transport stream outside the integer command grammar is a host error. All scheduling and state handoff are ordinary external orchestration.

### Independent plain language tests

~~~sh
"$exe" run native/U6Sealeddualdata.obl
"$exe" run native/U6Liveserialreuse.obl
"$exe" run native/U8Strictstaggerdata.obl
"$exe" run native/Open6extra.obl
"$exe" run native/Open6copy.obl
"$exe" run native/Open6move.obl
"$exe" run native/U6erase36.obl
"$exe" run native/Panel8U.obl
"$exe" run native/CrossBlock.obl
"$exe" run entropy/Tag.obl
~~~

A correct judgment about an undetected monitor move, refusal or lost auxiliary is a passing adverse experiment. Every scored program is also individually inverted. The normalized compiled source for every adaptive policy is emitted independently of expected responses. Cli pricing excludes the trailing `prove force` audit. It never supplies a result.

## Proof and dependency map

| Obligation | Executable | Result |
|---|---|---|
| Capture, tag removal, return chain, pilot, timed release | [Compiler](bank.py) and [scheduler](host.rs) | [Immutable programs](native), [controls](evidence/controls.log) |
| Exact re-execution of adaptive branch decisions | [Driver](run.py) and [pinned controller](../blueprint-quadratic/controller.py) | [126 sessions](evidence/sessions.jsonl), [four mixed sweeps](evidence/sweeps.jsonl) |
| Bounded blocks | [Bit circuit](blocks.py) | [14 additional sessions](evidence/bit-sessions.jsonl), [receipts](evidence/bit-controls.jsonl) |
| Continuous five-bank execution | [Ordered integration](integrated.py) | [Inputs and replies](evidence/joined.jsonl), [cost](evidence/joint-cost.json) |
| Roster and failure cases | [Negative tests](controls.py) | [334 normal and inverse digests](evidence/controls.jsonl) |
| Independent every-triple comparison | [Rust](audit.rs) | [All 34,078,720 triples, transition and return tests](evidence/rust.log) |
| Sticky width, calibrated dual, paired schedule, tree bounds, expiry | [Lean scope](lean/README.md) | [Theorem dependencies](lean/axioms.txt) |
| Phase, recovery and public signal deadline | [Orbit arithmetic](entropy/audit.py) and [native codec](entropy/codec.py) | [Census](entropy/audit.log), [native checks](entropy/native.log) |
| Exact work and storage | [Program prices](cost.py) and [sums](ledger.py) | [Phase prices](evidence/memory.json), [matched totals](evidence/totals.json) |
| Display and dependency graph | [Source](visual/README.md) | [Interactive atlas](visual/index.html), [static PDF](visual/plates.pdf), [browser results](evidence/visual.log) |

The five formal modules prove the listed mathematical parts. They do not verify the complete Rust toolchain, external actuator installation or allocator. The independent Rust model checks every input triple, along with the explicit schedule laws, over values. The command-by-command native evidence covers the named applications, controls and their exact histories. The entropy source sweep uses integer arithmetic on the historical masks. The scalar and recovery jobs execute in native code. See [source accounting](COST.md) for the boundary.
