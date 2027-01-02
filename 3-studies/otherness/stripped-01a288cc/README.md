# Obelisk, stripped down

**A program builds questions. A replacement is safe when it preserves every answer the caller can require.**

## Write

Supply binary questions on the same cases. Each can be read repeatedly on the same snapshot.

    q ::= input | other(q, q)

An input names an available question. In the original comparison model, item a supplies the question D(a,–). At probe z, other(p,q) answers 1 exactly when p(z) and q(z) differ. A program may name an earlier result and use it again.

On a witnessed pair in a symmetric comparison with silent diagonal, the two input rows are 01 and 10. Combining them gives 11. Combining either with itself gives 00. Two items suffice for four questions. No four-name type is required.

## Check

    recover(R,q)  iff  for every x,y, R(x) = R(y) implies q(x) = q(y)

R is what survives. q is what must still be answerable. If the implication fails, show the two cases. Otherwise each occupied code has one answer.

* **Force** restricts the check to one occupied code. No compatible case means infeasible.
* **Reuse** checks the next retained code from the current code and reported command. Treat refusal as a separate outcome. Check any required reply too.
* **History** takes cases to be past runs and questions to be allowed future observations. Equal answers for every continuation suffice for prediction. Exact reconstruction of the past requires an injective record.

These are uses of one test. The test belongs to the checker.

## Add only when needed

**Boolean construction.** Supply constant 1 when licensed. Keep XOR and sharing free. Add one paid operation, change(p,q) = p AND q, if nonlinear answers must be built. On inputs 00, 01, 10, 11 every free column has even parity. AND gives 0001. One product is necessary and sufficient here. Other nonlinear binary gates can fill this role. If only final Boolean expressibility matters, NAND alone works, but gate counts change.

**Actual execution.** Supply the allowed actions, their effects and the required view. To run autonomously, also supply a selector or derive it. A grammar of possible questions gives no firing order. Two programs with equal values may still differ in observable events or cost.

## Run one example

    x = 0011                    supplied on cases 00, 01, 10, 11
    y = 0101                    supplied on the same cases
    other(x,y)  = 0110          free
    change(x,y) = 0001          one paid product

Keeping only the last answer works now. Flip x. Cases 00 and 01 had the same answer and now give different answers. With either input independently flippable, every pair can be separated by sending one case to 11. Four states are necessary. Storing x and y achieves them.

This is a proposed reduction for pure finite readings and a deterministic preservation contract. The older ternary exchange axiom, physical instruments and other imported models retain their own premises. No general equivalence to all of v8 is claimed.

[Interpreter](core.py) · [Lean proofs](Cut.lean) · [Verification](lean.log) · [Finite checks](tests.log) · [All 209 decisions](cuts.csv) · [Source reduction](../foundations-01a289f0/README.md) · [Cost model](../blueprint-01a288cc/cost.md) · [Original grammar](../../obelisk-v8/SPEC.md)
