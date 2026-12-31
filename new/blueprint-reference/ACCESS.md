# Physical access and cost ledger

[Proof report](REPORT-13.md) · [Machine cuts](evidence/ledger.json) · [Linked programs](native) · [Independent executor](check.rs)

## 1 · Installed resources

The price below is an attainable fixed-address register implementation. Its instruction set on data is exactly a profile turn or sum. Named lines, compositions and terminal observations remain native operations on a separate static bus. The archived interpreter is single-assignment. A change of a writable site in this implementation means that the site's next profile occupies that specified register. No name in the original model table is reassigned. If physical access means a pulse on a device outside this model, a wired device, driver and monitor implementing that contract have to be supplied.

|Slots, inclusive|Count|Resource|
|---|---:|---|
|0–63|64|Reader and 63 actual tags. The reader is fixed. Tag profiles can be targeted and restored|
|64–73|10|Prepared $e,e+f,f+1$, axis 2, six cleaned axes|
|74–86|13|Two six-bit routing actors and one ingress, each bit on a separate rail|
|87–92|6|Handle, receipt, first reply, successor, follow address, second reply|
|93–7872|7,780|Dense Open with 68 inputs, 23 result rails and 7,689 work rails|
|7873–10382|2,510|Clean profile reserve reused across calls and inverse|
|Total|10,383|83,064 coordinate bits if all profiles are stored at full width|

This eight-coordinate implementation allows up to 256 profile values. No global peak-three claim applies to it. The previous rank-four turn library operates inside Open. Only the table of installed names has nominal sort. A literal machine spanning all possible named targets needs all 63 bindings. If all tag comparisons must remain fixed and one extra **direct** incidence supplies variable information, at least one additional participant is needed. The reader realizes that bound. The full matrix declares 4,096 binary entries, including redundant symmetric and diagonal entries. The private bank has 63 reader incidences with one parity equation. A deployment storing a physical bit per answer keeps 63 cells. These are alternative ways of describing the same installed data.

There is also a dimension bound for this calibration. Public rank six forces at least six dimensions. The sum of tags 1 through 7 is in the radical of the public span but hits the reader. It adds one independent direction and the reader lies outside that span. Hence at least eight dimensions are needed for this odd calibration in an alternating realization. The displayed construction realizes all eight.

## 2 · Execution price

|Segment|Turns|Sums|Cumulative commands|
|---|---:|---:|---:|
|Calibration|24|72|96|
|Literal Open|206,514|0|206,610|
|Inject, two turns and decode|164|637|207,411|
|Two ingress paths, 63 sites|1,260|3,402|212,073|
|Sample and encode|3|198|212,274|
|Retain two outputs|0|2|212,276|
|Reverse producer workspace|1,427|4,237|217,940|
|Reverse Open|206,514|0|424,454|
|B with copy and cleanup|818|2,664|427,936|
|Reply-controlled connection|4|20|427,960|
|B again with cleanup|818|2,663|431,441|
|Complete post-calibration inverse|417,522|13,823|862,786|
|Total|835,068|27,718|862,786|

Initial blanks are zero for the general register bank, $f$ for the 7,712 initially blank Open rails. Incoming 81 live bits use $f$ or $f+e$. The native sources additionally issue 83 sums outside the register list for zero preparation, 81 bindings and a delimiter. Thus each has **27,801** profile sums. The 7,712 fixed rail initializations are physical preparations, represented by aliases to `p1`. If starting with independent zero registers and copying $f$ instead, budget 7,712 further loads. A repeat on retained inputs after undo can reuse all preparation. A changed input needs actual reloading or an exchange retaining the old data. Reverse calibration costs another 96 commands if the prepared frame is to be dismantled after releasing the inputs. The Rust test checks this inverse as well.

The native input files encode test values by literal bindings. In the register implementation inputs enter at step 96. This difference matters for issuer information. The 68 packet pins, 12 actor pins and ingress pin are paid data, hidden from B by the source restriction. They are visible to someone allowed to read the input file. A uniform hardware realization takes live rails at these same positions. The static program chooses neither its installation nor when it will be invoked.

**Control and paths.** The flat register tape costs 4,313,930 bytes at two 16-bit addresses and one byte of opcode. A packed 14+14+1 encoding suffices in 25,020,794 bits. A 20-bit sequential counter covers the command positions and halt. Direction and phase are encoded by position in this unrolled tape. One external start, the after-calibration input boundary, the two fixed call entries and an output sampling boundary before undo must be supplied. A separately selectable forward versus inverse entry would carry one command bit. A pausable issuer needs its own hold control. A request to identify a binary source needs a source signal in addition to an invocation. The files demonstrate complete invocations with embedded phase boundaries. No host observation chooses an address or a branch. The fixed tape includes repeated calls and reversal. It does not include an autonomous clock, a choice of next request or a trusted issuer.

The schedule uses **44,812 distinct directed source-to-target couplings**. One implementation provides each such path and a fixed enable for each issued operation. It also needs the initial load paths, readback, nominal comparison fabric and monitor attachment. A naive dedicated eight-wire bus per directed coupling alone uses 358,496 data conductors before enables. Alternatively the tape addresses can drive a shared register file with two reads and one write. Decoding addresses, transport distance and clock rate are hardware-dependent. No nearest-neighbour or zero-cost physical dispatch claim is made. The two acknowledgements per site use distinct scheduled opportunities, **not** a proof of two physically separate issuers. To attribute them to external senders requires two trusted ingress paths or a trusted source identification signal.

**Sharp site coverage.** Assume fixed site targets, a service obligation that any of 63 sites may have to change, and that only a write targeting that site can change it. Omitting one site leaves its state invariant, so at least 63 addressed opportunities are needed. For change followed by restoration at each possible target at least 126 are needed, even if only one changes. A separate fixed read opportunity per possible private actor is necessary when that actor is its sole source. B attains those site counts in its forward core. The producer uses 252 target turns for two separately observed opportunities. Across cleaning, repetition and inverse there are 2,016 site-target turns including misses. This prices actual contact under the specific writable-site interface. It says nothing about a table of precomputed accessible replies.

## 3 · Exact indicator cost

In the scalar model constants and XOR are free, and each product makes a single Boolean function available. Construct singleton indicators by successive binary splits. For each prefix $p$ compute the product with the next bit for all but one prefix. Recover the omitted product by XOR from the bit and the other products. Subtract products from their parent indicators to obtain the complementary branch. This costs $\sum_{k=0}^5(2^k-1)=57$ products. B instead uses two three-bit halves and their cross terms for $4+4+49=57$. With two ingress opportunities take 63 further products with $c$ and subtract, giving 120.

All 63 nonzero indicators together with one span dimension 64 on the low cube. The inputs and one span at most seven dimensions. Each product increases dimension by at most one. For the full two-lane interface on 128 inputs, use $c$ and the 63 lane-one indicators to recover the off/lane-one indicator. The constant supplies the final missing off indicator. Starting with dimension at most eight, at least 120 products are necessary. [Sharp.lean](lean/Sharp.lean) checks the bounds and indicator construction. The second result uses both values of $c$ at refusal. These are exact scalar product bounds for exposed indicators. They exclude masking, acknowledgement, nominal work and any possible savings from changing the interface or using general vector operations.

## 4 · Observations, storage and cleanup

The standalone B text costs 32,553 bytes, 409 turns and 524 sums before the in-place linker supplies copies and inverse. For each B invocation there are additionally 126 named line declarations, 63 compositions, 64 comparisons on 63 columns and 63 changes on 63 columns. Two invocations expose 8,064 terminal bits. They are not injected back as controls. The source includes 188,656 more diagnostic bits per run for a total of 196,720. The complete single-assignment source including input matrix, controls, both nominal families, audit cases and undo costs 10,896,383 bytes and 80,387 lines per example. This is an alternative to the packed register description, not the cost of the interpreter heap.

A retained history position costs eight logical bits in the stated single-event model. Without trusted discipline a freshness flag or a bound on the number of uses is needed as well. The hot service has one explicit producer receipt. It exposes the B replies and routing data. It does **not** issue independent authenticated receipts for the two B invocations, nor retain a transcript of every cleanup pulse. To independently audit more occurrences one must supply corresponding trusted taps and storage. Register cleanup restores all work, tag slots, inputs and six output slots to their prior prepared values. If any outgoing values, read bits, diagnostic traces or command histories are copied outside this machine, those copies remain chargeable. No erasure of them follows from the inverse.

For a different query contract, the one-additional-probe learning program costs 58,057 source bytes, 1,093 turns and 1,129 sums, including the initial observation, predictions, inverse tests and B. The five-additional-probe version costs 207,196 bytes, 6,515 turns and 8,874 sums including B and forward predictions. Their private actor bindings are accessed only inside the fixed probe calls. The general machine cannot take credit for the cheaper program on a favorable input without paying for program selection.

