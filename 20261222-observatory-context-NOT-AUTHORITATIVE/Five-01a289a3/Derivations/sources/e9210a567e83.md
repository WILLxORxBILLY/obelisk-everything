# Commutation and memory

[Proof for M](PROOF.md) · [Five-cell separation](GAP.md) · [Interactive 3D viewer](index.html) · [All direct additions](prices.json) · [8K frames](rays-8k.png) · [8K sectors](cases-8k.png)

**Adding (1,32,33) to M costs 24.** Forty of the 42 additions with sixteen certified sectors cost 24. The other two cost 32. These optima hold for unrestricted detectors and are attained centrally. The previous direct prices elsewhere remain valid. The five-cell input in gap.json separately establishes a strict noncentral advantage of 64 against 128.

## The Direct Price Ledger

[prices.py](prices.py) joins the new certificates to the previous [direct bounds](../direct-prices/rows.json), with an explicit check that all refinements lie inside the old intervals. [Saved run](prices.log)

| Unrestricted local dimension after one addition | Count |
|---|---:|
| 16 | 158 |
| 24 | 40 |
| 32 | 16 |
| 64 | 10 |
| Still within [16,32] | 65 |

This gives 224 exact direct prices out of 289. The previous [future witnesses](../RESULTS.md#the-two-completions-theorem) permit further additions, which can change these prices. The remaining 65 do not acquire a lower bound of 24 from the present sector argument.

## Reproduce

The saved certificates can be checked with Python 3.9 or later and the standard library. Run in this folder with the supplied parent directory layout. No Lean installation, compiler, package installer or network connection is required for verification.

    python3 -B verify.py
    python3 -B verify_core.py
    python3 -B verify_gap.py
    python3 -B prices.py 1 32 33

[verify.py](verify.py) checks the 42 sectors, upper constructions, offset budget, integer phase contradictions and qubit exclusions. [Output](verify.log). The first lines replay the earlier intervals before refining them. [verify_core.py](verify_core.py) independently derives both exceptional lower bounds using a queue, reversed alphabet and fresh binary elimination. [Output](verify_core.log). [verify_gap.py](verify_gap.py) checks the five-cell construction independently of its generator. [Output](verify_gap.log).

For regeneration, [certify.py](certify.py) uses the parent scan program or a local executable compiled from [scan.cpp](../scan.cpp). All outputs are written in this folder. The supplied input [lines.json](../lines.json) fixes the address convention. A four-qubit flag certificate only uses the requested labels and identity. Unassigned labels can be filled injectively.

    c++ -std=c++17 -O2 ../scan.cpp -o scan
    python3 -B certify.py > results.log
    python3 -B exceptions.py > exceptions.log
    python3 -B gap.py > gap.log
    python3 -B prices.py > prices.log
    python3 -B render.py

[View test](view.cjs) uses Playwright and optional CHROMIUM. [Output](view.log). The viewer runs offline without dependencies. The four-dimensional sign patterns describe the excluded dimension-16 hypothesis. The 25 directions are literal axes of qubit spin operators.

## Efficiency boundary

For any extension of M the orbit calculation is reusable. A qualifying sector certificate forces 24, and an injective four-qubit signed word assignment then closes the price. The frame-rank argument gives a separate certificate excluding central solutions. These tests only consume relationships and witnesses. They do not give a polynomial-time method of finding the witnesses for every input. The universal predictive closure remains defined by quantification over common futures.

Results here are mathematical proofs with executable finite checks. They are outside the Lean registry. The five-cell example is an existence proof without a minimal-size or literature priority claim.
