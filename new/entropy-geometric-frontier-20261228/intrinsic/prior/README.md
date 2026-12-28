# The packet minimax game rules out the proposed prior

[Prior.lean](Prior.lean) uses the archived [score](../../../../3-studies/gravity-and-charge/earlier/gravity-complexity/Projection.lean#L62-L81) and [operator coefficients](../../../../3-studies/gravity-and-charge/earlier/gravity-complexity/Bridge.lean#L17-L23). In this game one unknown address receives all the early glides. The [sign law](../../../../3-studies/gravity-and-charge/earlier/gravity-complexity/prediction.md#L19-L30) is conditional. The original optimization takes a worst case over counts and addresses.

For $n\ge2$ sites and $K>0$, suppose the possible early counts are $0,K$ and every concentration of $K$ glides at a single address is allowed. Ask whether the minimax problem itself can select the required weights via a **least favourable prior**, a distribution whose minimum expected prediction cost equals the minimax value $B$. Write $\pi_i$ for the joint mass of the curved history and address $i$, and $f_i$ for flat mass assigned to that address. Any split of the flat mass works because zero glides give identical loss at every address.

For a prediction $X$, let $R_p(X)$ be its expected archived score. The mean signal at site $i$ is $Y_{ai}=D_aK\pi_i$. Expanding the original square loss gives exactly

$$R_p(X)-R_p(Y)=\sum_{a,i}(X_{ai}-D_a K\pi_i)^2.$$

Thus $Y$ is the unique Bayes predictor. The robust optimum $X^*_{ai}=D_aK/n$ from the archive has $R_p(X^*)\le B$ under every prior. Consequently

$$ B-R_p(Y) \;\ge\; K^2\sum_i(\pi_i-1/n)^2 $$

since the archived $D$ has first component one and the others zero. Equality of the Bayes value to $B$ forces every $\pi_i=1/n$, leaving **zero flat mass**. Conversely under exactly that prior the archive's [location sum identity](../../../../3-studies/gravity-and-charge/earlier/gravity-complexity/Radius.lean) gives $R_p(X)=B+\sum_{a,i}(X_{ai}-X^*_{ai})^2$.

For all packet sizes $q>0$ with $n=6q$, $K=4q$ the proposed curved mass $4/147$ is therefore excluded. This is a conditional obstruction to choosing the distribution through the existing game. The [different full-information calculation](../../../../3-studies/gravity-and-charge/earlier/gravity-complexity/Bridge.lean#L54-L59) optimizes separately for each attainable history and supplies no relative mass at all.

## Replay

Set `MATHLIB` in the shell to a prepared checkout of Mathlib at `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, Lean 4.36.0. Run `bash check.sh` in this directory. The [script](check.sh) builds seven unchanged archive files in a fresh scratch tree before checking the new file with warnings as errors. The [log](lean.log) records each SHA-256, invocation and exit. The five new dependency checks cover the excess identity `gap`, the bound `uniform_bound`, the two directions `least_iff`, existence `exists_least` and `packet_excludes`. Printed dependencies are limited to `propext`, `Classical.choice` and `Quot.sound`. No new axioms or proof placeholders are used.
