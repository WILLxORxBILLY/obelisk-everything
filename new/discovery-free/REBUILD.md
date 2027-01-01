# Rebuild from 65,536 bytes

[Driver](rebuild.py) · [Recomputed initial alternatives](ledger/source.json) · [Wall and CPU bill](ledger/bill.json)

The [initial builder](source.py) synthesizes all four visited prefixes without a 185 stop rule. The third has 184 products. The selected path then runs four seeded edits with symbolic checks, the decoder replacement, the shared-factor search and conditional product rewrites. It starts from the full relation and copies only source code to its working tree. At the end it compares plans, traces, programs and certificates with the archived answers. It does not start with the 185 or 184 circuit. This is input separation on the local filesystem, without an OS isolation claim.

```bash
python3 -B rebuild.py
lean Interface.lean | diff -u Interface.log -
```

From new/discovery-free, CPython 3.12.14, g++ 14.2 -std=c++20 -O3, Lean 4.15.0, exit 0. The measured synthesis replay took 188.917 wall seconds and 188.688 CPU seconds, peak child RSS 335872 KiB. The three Lean implications have no axioms. No finite search or rank computation is claimed as a Lean proof.

The selected path reuses the successful prefix index, solver families, seeds and trial lengths. The search that found the path cost more. The recorded child CPU seconds in trials, next, third, guard and low sum to 882.369, including losing seeds, two compiler builds, alternate bases and symbolic checks. That total overlaps the replay and omits multiple stages. The replay price is for repeating the chosen construction. It is not an all-time discovery total.
