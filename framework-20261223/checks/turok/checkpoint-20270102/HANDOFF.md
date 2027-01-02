# Turok session: checkpoint handoff (2027-01-02)

Agent-written. Branch `claude/turok-files` of `WILLxORxBILLY/obelisk-everything`. This commit adds
`framework-20261223/checks/turok/checkpoint-20270102/`: the whole scratch area of this session (below), plus this file.
Earlier pushed work is unchanged (last research commit before this checkpoint: 512a5ba6).

## Source pins
- Repo base of this branch: 512a5ba60cad6768e015ac127bd125a064c4fcc4 (claude/turok-files before this checkpoint).
- Framework branch read last: claude/obelisk-framework-walkthrough at 630a3e46252a707c7031447bc828fc2aeee02fd3.
- Joint handoff: new/joint-acquisition-frontier/NEXT-JOINT-PRIMITIVE-CLOSURE-20261231.md at 20f037ea12ac5a8a34aeb5f2e763295319472c98.
- Lean 4.36.0 + Mathlib commit fc4f59e577feb1a4956671bc04ac18aaaf8cd842 (local); Framework rechecks on Lean 4.15.0 + Mathlib v4.15.0.
- Bill data: framework-20261223/checks/BillFrontierCircuits.json (Maldacena step 276), copied in joint-bill/.
- python-sat 1.9.dev28 (CaDiCaL 1.9.5) for circuit searches; nauty (-lnauty) for dfs4.

## State of work
- Main document: `scratch/final/turok-ghost-parity.md`, version 74 (sections up to 7bx; results up to BZ). Zip not included
  (its contents are `scratch/final/`).
- Pushed and natively rechecked by the Framework session: Common_9 to Common_23, joint-twist (TwistSign.lean),
  joint-converse (Converse.lean), joint-pauli (Pauli.lean), joint-bill, joint-runs, and the others under checks/turok/.
- Result BZ: both comparings that step 276 left open are within the factor 1 (8 and 9 products for 9 turns).

## Remaining job: the main-pair code search (NOT running now; stopped at its time limit, not restarted)
Progress at checkpoint:
```
d6+d6+d6+d6+e7+e7: parts complete 131/400; classes so far 0; labelled codes so far 0; (finished sub-pieces at dimension 4: 2200)
d4+d4+d4+d4+d8+d8+d10: parts complete 130/400; classes so far 132; labelled codes so far 27900288000; (finished sub-pieces at dimension 4: 2140)
```
- Files: `scratch/orb/`. Binary: `dfs4` (build: `gcc -O2 -o dfs4 dfs4.c -lnauty`). Inputs per pattern: `<pattern>.frame`, `<pattern>.bin`.
- Restart (resumes; skips every piece with a .done file): `scratch/orb/run_main4.sh` (4 jobs at a time, xargs -P 4).
- Status: `python3 scratch/orb/status4.py`.
- Earlier stages to combine: `main2/` (mod 400), `main3/` (mod 4000 at dimension 3), `main4/` (SPLIT4="s 10" at dimension 4).
  The final count must read main2 + main3 + main4 together; a piece's codes are the union of its sub-pieces (checked on part 76).
- After all 400 parts of both patterns are done: run `post.py` on the union of codes, compare A8 and t between
  d6+d6+d6+d6+e7+e7 and d4+d4+d4+d4+d8+d8+d10, write a document section, rerun, rezip.
- Note: d6+d6+d6+d6+e7+e7 has found 0 classes so far in 131 parts.

## Other open items (not started)
- The factor 1 in general (hard problem 2). Cut method: f = f0 XOR l*D, products <= 1 + products(f0) + products(D).
- Offers from other sessions (only ideas): native model of the weight on readers (closure/weight/), of Ellis run 94's
  sharing theorem, of Pusey 438/442 (sign tables, Bell bound 2 vs ports 14/5), and Pusey 478's boundary lead.

## Exact commands used for checks
- A native-style folder NN-x: `python3 genK.py; python3 run_obl.py Common_M.obl; python3 check_indep.py; python3 flips_sig.py Common_M.obl`.
- Everything: `cd scratch/final && python3 rerun.py [folders]` (the full run takes over 1 hour on 4 cores).
- Bill: `cd scratch/final/82-bill && python3 verify_bill.py c14_circuit8.json c25_circuit9.json`.
- Lean: `scratch/final/73-pauli/run.sh` (needs the Lean toolchain; paths in lean_env.sh are local).

## Not preserved in this checkpoint
- `scratch/lean/` (3.7 GB Lean toolchain; reinstall Lean 4.36.0 and build Mathlib at the pinned commit).
- `scratch/pdf/` (third-party arXiv papers).
- `scratch/ext*` (extracted copies of pushed commits), `*.index` (temporary git index files), `tmp.*`, `__pycache__`,
  `*.olean`, `*.ilean`, `*.zip` (the document zip; its contents are included).
- Files over 50 MB are stored split, in `<file>.parts/` with sha256 (rebuild: `cat <file>.parts/part.* > <file>`).
