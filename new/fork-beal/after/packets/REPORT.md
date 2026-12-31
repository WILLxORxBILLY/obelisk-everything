# Report 14 · Which prefixes can we discard?

[Reproduction index](README.md) · [Report 13](../issue/REPORT.md) · [Exact starting commit](https://github.com/WILLxORxBILLY/obelisk-everything/commit/c5900c29e52a78b36d80fa18fdc62e277834609b)

We assume a fixed polynomial-clocked $D_m$ when invoking exclusion. On a disclosed circuit enabled on at least half its tapes, with exactly one nonblank colour among $m+1$, it returns any different colour. On every failed promise its normalized answer is arbitrary. $m\ge1$ is fixed. The results below leave the universal implication to deterministic dense witness search open.

## 1. Two positions do not remove the product cost

[Proof, converse and cost](MATCHING.md) · [Actual circuits](matching.py)

Two samples needed zero matching products on Report 13's adversary. Two independent dot products and two tags change the price to exactly $r-2$ products at width two, even with arbitrary extra tape, correlation, validity flags and syntax-aware matching. Cycling the tags at width four costs zero. This is the matching price alone. The printed two-point exclusion circuit for $r=6$ takes 174,038 bits.

Without a product budget, requiring two distinct positions whenever possible, one flagged item per ordered pair, has the same universal strength as the entire menu of Report 13. Sorting balanced packets and choosing neighbouring ranks proves the constructive direction conditional on promise zero-error simulation. No such simulation follows here from exclusion alone.

## 2. A uniform compiler that goes beyond peak two

[Proof and clock](QUADRATIC.md) · [Literal decoder](quadratic.py)

Work on the actual issued answer circuit, including all illegal branches. Pull necessary quadratic equations through disclosed triangular changes of variables. Pack the equations as coefficients of a polynomial over a small binary field. Weight each tape by its fraction of roots. A simultaneous zero gets one, every other tape at most the degree divided by field size. Sum exactly on a prefix by quadratic character elimination, then floor. The same weight applies at every depth. There is no accumulation of estimation errors and no supplied solution cover.

This handles polynomial unions of complete recognized terms and provides a checked budget test even with opaque gates. It admits arbitrary rank and arbitrary masks of earlier bits. A single system fails on a rare Hamming ball, even after an arbitrary triangular change and polynomial exceptions. A polynomial union can evade that obstruction. The difference matters for the full-cube program.
