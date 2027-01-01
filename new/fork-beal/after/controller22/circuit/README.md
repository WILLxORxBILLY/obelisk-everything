# One offer inside the controller

Open [index.html](index.html) offline or inspect the [plate](plate.png). Choose an encoding by its bar or the design menu, then follow any wire through its XOR operands, direct uses and current value. **Take step** applies feedback, including the self-loop on refusal. The opening case admits E at state 4, retaining grade 163 and changing the private name. In cut11 only p43 contributes to y12 here.

Each bar runs from zero on the same 70-product scale. Its three lengths count independent generators of the required quadratic span, additional state products, and mixed products. Every gate is charged, even an unused bank generator. The [price theorem](../COMPILER.md) fixes the name chart, mandatory span and separated mixed layer. The global circuit minimum remains unresolved.

[build.py](build.py) reads [states](../rows.json) and [compiled masks](../nets.json), recomputes dependency depth, quadratic column elimination, unused gates and all 18 outputs. It converts wide integers to exact index lists before embedding them into [the template](template.html). [render.py](render.py) compares all 529,550 browser wire values with Python, checks register feedback and rendered cost lengths, and reproduces the plate. No samples, estimated uncertainty, invalid inputs, physical timing or hardware execution enter these calculations. Native and HDL replay live in [execute.py](../execute.py).

Use Python 3.10+, Playwright for Python and Chromium at `/usr/bin/chromium`. From this directory in Bash run

```bash
set -eo pipefail
python3 -IB build.py | diff -u build.log -
python3 -IB render.py | diff -u render.log -
```

The exact PNG comparison requires matching Chromium, fonts and rendering environment. Use `--write` to regenerate intentionally.
