# Every switch up to the last

[Open the complete paper and interactive census](Switches.html) · 11 December 2026

Give each row and column of an \(N\times N\) table one of \(q\) labels. A cell is 1 if the two labels differ. Keep just the row and column parities. Which record fits the greatest number of distinct tables? Call it a switch if increasing \(q\) to \(q+1\) changes the set of winners, counting ties.

**For sufficiently large squares, every increase from three labels onward changes the answer until one final switch. The answer then stays fixed.** Let \(Q_N\) be the last switching index, so the final change is from \(Q_N\) to \(Q_N+1\) labels. Let \(J_N\) count changes starting at three labels. Then
\[
 J_N=Q_N-2,\qquad Q_N=\frac{N}{\log N-2\log\log N+c_N+o(1)} ,
\]
where \(c_N=\log 2\) at even \(N\) and \(\log 4\) at odd \(N\).

The leading constant is one. The earlier argument only placed it between \(1/12\) and \(2\). The difference between even and odd sides grows without bound. Within a single parity the last index can only stay put or advance by two when the side grows by two.

### A square of side 60

The following records use difference bits. Every reported maximum is taken over all record weights.

| Available labels | Record with the most compatible tables |
| --- | --- |
| 3, 5, 7, 9, 11, 13, 15, 17 | All zeros |
| 4, 6, 8, 10, 12, 14, 16, 18, 20 | All ones |
| 19 and 21 | Two tied records, constant rows and opposite constant columns |
| 22 onward | All ones |

The final switch occurs from 21 to 22 labels, so there are 19 changes. This is an exact finite calculation. The general proof uses upper bounds on every record with a nonconstant margin and comparisons between the remaining four.

## Proof map

1. [The last switch and every switch before it](switches.md) gives the main statements, the exact order of the winners, the two real boundaries on even squares, the one boundary on odd squares and the rounding argument.
2. [Plateaus and rounding](rounding.md) derives the same-parity step law, the lengths of plateaus and the limiting joint distribution of the two rounding errors. In particular, on even squares the two rounding errors become independent in the limiting empirical distribution.
3. [Exclusion](exclude.md) rules out every record that has both bits on a single margin. It also proves the permanent winner at large alphabets.
4. [Constant-margin estimates](uniform.md) computes the competing counts through their first relative correction, uniformly across the transition.
5. [Small alphabets](small.md) supplies the earlier estimate used at the bottom of the range. The paper is self-contained.
6. [Related work](prior.md) distinguishes established enumeration problems and the switching question. Publication priority remains open.

The proofs use equality bits because their ones form disjoint rectangles. On odd squares this complements every displayed difference bit. A record with opposite constant margins is called mixed. A record that varies within a margin is called split. The exclusion argument writes \(\nu\) for the tilted scale comparable to \(x\). In the transition comparison \(\lambda=N/q\).

## Verification

[The full results](results.json) contain two levels of finite checks.

- **All records.** For every \(5\le N\le64\) and \(3\le q\le N+1\), the [rectangle census](census.py) counts every parity weight pair up to transposition. These 2,010 combinations cover 2,251,465 weight pairs with multiplicity across the different sizes and budgets. The independent [constant-margin formulas](transition.py) agree on all three counts. No split record won or tied. The predicted order and consecutive switches held on all 60 squares. There is no asserted general starting size of five.
- **Constant margins only.** Additional exact comparisons cover each side from 65 to 256 and sides 500, 501, 1000 and 1001. Those checks do not eliminate split records at these specific finite sizes.

The corrected terminal rounding formula returned the exact last switch on 54 of the 60 fully checked squares. It underestimated by two at sides 12, 17, 18, 24, 45 and 58. The asymptotic proof allows exceptions. In the same range the uncorrected real root rounded correctly on 19 squares. The earlier boundary on even sides has a different finite behavior. Its correction missed five of 30 cases compared with two for the uncorrected root. The approximations use floating point only for root evaluation and plotting. All table counts and winner comparisons use integers.

Run the following commands from this directory with Python 3.9 or newer, Lean 4.36.0 and Node.js 22. The Python check takes several minutes on a laptop.

~~~sh
python3 -B verify.py
lean -DwarningAsError=true Interval.lean
node test-reader.cjs
~~~

[Interval.lean](Interval.lean) proves the discrete implication from the parity pattern to consecutive switches and their exact count, plus the integer implication behind the two-step law. [Axiom report](interval-check.txt). The analytic arguments are written proofs. They have not been formalized in Lean.

The interactive reader embeds its own counts and pre-rendered MathML. Rebuilding it with build.cjs requires KaTeX 0.16.22 and marked 15.0.12. Controls were tested using a DOM stub, followed by HTML parsing and local-link checks. There was no visual browser inspection.
