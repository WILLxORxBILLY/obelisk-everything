# Exterior cap readout

December 4, 2026. A fixed eight-reading detector cannot guarantee cap-mass recovery on the broad odd-packet class. A restricted estimator succeeds on the ideal real six-profile model, and its practical numerical variant passes four blind solver preparations. The $0 acoustic attempts yielded no valid physical B/C or blank score.

## Common experiment

On the cone $0<r<D<1$, use unit-speed Dirichlet waves with zero initial displacement and the normalized interior preparation as initial velocity. The cap is $9/32<D<5/16$. The collar is $19/64<D<5/16,\quad 0<D-r<1/64$. Its unit even and odd modes are defined by reflection about the write meridian. The empty unit-frequency oscillators couple reciprocally at $g=1/4$, with $u_{tt}-\Delta u=g\sum_j q_jw_j$ and $q_j''+q_j=g\langle w_j,u\rangle$. A non-loading 50:50 mixer reports two mean powers in each of four bins with edges $0,1/512,1/4,3/8,1/2$. Each raw reading has independent bounded absolute error $10^{-6}$. Error boxes separate when some raw component differs by more than $2\times10^{-6}$.

## Broad odd-packet obstruction

Give either of two smooth unit odd packets $1/1000$ of the preparation’s squared norm, with the remainder in a common unit even write. Both packets have $1/256<D-r<2/256$. Their depth ranges are $77/256<D<79/256$ (cap) and $81/256<D<83/256$ (outside). Orthogonality under meridian reflection preserves normalization and removes cap cross terms. Interior support preserves the common command and endpoint totals. The initial cap-mass gap is $1/1000$.

Fix any finite-energy, state-independent reference entering the mixer after the oscillators. For an odd-input reference $R$, port powers are

$$
 P_{\pm,I}=\tfrac12\overline{|v_e\pm R|^2}_I
 \pm\operatorname{Re}\overline{(v_e\pm R)^*v_o}_I
 +\tfrac12\overline{|v_o|^2}_I.
$$

The middle terms are eight real linear functionals of the smooth odd packet, because the prepared wave and collar are linear. Choose nine smooth odd bumps with disjoint depth supports inside each box and take a unit vector in the kernel of the eight functionals in each nine-dimensional span. This also works with a separate fixed reference at each input by changing the common offsets. The witness pair depends on the fixed schedule.

The Dirichlet radial trace bound for a unit packet supported in $a<D-r<b$ uses the constant $\sqrt{(b^2-a^2)/2}$. Together with the coupled energy bound $\kappa=1-g^2/9$ and the oscillator integral, this gives $|v_o(t)|\le g\sqrt{(b^2-a^2)/(2000\kappa)}t$. The largest bin mean of $t^2$ is $37/192$. Thus the remaining half-power on either port is at most $1.388\times10^{-10}$. Both preparations admit the same record given by the eight common offsets. Every decoder therefore has worst-case absolute cap error at least $1/2000$ on the class at this budget. This result covers fixed readout references and the stated eight measurements. The [zero-reference matched control](coherent-control/audit/stdout.txt) separately bounds the raw gap by $4.067\times10^{-8}$ for the original support-constrained pair, with the all-zero record admissible.

## Restricted six-profile estimator

Use real coherent coefficients $c$ in order 12, 13, 14, 23, 24, 34 and require $c^T Gc=1$ for the volume Gram matrix of the six normalized November tapers with common even angular hat of half-width $\pi/2$. The endpoint map sums signed coefficients for each endpoint role. Only profile 14 reaches the cap, and cap mass is $c_{14}^2/972$. A physical-norm reflection of pure mode 13 along $d=\phi_{14}+\phi_{23}-\phi_{13}-\phi_{24}$ preserves both endpoint totals and has cap gap above $0.00071621946$.

For the continuum certificate, inject a rectangular odd-port pulse of amplitude $3\cdot2^{179}$ for the first $2^{-63}$ time units. The even span has zero odd response, so the first-bin half-difference of powers is linear in the preparation. Multiplying it by 16 estimates the initial collar overlap $k c_{14}$, where $k^2=2\cdot182405/592551936$. The continuum cutoff estimate bounds the error of this normalized proxy by $1.7272\times10^{-5}$ before read noise. Divide by $k$, clip to the allowable coefficient range, then square and divide by 972. The [rational arithmetic certificate](exact/verified/stdout.txt) checks a raw component gap above $3.6539\times10^{-6}$ for any qualifying pair with cap gap at least $1/3888$, and an error bound $9.202\times10^{-5}<1/7776$ uniformly over the real six-profile class. The pulse has energy $\sim5.73\times10^{89}$ and first-bin common offset $\sim1.47\times10^{92}$ in normalized units. The conditional continuum result uses a fixed absolute error law and needs no mesh error bound. The replay checks the numerical inequalities in the continuum argument. Feasible bandwidth, dynamic range, and reference-dependent noise remain open.

The [separate 16-chip design](reader/README.md) fits a second-bin reference to six simulated calibration traces, aiming for $y=(P_+-P_-)/2=10^{-4}c_{14}$. Decode by clipping $y/10^{-4}$ to about $\pm1.85149884$, then square and divide by 972. At the finest tested finite-difference grid (1024 spatial intervals per unit, maximum angular index 28), the uniform in-model error bound including read noise was $6.8818\times10^{-5}$. Mesh comparisons and forward-launch checks are numerical. They supply no certified continuum truncation error for this lower-energy waveform.

## Four blind solver preparations

The [blind kit](blind/README.md) transferred the binary-identical 16-chip reference and frozen decoder to a separately implemented cylindrical P1 finite-element receiver for the same wave law. The seed, shuffled preparations, and independent bounded port noise were committed. The software decoder only read two raw powers. Predictions were committed before grading, and the verdict preceded the preparation reveal. There were four preparations in two equal-endpoint pairs and two numerical resolutions. The operator, receiver, and decoder were software roles. The separate receiver implementation provides a cross-solver test.

| Primary trial | Predicted cap mass | True cap mass | Absolute error |
| --- | ---: | ---: | ---: |
| A | 0.001759643 | 0.001746210 | 0.000013433 |
| B | 0.000320122 | 0.000316028 | 0.000004094 |
| C | 0.000024536 | 0.000023542 | 0.000000995 |
| D | 0.000020941 | 0.000022034 | 0.000001093 |

B/C were the small-gap pair with true gap $0.00029249$. A/D formed the other pair. Primary and finer-grid runs each passed 4/4 below $1/7776$. Over the full interval of allowed two-port errors, the largest cap-mass errors were $4.2534\times10^{-5}$ and $4.3522\times10^{-5}$, respectively. These results are finite numerical tests. The typical common raw power is about 62,694.

## Acoustic preflights

Incremental spend was $0. The first Mac run had no physical input. The two Beats Studio Buds captures attempted the encoded acoustic replay but the frozen detector recognized only 9/24 and 2/24 timing marks, respectively. Neither produced a valid blind B/C prediction, error, or blank response. The phone recorded known pilot tones only. Its frozen timing detector recognized 2/10 markers and exited before gain scoring. [Capture summaries](physical/beats.json) · [Phone verdict](physical/verdict.txt)

In the separate phone pilot diagnostic, 580 overlapping comparisons six milliseconds apart had median phase error $2.68^\circ$, maximum $12.91^\circ$, and zero slips at or above $150^\circ$. Of those comparisons 153 exceeded the $4.69^\circ$ sufficient phase budget. Propagating the observed maximum as a per-sample angular envelope through **archived solver** B/C traces gives maximum displacements $4.66\times10^{-5}$ and $5.51\times10^{-5}$, above the $2.02\times10^{-5}$ half-gap. The resulting correlation intervals overlap. The pilot diagnostic observes phase on the phone, while the B/C envelopes are worst-case model calculations. A passing acoustic replay would test rescaled coherent correlation on solver-generated signals. Direct collar and raw-power validation remain open. [Pilot diagnostic](physical/phase_pilot.json) · [Propagated bounds](physical/phase_margin.txt)

## Replay and custody

Run `python3 check.py` with Python 3.9+ and NumPy to verify hashes, replay exact arithmetic and the bound on archived calibration traces, regenerate predictions from the recorded raw powers, and regrade the blind results. Use `--archive PATH` to also verify privately archived captures and rerun the physical timing and phase checks. Private raw audio and the complete operator and solver kits are in `~/Downloads/obelisk-exterior-evidence/`. The original phone M4A and its derived phase-input WAV have distinct entries in [the recording manifest](physical/recordings.json). Share the repository evidence independently of the private archive.

The original exact and control contracts and manifests are included byte-for-byte. The six-profile reader and blind solver packages have their original source, numerical inputs and outputs, including the now-open blind key and its original commitment. The source research chat was `01a242c2-4253-7583-b729-d41820b9a760`. For full forward recomputation, copy `reader/` and `blind/` to a scratch directory and run `sh replay.sh` inside each with C++17 and NumPy. The reader script refits and writes its outputs in place. Compare numerical values within compiler and library precision, while the archived sources and inputs retain their exact hashes.
