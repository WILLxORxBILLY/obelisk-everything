# J. Memory across moments in institutions and social systems

Agent-written, 2026-11-08. Research only; nothing in the model was edited.

Billy's ruling, 2026-11-08, verbatim: "it fucking obviously needs to carry memory across moments. that's how agientic cellspace works in all systems, from cellulalar biology to institutions to the ocean to atmospheric systems."

"Verified live" means found this session (OpenAlex record, arXiv abstract page, or the paper's text). "From memory" means not checked this session.

## Findings first

1. Every literature below formalizes memory the same way: add one slow state variable that integrates the past, and the process is Markov again in the enlarged state. The variable is a count, an age, a band edge, a stock, or a threshold.
2. Several forms contain stay-put as a special case: a linear Polya urn (expected share unchanged), full hysteresis (resting point equals last value), aging with flip rate tending to zero. The BLM result (no operator beat stay-put) is what these forms predict for an entrenched system.
3. The simplest forms need 1 or 2 parameters. The 56-parameter pooled operator overfit, so about 3 parameters is the honest ceiling. The ml harness used 40 of the 56 transitions (24 train).
4. In sociophysics, memory changes phase behaviour: it can speed ordering, turn a sudden transition smooth, raise tipping thresholds, and freeze individual traits.

## 1. Path dependence and increasing returns

Arthur, Economic Journal 1989, doi:10.2307/2234208; David, "Clio and the Economics of QWERTY", AER 1985; Pierson, APSR 2000, doi:10.2307/2586011 (all three verified live; content from memory).

An urn holds counts n_i; each step adds one unit to type i with probability f_i(q), q = n/N. Linear f is the Polya urn: shares are a martingale and settle to a limit fixed by early draws. Increasing returns lock in to a corner. Pierson's political features: unpredictability, inflexibility, nonergodicity, possible inefficiency.

The share alone is not Markov because the step size is 1/N: two histories with equal shares but different totals have different futures, and the older moves less. Counts (shares plus N) are Markov. If N grows by exactly one per step, the share process is Markov but time-inhomogeneous; the memory is the shrinking step.

Extension: one scalar N_t. Parameters: 2. Fittable: yes.

## 2. Hysteresis in economics

Blanchard and Summers, NBER Macroeconomics Annual 1986, doi:10.1086/654013; Göcke, Journal of Economic Surveys 2002, doi:10.1111/1467-6419.00163; Hutton, Virginia Tech thesis 2009, US unemployment with the Preisach model (all verified live; content from memory).

Blanchard and Summers: insiders set wages, so the equilibrium rate follows the actual rate. Full hysteresis is a unit root (stay-put plus noise); partial hysteresis mixes a fixed rate with the last value. Göcke separates this linear knife-edge from nonlinear hysteresis with remanence: many play or relay operators with different switching bands (Preisach), whose output depends only on past non-dominated extremes of the input.

Extension: a resting point (partial form) or the stored extremes (Preisach). Parameters: 2; one shared band 1; full Preisach a band density. Fittable: first two yes, full Preisach no.

## 3. Opinion dynamics with memory

Verified live on arXiv abstract pages:
- Stark, Tessone, Schweitzer, arXiv:0711.1133, PRL 101, 018701 (2008): flip rate falls with time in the current state; slower agents give faster global ordering.
- Peralta, Khalil, Toral, arXiv:1910.13976, J. Stat. Mech. (2020) 024004: binary states alone are non-Markovian; adding each agent's age makes them Markov. The age distribution settles fast, leaving an effective Markov process like the nonlinear noisy voter model. Also arXiv:1904.07128.
- Artime, Peralta, Toral, Ramasco, arXiv:1807.04775, PRE 98, 032104 (2018): aging turns a discontinuous finite-size transition into a continuous Ising-class one.
- Doyle et al., arXiv:1411.1723, Physica A 443 (2016): switch only after k consecutive contrary encounters; raises the minority needed to tip.
- Jedrzejewski and Sznajd-Weron, arXiv:1805.02169, Physica A 505 (2018): memory of past payoffs; below a critical noise, traits freeze.
- Galam, arXiv:0803.1800 (review), arXiv:1208.3290 (inflexibility accumulates with repeated same choices). Tie-breaking toward the status quo, which moves the tipping point off 50%, is from memory.
- Hegselmann-Krause with memory: Jiang, Su, Ren, Yu, arXiv:2506.04701, European Journal of Control 2026 (verified live): fractional-order difference, power-law weight on past opinions. Friedkin-Johnsen anchoring to an initial opinion recurs in papers found this session; the 1990 original is from memory.
- q-voter with memory: none found this session.

Extension: an age (aggregate: age distribution) or a run counter. Parameters: 1 to 2. Fittable: yes.

## 4. Turchin's structural-demographic theory

Turchin, Nature 463, 608 (2010), doi:10.1038/463608a (record verified live; claim from memory: US instability rising toward about 2020). Turchin, Cliodynamics 4(2) 2013, doi:10.21237/c7clio4221333 (text read live). Ages of Discord, Beresta Books 2016 (from memory).

From the 2013 text: Psi = MMP x EMP x SFD, with MMP = w^-1 (N_urb/N) A_20-29, EMP = e^-1 E/(sN), SFD = (Y/G) D.

Variables that integrate the past: elite numbers E (a stock; dE/dt = r_e E plus upward mobility that grows when relative wages fall), state debt Y (accumulated deficits), population N and its age structure (a cohort reaches 20 to 29 two decades after birth). Wages w and distrust D move faster. Psi has no memory of its own; its inputs do.

Extension: an exogenous slow series (Psi_t or E_t). Parameters: 1 coupling. The full model has about ten rate constants: not fittable.

## 5. Legal and institutional memory

- Gennaioli and Shleifer, "The Evolution of Common Law", JPE 2007, doi:10.1086/511996 (verified live; content from memory): law is a set of cutoffs; judges distinguish or overrule at a cost. Markov in the current rule; stare decisis is a switching cost, i.e. a hysteresis band. Goodman, J. Legal Studies 1978, doi:10.1086/467600 (verified live).
- Walsh and Ungson, AMR 1991, doi:10.5465/amr.1991.4278992 (verified live): from memory, five retention bins plus archives. Taxonomy, no dynamics.
- Mahoney and Thelen (eds.), Explaining Institutional Change, Cambridge 2010 (verified live via reviews): from memory, layering adds rules without removing old ones (the urn move); drift keeps the rule while its effect changes. No formal model found.

## 6. Egress with memory

- Hirschman, Exit, Voice, and Loyalty, Harvard 1970 (verified live; content from memory): loyalty delays exit. Formal version: Clark, Golder, Golder, BJPS 2017, doi:10.1017/s0007123416000442 (verified live).
- Granovetter, AJS 1978, doi:10.1086/226707 (verified live; content from memory): r_{t+1} = F(r_t), F the threshold distribution. Each threshold is a stored state; joining is often irreversible, so r_t records history. Watts, PNAS 2002, network cascades (from memory).

Extension: cumulative egress or loyalty plus a threshold distribution. Parameters: 2. Fittable: weakly unless egress events are frequent.

## Forms the model could adopt

q_t: a fact's 8 octant masses. C: the 6-parameter per-axis chain, or a fixed neighbour step on the cube. Updates are projected to the simplex.

1. Urn reinforcement (Arthur). State: weight N_t. Equation: q_{t+1} = q_t + (f(q_t) - q_t)/(N_t + 1), f_i proportional to q_i^b; N_{t+1} = N_t + 1. Parameters: N_0, b (2). Fittable: yes. b = 1 is stay-put in expectation.
2. Partial hysteresis or memory trace (Blanchard-Summers, Turchin-style stock, Friedkin-Johnsen). State: resting point m_t. Equation: m_{t+1} = (1 - r) m_t + r q_t; q_{t+1} = q_t + k (m_t - q_t). Parameters: r, k (2). Fittable: yes. k = 0 is stay-put; r = 0 anchors to the first slice.
3. Play band (minimal Preisach; stare decisis). State: last switch output. Equation: q_{t+1} = C q_t if |C q_t - q_t| > h, else q_t. Parameters: h (1 with fixed C; 7 with fitted C). Fittable: yes with fixed C; marginal otherwise.
4. Aging (Stark; Peralta). State: age a_t, slices since the dominant octant changed. Equation: q_{t+1} = (1 - p(a_t)) q_t + p(a_t) C q_t, p(a) = p_0/(1 + a/a_0). Parameters: p_0, a_0 (2). Fittable: yes.
5. Momentum. State: q_{t-1}. Equation: q_{t+1} = q_t + g (q_t - q_{t-1}). Parameters: g (1). Fittable: yes, losing each fact's first transition. Full second-order chain (448): no.
6. Stickiness counter (Doyle). State: run length k_t of pushes in one direction. Equation: apply C only when k_t >= K. Parameters: K (1). Fittable: yes.
7. Threshold egress (Granovetter). State: cumulative egress E_t. Equation: E_{t+1} = max(E_t, F(E_t; mu, s)). Parameters: 2. Fittable: weakly.
8. Loyalty-delayed exit (Hirschman). State: loyalty L_t. Equation: L_{t+1} = L_t + l (1 - L_t); exit rate e_t = e_0 (1 - L_t). Parameters: 2. Fittable: yes.
9. Exogenous slow driver (Turchin). State: external series X_t. Equation: q_{t+1} = q_t + c X_t (C q_t - q_t). Parameters: c (1) with X_t supplied. Fittable: yes; full structural-demographic model no.
