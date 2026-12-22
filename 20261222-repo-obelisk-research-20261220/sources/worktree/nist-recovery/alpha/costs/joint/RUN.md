# Reproduce

Open Joint.html directly for the offline scenes. The ZIP root contains a costs directory and this study under costs/joint. The four primitive target masks, menus, weights, winning policies, baseline policies, ambient dataset and native requests are included. From the extracted costs/joint folder run the read-only integrity checks first.

```sh
export PYTHONDONTWRITEBYTECODE=1
shasum -a 256 -c manifest.sha
python3 audit.py
python3 scene.py
```

The remaining commands require the existing Apple silicon workspace. Use the original nist-recovery/alpha/costs/joint location with ../../../../obelisk-core and /Users/will/Developer/obelisk-v7 available. The engine is external and pinned. build.sh copies the frozen Swift sources to a local scratch folder and checks source hashes. Only the separate timing executable is built. Running again replaces local evidence, so keep the archive for comparison.

```sh
python3 setup.py
bash build.sh
python3 measure.py
python3 audit.py
python3 replay.py
python3 scene.py
bash check.sh
node test.cjs
```

The final command uses the parent Playwright and Chrome. The 39 compressed wave files store request, result and digest-checked repeat. Each contains already compiled memory.compose programs. pinned/ stores compilation and all-input application receipts. plans.json stores UInt64 values as decimal integers, so read with a lossless integer parser. The browser consumes the decoded certificates instead. Timings are expected to vary across launches.
