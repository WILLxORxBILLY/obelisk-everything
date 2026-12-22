# Four-level pullback certificate replay

At the critical diameter $2\sqrt{2}$, the [four-level theorem](../../theory/acquisition/critical-all-spacings-pullback.md) gives $F\leq 0$ for every ordered pair of interior levels $-1\leq s\leq r\leq 1$, every normalized negative port proportional to $(1,\sigma,\tau,\kappa)$ with $(\sigma,\tau,\kappa)\in[0,1]^3$, and every complex unit positive port orthogonal to it. The first coordinate fixes a maximal negative-port amplitude. Other diameters and amplitude ratios outside this cube remain separate questions.

The source revision was `0f5fbfd17c05271256c1cfd6ba0e595ebfddca5a`. Each Bernstein verifier started in its own empty directory. The base and reversed cases independently generated the same 13 coefficient files. The reversed case also generated a centered zero-exterior matrix. The left case generated 13 coefficient files for the opposite endpoint comparison. All 40 files matched the SHA-256 digests pinned in the [checker directory](../../engine/coherent_bridge/certificates/independent_amplitudes).

## Coverage and run records

All six processes exited successfully. The recorded output matched every expected chart, exterior placement, and matrix sample. Each manifest passed validation against the proof revision and the saved logs.

| Spacing and amplitude sector | Zero-exterior checks | Positive-exterior checks | Direct matrix checks |
| --- | --- | --- | --- |
| Base, $s+r \ge 0$, $\sigma \le \tau$ | [4 charts, each on 2 half-intervals](base-bernstein/stdout.txt) | 12 blocks | [20 comparisons](base-matrix/stdout.txt) |
| Reversed, $s+r \ge 0$, $\tau \le \sigma$ | [7 charts on both signs, covering 38 boxes](reversed-bernstein/stdout.txt) | 12 blocks | [20 comparisons](reversed-matrix/stdout.txt) |
| Left, $s+r \le 0$, either amplitude order | [58 individually identified boxes](left-bernstein/stdout.txt) | 24 blocks | [20 comparisons](left-matrix/stdout.txt) |

Each reversed-amplitude chart prints one line per sign after checking all its boxes. Each log has an adjacent manifest with the command, run time, source revision, and SHA-256 hashes. [Base Bernstein](base-bernstein/manifest.json) · [Reversed Bernstein](reversed-bernstein/manifest.json) · [Left Bernstein](left-bernstein/manifest.json) · [Base matrix](base-matrix/manifest.json) · [Reversed matrix](reversed-matrix/manifest.json) · [Left matrix](left-matrix/manifest.json)

## Replay commands

Run these from the repository root with assertions enabled. The recorded environment used Python 3.12.16, python-flint 0.9.0, NumPy 2.5.5, SciPy 1.18.1 and Apple clang 21 on arm64 macOS. Each manifest records the full software versions and input hashes.

```sh
scratch=$(mktemp -d)
cert=engine/coherent_bridge/certificates/independent_amplitudes
python "$cert/verify.py" --work-dir "$scratch/base"
python "$cert/verify_reversed.py" --work-dir "$scratch/reversed"
python "$cert/verify_left.py" --work-dir "$scratch/left"
python "$cert/check_matrix.py"
python "$cert/check_matrix.py" --sigma-larger
python "$cert/check_matrix.py" --left-face
```

The generator uses rational arithmetic. The Bernstein checker uses binary64 enclosures with explicit error bounds. The direct checks evaluate the physical matrix expression separately at five fixed parameter choices and four exterior placements per case. The theorem also uses the three-level face comparison, the spectral criterion for endpoint bands, and continuity on the boundaries. Those analytic steps are documented in the [base proof](../../theory/acquisition/critical-independent-pullback.md), [reversed-amplitude proof](../../theory/acquisition/critical-independent-amplitude-cube.md), and [left-face proof](../../theory/acquisition/critical-all-spacings-pullback.md).
