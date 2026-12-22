# Obelisk Core

This standalone native package compiles binary × sign to signed words, exact operators, finite decisions and composable state models. The executable runs on Apple silicon with macOS 15 or later. Runtime use requires the executable and the supplied sandbox launcher. Building from source requires the Swift 6.3 toolchain used for this release. The Lean verifier and Node-based test client are development tools.

[Open Obelisk](Open%20Obelisk.command) starts Claude Code with the local native server. The launcher generates its MCP configuration at the installed path. For direct local use run the following from this directory.

```sh
./obelisk schema
./obelisk run < examples/compose.json
./obelisk run < examples/quantum-memory.json
./obelisk run < examples/dynamics.json
./obelisk run < examples/projective.json
./obelisk run < examples/force.json
./obelisk run < examples/group-curvature.json
```

A request is one JSON object with steps and optional outputs. The output includes the selected results and a receipt. Pass a prior receipt in expected to check a later run. The executable compares two evaluations of the request. It uses canonical object-key ordering, preserves the order of arrays and includes the version, program and selected results in the receipt.

## The compiler

The two elementary moves act on a binary position and a binary mark. X exchanges positions. Z exchanges marks at position one. The marks differ after crossing X and Z once. This gives a central minus sign and the ordered normal form

    (x,z,p) = i^p X^x Z^z
    (x,z,p)(a,b,q) = (x XOR a, z XOR b, (p+q+2 parity(z AND a)) mod 4)

X and Z are their own inverses. J=XZ has square −I. An independent complex scalar gives Y=iJ and Y²=I. Word multiplication and tensor composition share this representation. Gaussian-rational sums absorb the central phase into coefficients and combine equal words. Dense matrices within the stated dimension compile back to that basis by the Walsh transform of each displacement column, followed by exact reconstruction. [Kernel proof](proofs/BinarySign.lean)

| Operation | Data supplied to the local compiler |
|---|---|
| frame and word | Derived frame, signed products, tensor, inverse and basis action |
| operator | Finite sums, products, tensor and adjoints in the signed basis. Dense conversion supports up to five binary cells. |
| comparison | Symmetric zero-diagonal comparisons, recursive common-probe otherness, symplectic cells and signed lifts |
| boolean | Finite case rows and acyclic Boolean gates. The crossing sign yields AND. Together with XOR and constants this expresses every finite Boolean function. |
| finite and apply | Exact observation and target labels, optional probes, actions and a binary composition table. Produces collisions, minimum probe repair, the smallest observation-preserving finite quotient under the supplied contexts, and executable decision graphs. |
| quantum | Exact Gaussian-rational amplitudes, a positive Gram state or state tensor, trace-preserving channels, measurement effects and invariant removal |
| dynamics | Exact stochastic transition, optional read and lift, visible evolution, lumpability and sandwich defects |
| links | Gaussian-rational links and Hermitian transport with the determinant dual computed through J |
| projective and interpolate | Rational anchor exchanges and a straight-line compiler for injective finite slope tables |
| orthogonality | Eventual agreement with every test index in a stated infinite unary finite-state presentation |
| force_compile | Compile signed 3-CNF to the original force switch, with graph and incidence inputs for the two solvers. |
| force_graph | Run the original singleton propagation and branching on a three-phase graph. An optional pair asks whether adding its edge is feasible. |
| phase_fold | Fold any covered three-phase incidence system using a supplied or default tree. Returns exact counts, forced equalities and verified witnesses. |
| group_curvature | Recognize group tables up to row, column and symbol relabeling. Use Hall–Paige to compute the exact attainable curvature readings in the three-register construction. |
| sat | Exact CNF model count within the work bound, with a checked witness if satisfiable |

All operation inputs can come from earlier steps. The example quantum-memory program compiles X, evolves a state, reads the result, builds a two-state memory, and applies its decoder. The example composition program evaluates a recovered target after applying a compiled binary operation.

## The force switch

Compose force_compile with force_graph using the compiler's graph record, or with phase_fold using its fold record. If the resulting forced field is true, the false reference and switch have equal color in every completion, so the original formula is unsatisfiable. If forced is false, the separating witness gives a satisfying assignment. Compare each positive variable port with the true reference in that witness. The compiler reports the port indices. The underlying switch equivalence is in the [original Lean proof](proofs/ForceSwitch.lean).

The graph solver propagates single remaining colors and branches when a choice remains. The fold merges equal pairs of binary parity sums at each cut. The root counts completions and retains actual witness assignments sufficient to test forced equality. A cut of binary rank $w$ can carry up to $3^w$ boundary entries. Logarithmic cut rank in a supplied tree suffices for polynomial-time folding. The work limit can be reached on small high-width inputs. The limits are 2,048 labels and 4,096 incidence rows, further subject to the shared request and work limits.

For the three-register curvature construction, group_curvature checks whether a supplied Latin table can be relabeled as a group table. For applicable inputs it decides flat attainability, the exact curvature spectrum and its maximum-entropy law in polynomial time. The decision uses the [Hall–Paige theorem](https://arxiv.org/abs/2003.01798). For a known parent table of order $q$, specify deleted cells using removed. A possible flat reading survives every deletion set of size less than $q$. For an unknown parent, use null for blanks. With fewer than $q/2$ blanks the operation can recover and verify a group parent if one exists. When the operation reports applicable as false, it has made no cover decision. The input table has order at most 128.

## Mathematical inputs

The primitive supplies the sign law and Boolean selection. A Gram interpretation supplies a coefficient field, outer products and trace normalization. Quantum measurement supplies an effect and the trace rule. A dynamical model supplies the transition and readout. A finite quotient supplies observations and the allowed contexts. These constructions appear as explicit data and mathematical conventions. For example the original reverse derivation gives the two responses (1+t)/2 and (1+t³)/2 under the stated covariance and reversal properties. The value at t=1/2 differs, so specifying those properties still leaves the response open until a calibration is given. The trace rule is the one used here. The asymptotic tool checks the supplied automaton. Questions about arbitrary infinite test families and P versus NP extend beyond this model. [Mathematical provenance](PROVENANCE.md)

The computational form accepts new inputs in each declared domain. Finite programs allow limits of 64 steps, 512 named cases, 12 candidate probes, 4,096 signed cells in a word and dense quantum matrices up to 32 by 32. Exact rational coefficients have up to 127 magnitude bits. A calculation also has a deterministic work and memory-related size budget. An exceeded bound returns an error. The executable does not interpret open-ended prose. Claude can use the schema to pose a problem in one of the mathematical domains, then invoke and explain the calculation.

## Trust boundaries

The MCP process reads a bounded input stream and writes responses to standard output. The launcher clears inherited environment data, verifies the packaged executable checksum, and applies the macOS sandbox. There are no user-selectable paths, execution commands, imports or plugin hooks. Client-supplied data is decoded by a bounded parser, checked for duplicate keys, and validated by each operation. References can only read previous step values. Test probes verify denial of unrelated file reads, file creation, loopback network connections and child process launches.

The launcher isolates the computation on this Mac. Claude Code may send problem text, arguments and tool responses to its model provider. For material that must stay on the machine, use the offline CLI. Two matching executions and a retained receipt give replay evidence within this release and arithmetic contract. The receipt covers the computation and has no bearing on future model wording.

## Verify and rebuild

```sh
./build.sh
./configure.sh
./tests/check.sh
lean -DwarningAsError=true proofs/BinarySign.lean
```

The packaged executable was checked through the actual MCP stdio launcher. Tests cover all 256 one-cell signed products and all 4,096 one-cell groupings, exact count comparisons on 512 CNFs, rational transformation and quantum fixtures, safe reference handling, malformed input, replay and sandbox denials.
