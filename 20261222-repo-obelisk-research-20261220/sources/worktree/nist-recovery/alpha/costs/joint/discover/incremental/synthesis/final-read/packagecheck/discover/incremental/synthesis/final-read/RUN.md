# Replaying the one-count experiment

Open [FinalRead.html](FinalRead.html) offline. Choose a dataset and transition, drag to rotate and select one of the four witnesses below the plot. The archive places this file under discover/incremental/synthesis/final-read alongside the frozen inputs needed by the scripts. Use a fresh extraction to preserve the captured evidence. Executables are excluded.

## Independent checks

From the final-read folder run the following. Python 3.9 or newer is sufficient for the archive checks. The independent matrix calculation in verify.py needs NumPy. The stored run used NumPy 2.0.2.

```sh
export PYTHONDONTWRITEBYTECODE=1
shasum -a 256 -c manifest.sha
python3 validate.py
python3 verify.py
python3 witness.py
python3 stats.py
python3 makeview.py
```

The verifier checks every four-bit state of the prior-target code. It computes all optimal posterior costs via signed integer margins across the legal mask family and directly scores each decoded tree. The memory sweep uses the compiled solver, with all independent certification concentrated on the four-bit primary condition. The 84 receipt files each contain a request with an expected digest and two identical native responses. The standalone validator checks stored equality and the link from application output to trial actions. Invoking the installed engine afresh is a separate check.

## Native replay

Use macOS with Apple Swift and clang++ and the matching installed, read-only Obelisk core. The pinned launcher path in pin.py is /Users/will/Developer/obelisk-v6-wt/obelisk-core. The build script copies the 11 non-entry Swift files to src and compiles the extension only here. The src snapshot and its checksums are included. The engine is never rebuilt. For an offline build of just the extension from that snapshot use the final swiftc line from build.sh. The precompiled comparison program less.json is included.

```sh
python3 prep.py
python3 pin.py
bash build.sh
bash cc.sh
python3 sweep.py audit
python3 verify.py
python3 replay.py
python3 compare.py
bash export.sh
python3 isolate.py
python3 sweep.py
python3 stats.py
python3 check_metrics.py
python3 makeview.py
python3 validate.py
```

The original workspace also supports bash ../../check.sh in this directory using Lean 4.36 and the existing shared cache, and node test.cjs using the previously installed Playwright and Chrome. Prior data and kernel fixture replays require the original workspace. The 23 historical jobs reference the older fbaa92b2 binary. Their exact results were matched using the frozen historical installation. The active engine SHA-256 starts with 257b04c0. A prior floating-point verification attempt raised a NumPy matrix multiplication warning. The saved final verifier runs entirely on integer margins and all checks passed.

## Data dictionary

- counts and networks txt files are the boundary-free test input, containing public context calibration, question masks, nominal weights and four target arrays. The prefix sent to the encoder excludes future words. The planner receives only the new calibration and its public prior. An old context's record is never carried into another context.
- In the .cases files each line contains stage 1, 2 or 3, zero-based context and scenario, stored code, zero-based final cut, actual count, incurred loss, oracle loss and seven policy bytes. The first three policy bytes are question IDs with 0 for stop and one-based IDs in increasing mask order. The other four are packed predictions for binary answers 00, 01, 10, 11. Scenario zero is unchanged. Remaining scenarios are the ordered distinct source and destination indices in lexicographic order. Transducer labels in the display are one-based.
- The context .log files store stage, context, scenario count, oracle, adaptive, fixed and no-read total losses, best fixed cut ID, attained states, payload bytes, selector bytes and number of distinct selected masks. The .router files contain the actual compiled decisions. The .bank files store stage, context, state, action, nominal count, and the three seven-byte policies in reply-change order. A nonattainable slot is zero.
- results.csv is the accuracy sweep. cpu.csv is the timed run. Its audit-only score fields such as fixed and oracle are placeholders. The adaptive score and complete action and decoder checksums are verified against the audit. Time fields use nanoseconds, RSS uses bytes. Run 0 is excluded. Trial deployment is repeated 32 times per tomography context and 1,024 per network context and divided by that repetition count. The timing proxy adds setup, calibration, planning and one normalized traversal, excluding reporting and final release of local containers. It includes creating and clearing a transient in-memory source in the deployment loop. profile.csv contains separate instrumented trials. Detailed per-run values and quartiles are in stats.json.
- Code names ob and direct compare exhaustive native versus classical selection on identical cost vectors. obfast and pruned use the same attainable lower bound for early exit. index and spread change the early sketch. The policy bank and timing methods are in trial.cpp and Native.swift. General library overhead is visible in whole-process peak RSS.
- The source makes exactly one aggregate return per trial. The code-to-reply relation is simulated in RAM in timed trials. The independent isolation run precompiles public banks for all states, shuffles the private trials, obtains the four-bit record before executing each announced target's query program, then closes the source process before decoding. There is no device I/O in the CPU benchmark.
