# A ten-bit controller with fewer products and faster execution

[185-product Boolean program](audit/net.json) · [Standalone C](deploy/logic.h) · [Timing trials](TIMING.md) · [Discovery costs](COST.md) · [Native proof fixtures](AUDIT.md) · [Replay](replay.py) · [Vector plot](result.svg)

The final program uses **185 binary products and 1,194 binary XORs**. The [earlier 185](../discovery-compact/README.md) used 2,235 XORs. Recompilation removes 1,041, a 46.6% reduction. Relative to the 238-product baseline it saves 53 products and still costs 134 more XORs. The binary XOR target of 1,060 remains open. On the measured vector implementation both programs use six binary vector XORs and 29 ternary vector XORs. The 185 version needs fewer matrix, permutation and AND operations.

![Program size, selection reversal and paired CPU savings](result.png)

**Timing claim.** In the [five-build comparison](TIMING.md), the new program ran in 26.86 and 26.93 ns per dependent request. The fastest development schedule for the packed 238 program ran in 28.09 and 28.01 ns. These are two streams on one AMD EPYC 9V45. The scalar 185 program was slower. The improvement depends on lowering the wiring and the machine. The result does not establish a universal speedup or beat an unrestricted lookup table.

## Contract and use

Start with the [logical contract](../discovery-marker/ROUTE.md). The C function obelisk_step takes an unsigned state in 0–1023, a request in 0–7 and a reserved pointer that may be null. The result contains all 47 static outputs, success, next ten bits, five letter pulses and pop. Rejections, unused keys, both idle codes, silent steps and undo are included. State feedback is (reply >> 48) & 1023. The JSON circuit uses the packed relation's order with the three request bits first.

The supplied C file defines one external function. Include it in a single translation unit. Build with the CPU features below. There is no data-dependent memory address into an answer table, external dispatcher, request batching or persistent 230-bit record. The coefficient vectors are constants and consume storage. The standalone verifier compiles a shared library and checks all 8,192 calls through its actual ABI.

## Derivation and evidence

1. [Remove the complete mask assumption](FIRST.md) and share directions even when only part of a mask bank is occupied.
2. [Change directions against every downstream demand](SPARSE.md). [Keep useful intermediate sums](BOUNDARY.md) and [test which wires can be deleted](PRUNE.md). A program with 184 products becomes available.
3. [Give one product back](SPEND.md). The [full audit](AUDIT.md) shows that charging the deletion pass changes the winning expenditure. [Simultaneous deletion tests](SCREEN.md) eliminate most sequential probes.
4. [Pack fixed linear maps](PACKED.md), [advance their independent contributions](EARLY.md) and [extract the idle identity](NARROW.md). Both the new controller and the comparator receive these optimizations.
5. [Lean](Check.lean) checks the stated generic lemmas without axioms. Native Rust checks all response bits, covers and derive. Swift computes a minimum repair on the discovery records. [Presentation transport](check/transports.json) checks 67,108,864 bits over 128 transformations of one certificate, keeping request coding fixed.

## What is still supplied

[Direct synthesis](direct.py) takes the [65,536-byte relation](../discovery-marker/machine/raw.bin) as its only data input. The [reverse fibre procedure](../discovery-compact/ANONYMOUS.md) recovers the split into state and request, the idle reply and varying outputs. The compiler uses the supplied 185 budget, the inherited [F9 and F11 convention](../discovery-marker/README.md), finite binary encoding, dimensions and shape assumptions, sparse pair and shear families, ordering and tie rules, parity vocabulary, integer prices and vector backend. It recomputes the split, missing readings, product choices and every candidate price. It never consults the old program in that synthesis pass. The old program enters the benchmark.

The native checks certify specified finite judgments. The foundations alone have not been shown to demand this controller, compiler, search order, machine model or cost convention. No global circuit optimum follows. These figures concern the logical machine only.

## Replay

Use a clone containing the earlier pinned objects, Linux x86-64, BMI2, AVX-512 BW and VBMI, GFNI, CPython 3.12.14, Lean 4.15.0, GCC 14.2.0, Cargo, Swift, taskset and Matplotlib 3.10.8. Run the following from the checkout.

```bash
cd new/discovery-speed
sha256sum --quiet -c SHA256SUMS
build=$(mktemp -d)/build
bash ../force-discovery/build.sh "$build"
python3 -B replay.py "$build"
python3 -B figure.py
sha256sum --quiet -c SHA256SUMS
```

Use `python3 -B replay.py "$build" --archive` for the longer historical path, including alternatives and the unaccelerated audit. The driver copies source files and the response relation into scratch for the isolated search. This provides input separation without OS sandboxing. It checks the net, prices, generated C, Lean log, native fixtures and stream checksums. Fresh timings stay in scratch. The plot uses the published run.
