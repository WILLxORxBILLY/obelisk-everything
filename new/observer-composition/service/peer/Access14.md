# Access, wiring and execution costs

[Proof report](REPORT-14.md) · [Exact tape](evidence/tape.bin) · [Phase cuts and site taps](evidence/ledger.json) · [Placement](evidence/placement.log) · [Replay](REPLAY.md)

![What the receipt costs to acquire](visual/costs.svg)

## 1 · What is stored

The circuit uses eight-bit profile registers. A bit rail is a register constrained to zero or the first basis axis. This layout optimizes neither scratch nor elapsed time. Width bounds proved for the record apply only to its declared interface.

|Slots|Quantity|Role in the primary receiver|
|---|---:|---|
|0|1|Blank constant|
|1–8|8|Stable calibration axes, copied separately from any writable alias|
|9–71|63|Recipient slots, one per installed label|
|72–73|2|Full eight-bit actor and six-bit request|
|74–83|10|First receipt, one bit per rail|
|84–86|3|Decoded address, response, next address|
|87–96|10|Second receipt, one bit per rail|
|97–106|10|Calibration constants synthesized at boot|
|107–1835|1,729|Initially clean temporary registers|

There are 1,836 profile slots or 14,688 raw coordinate bits in the uniform layout. The first capture by itself reaches only through slot 321. The returned logical fields at the end of the forward path occupy $10+6+1+6+10=33$ bits in 23 allocated registers. Some are functions of others. The authenticated-history claim is limited to each separately protected window. If the two windows must be retained independently, our installation uses two blocks of ten. It supplies no free sequence number, clock or history beyond them.

The model header declares 64 Port names and a $64\times64$ binary comparison matrix. The matrix has 4,096 explicit entries, many redundant. In the ordinary bank the independent site data consist of 55 freely chosen bytes plus eight fixed basis slots. Wide adds 64 variable input bits on eight profile slots, for 504 site bits overall. The actor and request add eight and six data bits. The six-bit request pin is not a storage device for any recipient. The actual sample files use literal input bindings, so reading their full contents discloses the installation. The private bit is independent of the request and inaccessible through the receipt alone. This is no secrecy claim.

## 2 · What runs

Each addressed instruction changes one target by XOR with its source or turns it by its source. Source and target differ. Each is its own inverse. Reversing the entire address list exactly recovers all inputs and clean state. The archived source names each successive value. It retains transcript data beyond the compact register interpretation.

|Phase|Turns|XORs|Total in phase|End position|
|---|---:|---:|---:|---:|
|Calibrate|0|29|29|29|
|First scan and capture|3,594|6,006|9,600|9,629|
|Decode, private response and next address|1,930|7,162|9,092|18,721|
|Second scan and capture|3,594|6,006|9,600|28,321|
|Literal inverse including calibration|9,118|19,203|28,321|56,642|
|Total|18,236|38,406|56,642|56,642|

The forward output is sampled at position 28,321. Without an observer, the inverse removes the outgoing values along with the temporary data. Saving any external copy adds storage. The inverse revisits the actual site opportunities. A monitor spanning both forward and inverse would see cancellations. Its capture gates need separate windows. Unknown inputs are never disposed of. The implementation restores the prepared initial register file, not the absence of the installation.

**The aggregator in one scan.** Preparation of the actor predicate and address decoder followed by their cleanup costs 1,134 commands. Enable and pulse preparation followed by cleanup costs $63\cdot28=1764$. Contact and immediate restoration take 126 target turns, including misses. For each of the two versions at each of 63 sites, probe four coordinates, rotate into bit rails, XOR into the selected accumulators and reverse the probe work. The four probes take 20 turns and 16 sums including cleanup per version, before accumulator writes. Across all sites this gives 2,520 turns and 2,016 sums. Each of the four low output bits has one contribution per site. For a fixed input axis the nonzero field products run over the entire nonzero field as the label varies, so each of six high bits has 32 contributions. The column weight total is $4\cdot63+4\cdot6\cdot32=1020$. Before and after give 2,040 physical accumulator XORs. Thus the aggregator alone costs **6,576 instructions per scan**, included in 9,600.

Distinguish the following measurement models.

* Ten simultaneous, arbitrarily global linear output forms count as ten scalar results. The linear lower bound excludes nine. Routing 252 independent projected input positions to those forms remains a task.
* A fixed local linear measurement stage seeing only one site's difference at a time needs rank at least four at every site before combining. At least 252 scalar local results are needed on that interface. The four projections attain it. Given these projected deltas, directly computing each output with its own binary XOR tree uses 1,010 XORs. This count omits extraction, transport and clearing.
* With separate linear access to the before and after values, each local half needs at least four scalar probes as well. If a positive actor lay in one half's kernel, choose a recipient it hits. Holding the other half fixed would make the whole observation identical to that of the unchanged pair at that other value. This requires idle to admit arbitrary old values and both windows to be fixed linear measurements. Our capture uses 504 functional coordinate probes and repeats 504 during reversible clearing. Each probe contains a turn against the site. The other turns implement transport. A comparison of two live versions does not satisfy this separate-access hypothesis.
* Paired uses one direct comparison per site and six parity sums on 32 terms, 63 terminal comparisons and 186 bit XORs. The native example additionally realizes reusable rails by eight scalar products per site, including computation and cleanup. Its complete register tape takes 355 slots, 16,764 turns and 20,722 sums including undo. The 63 terminal comparisons and 186 bit sums are separate diagnostic cross-checks. The direct version needs live access to a preserved earlier value when the changed value is present. It cannot generally be inferred from the restored bank.

## 3 · Program, timing and trust

The stored list uses two little-endian 16-bit indices and one opcode byte per command, 283,210 bytes. Address width 11 per operand and one opcode bit would suffice in 1,302,766 bits. A flat issuer requires a 16-bit position counter including halt. The 4,842 distinct directed paths are logical source-to-target connections. Dedicated eight-conductor paths alone would use 38,736 data conductors before enables and external wiring. A shared register file trades these paths for decoding and transfer operations. This is a fixed-address bound, with no nearest-neighbour timing or optimal routing assumption.

The nominal source is 1,159,202 bytes per twin and 22,682 lines, with 17 input and setup profile sums outside the register tape. Wide has 56 further sums for the eight extra inputs. The literal input header, setup loads, declared observations and judgment are separate from the listed instructions. Each twin checks 60,504 bits from eight vector comparisons. The interpreter also evaluates the assertion and repeats execution for its own determinism check. Reported physical counts refer to one issued schedule. Source size and archived interpreter allocation are different quantities.

The issuer must supply one start, input readiness, stable order, a boundary for copying out and the decision to run the inverse if this is a service. The unrolled example includes the inverse. Its phase and direction are encoded by position. Choosing between stopped and continued lists is an additional control distinction. No read result selects which source file is run. At fixed cost the entire follow block can be preinstalled and executed after every reply. No step then needs a new host choice. No resident data is an actual free-running sequencer.

A trusted attachment to the real slot, storage initially zero, exclusive accumulator writes and one observation interval are installation premises. The program explicitly computes every contribution, uses no observation from after restoration as a surrogate, and charges its paths. Protecting that wiring against replacement is outside the dictionary. An independent receipt retained by another party requires its own transfer and storage. The model supplies no trusted invocation number. Without a position or other freshness distinction, replay is indistinguishable.

## 4 · Integrated and multi-contact machines

[Bridge placement](placement.py) aliases 63 physical sites, the reader and the incoming reference. The 1,837-slot additional client occupies 1,772 more slots in Blueprint 13's already clean reserve of 2,510. The peak remains 10,383 with 738 clean slots to spare at that cut. Client calibration costs 72 turns and 164 sums including coordinate conversion. Its complete extension costs 18,380 turns and 38,676 sums. Of its 4,899 directed paths, 1,093 overlap the old schedule. The union uses 48,618 paths, 919,842 commands and 4,599,210 tape bytes, with a 20-bit flat position counter. The original entry, nominal observations, issuer and loading costs remain due. [Rust placement check](installed.rs) verifies return of the whole occupied reserve before the old suffix. The native bridge file is 12,172,141 bytes per twin and checks 256,064 bits, including all 196,720 earlier readings.

The two-site program allocates 1,406 registers and 3,402 directed paths. It retains 22 measured bits. Its expanded answer takes 315 bit rails. The second actor and address are separate prepared inputs. Each four-moment capture has 2,556 column incidences per version and costs 12,672 commands. Two such captures, 29 initial sums and the 35,479-command decoder give 60,852 forward commands. With literal reversal there are 26,432 turns and 95,272 sums, 121,704 commands total. At five bytes per instruction, that is 608,520 bytes and a 17-bit flat position counter. The decoder receives only moment rails, constants and blank outputs and work. The direct two-site program makes two scheduled scans. A genuinely simultaneous array of arbitrary changed sites needs a separate capture fabric meeting the same linear observation equations. The moment theorem does not install those contacts.

The [extra ledger](evidence/extra.log) prices the entire 945-window Grid verification separately. Its 201,226 commands include separate positive actor preparation and repeated cleanup. Grid shows all reachable projected values. It does not choose an address, and it does not price a general unknown-address call.

