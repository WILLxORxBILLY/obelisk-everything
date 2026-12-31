# Authenticate the service without revealing the answer

[Paired echo theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a6455541/new/integration/report-18/01-binding.md) · [Independent checks](panel.py) · [Native wiring](native/Native.md)

## 1. Which evidence is harmless on the honest subspace?

Use a fixed continuing circuit, the same first basis $v_i$ on every call and one fixed last profile $w_i$ per lane. Assume a trusted capture of the actual aggregated echo and no transient impersonation between calibration and service. With $L$ known, compute $S=\operatorname{diag}(LB^{-1})$, $t=L^{-1}S$. Every first column hits $t$. Integration 18 compares two launches with the same $y=T_t L^{-1}z$:
$$
  R(t,y)+R(0,y)+B(S,y)t+z=(A+F)F^{-1}z,\qquad
  A_i=B(w_i,t)w_i.
$$
Indeed the difference immediately before the last turn is $(B(v_i,y)+B(t,y))t$ on lane $i$. Summing after its final turn gives the formula by even rank and $F^tBT_t y=F^{-1}z$. Zero on a spanning panel forces the same profile on each return since each $v_i$ is nonzero. Restricting to orthonormal coordinates and omitting row $j+1$ cyclically in column $j$ suffices by the peer proof. A passing map then has no odd fixed vector, so no silent return is possible. Its columns must now be even and have weight at most one.

There is a further fact about **the uncorrected individual readings**. On every honest installation $R(0,y)=0$ lane by lane. Thus even $R(t,y)=B(S,y)t+z$ is common to *all* honest frames with that aggregate. The entire raw vector transcript of these two end taps can be kept at zero additional matched loss on the honest subspace. This is true even for a superposition of the honest alternatives, if each measurement is a clean coherent computation followed by uncomputation of all private paths. An orthogonal record of any distinguishing intermediate lane need not be free. On the rank-six pair, first lane after the first visit is 33 versus 32. On the rank-eight pair it is 32 versus 46 in the exhibited ordering. A single discriminating mark copied there destroys all inter-world overlap. The two orderings are explicit audit fixtures. Even without lane names the first-hit count differs in each pair.

Hence an executable sequence, **given** actual fixed links, calibrated terminal-only access, ability to reverse without leaving paths and eventual issue, is to check the panel, fail on any discrepancy, then perform one distinguishing scalar on the promised pair, soft-write and undo. The vector check uses $2r$ echoes, the scalar version $2r(r-1)$ before the last scalar. This is a sufficient schedule for the unrestricted fixed-return audit. Its price is not claimed minimal for just the two promised frames. For a larger unrestricted frame family the [new split decoder](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6908bc54/new/joint-acquisition-frontier/Quadratic-acquisition.md) uses expected at most $r(r-1)$ genuine scalar calls after certification. Its *split answers* can distinguish the frames. Keeping its public history while claiming the undisturbed soft optimum would require a separate equality proof.

**Token identity.** In the fixed-lane model these observations certify the physical resident exactly when every allowed realization of the passing profile test is token-correct. With independent substitutions this requires a singleton token preimage on each line or an actual connection witness excluding every other occupant. A distinct equal-profile token is a minimal failure. Reversal, truthful replies, perfect algebraic reuse and improved odds cannot distinguish that alias. If the equipment includes an unforgeable link witness constant across honest frame alternatives it is likewise free in matched leakage. The theorem prices what such a witness must expose. It does not build one from numerical echoes.

## 2. The sharp joint cost with compulsory evidence

Consider a calibrated pair of worlds with a protected reference. The following model includes loss of contact and permanent disclosure in **one** test. Take a source-independent classical mode, retained and with identical probabilities in the two worlds.

* On mass $1-a$ the call has no source access and contributes no evidence about the sign.
* On mass $l\le a$ a genuine path leaves a compulsory perfect which-world record, available to the answerer.
* On the remaining mass $b=a-l$ a genuine path permits a clean soft answer. No further observations of the source are allowed.

Write $d=1-2e$. Worst-input error $e$ is feasible iff $a\ge d$, with the declared ability to guess fairly. Define $v=\max(0,d-l)$. The sharp multiplier of **half the old sign defect** in the leakage is
$$
       \Lambda_{\rm coherent}=a-\sqrt{b^2-v^2},
       \qquad \Lambda_{\rm tape}=\max(l,d).
$$
These are simultaneous minima on all old record cells for this binary experiment.

Indeed the sum of the two input errors pays at least $1-a$ on blind paths. Revealing paths have zero cross overlap and may answer perfectly. The clean paths must therefore deliver contrast at least $v/b$ if $b>0$. Section 2 of [Access](Access.md) gives maximum coherent overlap $\sqrt{1-(v/b)^2}$ and tape overlap $1-v/b$ there. This remains true if the clean mass is split further, by concavity. Add the blind overlap $1-a$, multiply clean overlap by $b$ and subtract from one. Use zero clean contribution at $b=0$. The symmetric constructions on each mode meet the bound. The multiplier prices leakage relative to the ideal protected row, not a charge for time, readiness or compulsory proof of origin.

For perfect contact at $e=1/5$, harmless calibration has coherent multiplier $1/5$ and tape multiplier $3/5$. Permanently exposing a distinguishing lane on half the trials changes them to $1-\sqrt6/5$ and $3/5$. Exposing it always forces the sharp-copy price for both, even if the final displayed bit is then corrupted. At $a=3/5,l=0$ the allowed error is exhausted by missing calls and both multipliers become $3/5$. Where actual contact is mandatory on every accepted run the missing calls are failures, not trades for noise.
