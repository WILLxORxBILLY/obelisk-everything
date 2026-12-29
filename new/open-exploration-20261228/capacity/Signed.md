# A forced question can create an obligation that blocks every further advance

[Exact verification](Signed.py) · [Signed law](../Signed.md) · [Pair theorem](../Recovery.md) · [Four inputs](../Families.md) · [Reversible changes](../progress/README.md)

Suppose a report is any function of the surviving source label which some finite adaptive strategy can return correctly for every legal reply. At each stage we require every **currently** attainable report to remain attainable after either possible reply, restricted to the new survivors. Different reports may use different strategies. The question and reply remain available to the controller.

On the five inputs below there is exactly one nonzero question meeting that requirement. If its reply is 0, three original answers still remain possible. They can still be told apart. Yet the new requirement makes it impossible ever to obtain even one bit that rules out a source. Every permitted change can be undone by some legal continuation. **Even protecting only the currently attainable binary reports produces the same result.**

This is conditional on taking a step. No obligation to begin is assumed. The changing requirement is a hypothesis under investigation.

## The five signed states

Use all 135 nonzero singular charges on four wires with the signed transition of [Futures.lean](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b8e969c9557e1bc8e88e1162436ba6d407d86ddd/obl-20261223/checks/Futures.lean). Label the three data wires 1,2,3 and the last wire 0. Each entry gives a forced charge with its sign bit. The four entries in each row generate the state by signed fusion. A sum means binary addition.

| Input | First generator | Second | Third | Fourth |
|---|---|---|---|---|
| A | Z₁ (0) | Z₂ + Z₀ (1) | X₃ (0) | X₂ + X₀ (0) |
| B | Z₁ + Z₀ (1) | X₂ (0) | Z₃ (0) | X₁ + X₀ (0) |
| C | X₁ (0) | Z₂ (0) | Z₃ (1) | Z₀ (0) |
| D | X₁ (1) | X₂ (1) | X₃ (1) | Z₀ (0) |
| F | Z₁ (1) | Z₂ (0) | Z₃ (0) | Z₀ (1) |

Ask Z₀. In the table below 0 and 1 mean the two signs of Z, and + and − mean the two signs of X. Each surviving state also forces the observed Z₀ sign.

| Reply | A | B | C | D | F |
|---|---|---|---|---|---|
| 0 | 01+ | 1+0 | +01 | −−− | absent |
| 1 | 00+ | 0+0 | absent | absent | 100 |

Initially A and B share only the zero charge. The [pair theorem](../Recovery.md) therefore requires every guaranteed report to identify them with each other. The finest initial report groups A with B and gives C, D, F separate answers. To obtain it after reply 1 ask Z₁. After reply 0 ask X₁. Its value leaves only one of C and D. If C remains, test Z₂ and Z₃ to separate C from A and B. If D remains, test X₃ and X₂ instead. The two tests in each branch are silent to each other and to X₁. Each has an opposite forced sign between the remaining endpoint and one of A,B. This proves attainability of the full report and of every function of it.

## Why Z₀ is forced

Call a charge a witness for two inputs if each forces it with opposite signs. A question that is other to **every** witness for a pair with different required answers destroys their distinction on either reply. Indeed the question is then free on both inputs. It lies outside the sum of their supports since this sum is silent to a shared witness. Hence the updated intersection contains exactly the old shared charges silent to the question and their translates by it. The old retained signs agree, and signed fusion with the same reply preserves agreement. The pair theorem forbids any recovery.

Apply this test to the five rows.

1. D and F have only Z₀ as witness, so a preserving question is silent to Z₀.
2. AC, AD, BC, BD have respective unique witnesses Z₂ + Z₀, X₃, Z₃, X₂. CD has witnesses X₁ and X₁ + Z₀. Silence to Z₀ makes the latter two tests equivalent. Thus the question must also be silent to Z₂, X₃, Z₃, X₂ and X₁. Only the span of Z₀ and X₁ remains.
3. AF has witnesses Z₁ and Z₁ + Z₂ + Z₀. Both X₁ and X₁ + Z₀ are other to both. This leaves Z₀ alone.

Every excluded question loses a pair differing on some attainable binary report. Asking Z₀ preserves even the full report. It increases the dimension of the common signed charges from zero to one on either reply. That increase cannot be reversed.

## How the new distinctions block progress

Reply 0 gives the [Shifts quartet](../Families.md). A and B can now be separated by Z₁. In fact every proper partition of these four labels is attainable. For any two labels to be grouped, ask the witness between the other two, then test the surviving endpoint against the grouped labels as above. This gives all six possible three-valued partitions and their coarsenings.

Only Z₀ and zero are forced with the same sign throughout the quartet. The [classification of signed questions](../occurrence/Progress.md) gives the following exact alternatives.

| Question after reply 0 | Count | Effect |
|---|---:|---|
| Z₀ | 1 | Nothing changes. |
| Other to Z₀ | 64 | Every label survives. Either reply changes every state by an invertible relabeling. |
| Silent to Z₀ and independent of it | 70 | The common dimension grows. At least one currently available binary report is lost on each reply. |

For the last line, the data part is nonzero. The six pairs have respective data witnesses Z₁, Z₂, X₃, Z₃, X₂, X₁ in the order AB, AC, AD, BC, BD, CD. These form a basis. The question is other to at least one, and remains other after adding Z₀ to that witness. Those are all witnesses of that pair. Apply the preceding loss test.

The 64 reversible choices cannot escape the obstruction later. The [transport proof](../Families.md) maps the complete question menu, replies, supports and signed updates bijectively, so after each such step the identical classification applies in the new coordinates. Induction leaves every source possible after every finite sequence preserving all current reports. In particular, the full four-way report cannot have been attainable on this branch. If it were, each step of an identifying strategy would preserve all current reports, since all are functions of the label. No such step can ever eliminate a label.

Protecting **only the originally available reports** gives a different answer. The growing questions X₁ and X₁ + Z₀ still work on this branch, and the strategy above can finish. The loss of the newly acquired A versus B distinction is precisely what that strategy allows. On reply 1 the original groups are still the finest groups and Z₁ can settle them.

## Verification

From this directory run `python3 -B Signed.py`. Python 3.12.14, exit 0. This is an independent finite calculation and a written proof. The script checks the signed state conditions, both replies to all 135 questions at the start and after reply 0, explicit attaining strategies, and exact return for each of the 64 reversible choices on either reply after 0. It computes the complete sets of lost pairs for the initial report and for both requirements on the quartet. Integer vectors independently check every forced sign and every cross-class pair loss via [the projector identity](../Recovery.md). Bits 0,1,2,3 encode X₁,X₂,X₃,X₀ and bits 4,5,6,7 encode the corresponding Z charges.

The only initial survivor is 128. The two growing questions for the inherited report after 0 are 1 and 129. For the current reports none survive. Of the 70 growing questions, 12, 24, 16, 6 and 12 respectively lose one through five pairs. No minimality claim is needed.
