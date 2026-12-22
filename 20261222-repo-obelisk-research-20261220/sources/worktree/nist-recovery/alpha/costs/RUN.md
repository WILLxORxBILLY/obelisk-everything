# Reproduction

The exported costs folder belongs under nist-recovery/alpha. From costs, the checked read-only engine is ../../../obelisk-core/obelisk. Prior inputs are ../data.json and ../scores.json. verify.sh checks the archived results. With the original workspace layout and Xcode tools, run the following in costs.

```
export PYTHONDONTWRITEBYTECODE=1
python3 prepare.py
bash build.sh
python3 measure.py
python3 adaptive.py
python3 profiles.py
python3 carry.py
python3 project.py
python3 assemble.py
bash check.sh
node test.cjs
```

Only build.sh compiles the side benchmark. It copies eleven frozen Swift source files into scratch and supplies a separate timing main. No existing engine is rebuilt or modified. check.sh runs standalone Lean against v7. Optional screenshot checks use the original parent testing/node_modules/playwright-core and installed Chrome. Source inputs from the earlier NIST studies were validated before timing. Keep the archive for comparison before re-running any script that regenerates an output. Times vary.
