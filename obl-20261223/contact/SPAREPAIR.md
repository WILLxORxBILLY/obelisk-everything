# Every signed program in real words, on the shared i-wire

Agent-written, 2027-01-02, revised the same day after four rounds of independent reviews (section "Review"). DERIVATION step 39. Language lane, branch `claude/obl-language-walkthrough`. Follows steps 36 to 38 (`SQUARE.md`, `REALTURNS.md`, `READING.md`).

## What this lane already had

This lane's "shared i" work already says what `word`'s i is (START items 27 to 29; `obl/README.md`, "The shared i"; `obl/49-SharedI.obl`; `checks/GroupsAll.lean`; `checks/shared_i_checks.py`):

- one wire has no local i, so a site's i needs a wire that none of its questions touches: its i-wire;
- inside one group of i-wires there is one i; with all sites' i-wires in one group, all sites share one i. The one-wire form is the theorem of McKague, Mosca and Gisin (2009);
- that group is one supplied group, one wire's worth; a launch keeps it but does not make one;
- unmet, the relative hand of two i-wires is an even bit, and no rule predicts it;
- turning every launch over at once changes no count: which way i points is not in any count, and needs a supplied orientation (START item 30; `obl/README.md`, "Against the record"; `checks/record_meeting_checks.py` item 5, checked on 10 states at random);
- real amounts from sources that never met predict differently from complex ones (Renou et al., Nature 600, 2021).

The McKague citation and the one-wire form are in `obl/README.md`, "The shared i", and `checks/shared_i_checks.py`.

The same superselection is in Stueckelberg (Helv. Phys. Acta 33, 727, 1960: a universal J that commutes with every observable) and in Aleksandrova, Borish and Wootters (Phys. Rev. A 87, 052106, 2013: the "ubit", which gives ordinary quantum theory when Stueckelberg's rule is imposed). The algorithm lane's encoding (ALGORITHM.md §1.24 item 1, e5cac119) replaces i by i Y_c of a control register. That is −J of a spare pair, so it is the same substitution at the gate level.

## What this step adds

Step 39 applies that result to every signed program of this derivation, and runs each one through the compiler.

- **The map** (`contact/realify.py`). Each literal i^p X^x Z^z goes to a real word on one more wire: its power of i (the leading phase, plus one for each Y = i X Z) becomes J on the spare wire (i → J), and Y becomes J. The image has phases ±1 only, and its spare wire holds only I or J. J squares to −1 and commutes with every word on the other wires. So the map keeps products and inverses (`spare_product`, `spare_square`, `spare_compare`, in any ring; `realify_checks.py` line 0 checks it on the 64 distinct words of width 2, all 10,000 ordered pairs of their literals, with the word model checked against the compiler). For i → J, the compiler's sign bit (1 for −1 and −i) goes over exactly, by the map's construction. The map covers programs built from products, inverses and signs. It does not cover `dual`, which swaps X and Z on the spare wire too and so turns J into −J; `realify.py` refuses `dual` (also written with an escape: it refuses any backslash), a word with more than one argument, and any word form other than one quoted literal (`realify_checks.py` line 5). None of the 58 programs uses any of these.
- **All 11 signed programs other than 58 (which is already real) hold in real words** (line 1). There are 2,714 claims, all satisfied in the real image, including 55-Contact's 1,561, 56-Square's 418 and 57-Reading's 469.
- **The control** (line 3). Drop the spare J, keeping everything else. Then 55 claims fail, in exactly four programs: 44-TwoSides (1), 55-Contact (22), 56-Square (21) and 57-Reading (11). At least these 55 need i² = −1.
- **Both orientations** (line 2). Flipping i to −J everywhere at once also satisfies all 2,714 claims. It changes words in 4 of the 11 programs (44, 55, 56, 57, with 2,455 claims); in the other 7 the two images are the same. Comparisons and squares can never see this flip. The other 149 sign reads of the 11 programs (143 quotients u v⁻¹ and 6 products) happen to carry an even power of i, because both sides' powers have the same parity. A claim on the sign of an odd power, of its inverse, or of an odd quotient would see the flip. So the global orientation is not read by any claim of the 11 signed programs, though it would be by some other programs. (58 is written with i → +J, and its pins on i1 check that choice.) The shared-i work already checked that turning everything over changes no count (above); step 39 checks the same for every claim of the 11 programs.
- **58-RealReading.obl** (592 claims) is 57-Reading in real words, line for line (57's 469 claims unchanged), followed by 123 claims (line 4). They pin i1 to +J of the spare wire: other to its X and Z, silent to the ten probes, square −1, sign 0. Every word carried over from 57 commutes with i1, so none has X alone or Z alone on the spare wire (every word with an odd power of i in 57 carries J = X Z there). The ten scalars whose sign 57 claims, the reading among them, also commute with the spare wire's X and Z; these 20 claims repeat what the pins of i1 and mi1 force (the letters cancel), and 12 of them hold whatever the words are. sd's value rests on its sign claim. About 80 of the 123 claims repeat what other claims force: commuting with i1 is kept by products, so the i1 claims on the 49 words built from other words follow from those on the words they are built from; with them, the ten repeated probe claims (i1 silent to each probe), mi1 against i1, and the 20 scalar claims. They are kept as explicit statements. mi1's 14 claims pin it to −J. Line 4 of `realify_checks.py` checks i1's pins, the claims with i1 and sd against sX; the compiler and the saved receipt check all 123. A root reads the double-cover sign on the actual square with no phase i.

## What it does to step 37

Step 37 proved that a real turn needs an odd actor, and it used the fact that only real scalars are central. With the shared i-wire, J is central on every word used, and J² = −1. So J is exactly the central c with c² = −1 that step 37 excluded.

- **For every even g, the odd actor J g has a live real turn.** It sends x (other to g) to J g x (`even_actor_live`, `spare_turn_acts`, where 2 is invertible). This is not a real multiple of g x, and g's own turn is still dead. J plays the role of i.
- **The silent pair's lift becomes real, with the i-wire's J playing i, where 36 is even.** Its turned parent J·36·96 is a real word, and the lift, a sum of two real words, squares to 2. For a, b even and other to each other, the lift of (a, J a b) squares to 2 (`silent_lift_real`). On the actual square, with a = 36 and b = 96, this covers the 32 of step 37's 64 structures where 36 is even, the declared charge among them. In the other 32, 36 is odd, J·36 is even, and its turn is dead. There another placement may work (J on 96, then 36's own live turn), but that is not proved here.
- **So the routes differ in what they use.** R's route needs no i-wire wherever R's own turn is live. The silent pair's route needs the shared i-wire.

## What it does not do

- **It does not give SU on the physical carrier.** With one reserved pair, real gates give the complex unitaries in encoded form. The algorithm lane's §1.23 and §1.24 already have that. Full SU on the carrier still needs the phase S of §1.23 item 4.
- **It does not construct the coherent two-sector control.** That is the joint board's actual request to the algorithm lane.
- **The i-wire is one shared group, not a fresh local pair per site.** Every site whose words multiply must use the same i-wire, as the shared-i work says. Nothing may act on it by X or Z.
- **Θ is not this orientation flip.** The algorithm lane's Θ = (I ⊗ J_k) K is also antilinear and sends i to −i. But it fixes the Majoranas, not X and Z, and it squares to −1 on 4 marks. The flip here is plain complex conjugation, which fixes X and Z and squares to +1.

## Status

| Claim | Status |
|---|---|
| `word`'s i is J on one shared i-wire | already in this lane (START 27 to 29, `GroupsAll.lean`); prior art cited |
| The map keeps products and inverses; the sign bit goes over exactly for i → J | products and inverses: derived (`SparePair.lean`; line 0, with the word model checked against the compiler); the sign bit: by the map's construction |
| All 11 signed programs, 2,714 claims, hold in real words; 58-RealReading, with its spare wire reserved | derived (compiler; line 1; 58's claims by the compiler and its receipt, line 4 for their shape) |
| 55 claims fail when the spare J is dropped | derived (line 3) |
| The global orientation is not read by any claim of the 11 signed programs other than 58 (58 pins i → +J) | derived for these 11 programs (line 2); stated scope above |
| For even g, the odd actor J g has a live real turn; the silent pair's lift is real where 36 is even | derived (`even_actor_live`, `spare_turn_acts`, `silent_lift_real`); the odd-36 case is open |
| One reserved, shared i-wire | supplied (as in the shared-i work) |

## Replay

From `obl-20261223`:

```
python3 -I checks/realify_checks.py <compiler>        # 6 lines, all True (log: checks/realify_checks.log), about 15 s
lean checks/SparePair.lean                            # 7 theorems (log: checks/SparePair.log)
python3 -I contact/emit_realreading.py > obl/58-RealReading.obl   # check.py compares it byte for byte
python3 -I contact/realify.py obl/55-Contact.obl      # the real image of any program without `dual` (add -1 for i -> -J)
```

## Review

**Jan 2** (two reviews of 1b2cbcbe). The first version presented the i-wire as new. This lane's shared-i work already had it, and that work is now credited, with Stueckelberg and the ubit. The following were also corrected:
- "The nonreal phase of full gate closure is that pair" overclaimed: it gives encoded unitaries, as the algorithm lane has, not SU on the carrier.
- "Every even actor gets a live real turn" did not fit step 37's premise: the live actor is J g, and J is step 37's excluded central c.
- The "general reason" for the orientation holds for comparisons and squares only; the quotients of these programs happen to be even.
- `silent_lift_real` covers only the structures where 36 is even.
- Θ is not the same conjugation.
- The map does not cover `dual`.
- The control drops the spare J; it does not send i to 1.

**Jan 2, second round** (two reviews of 2c6dd564). The orientation result was already in the shared-i work ("Against the record"; `record_meeting_checks.py` item 5) and is now credited there; it is not the even relative bit. In 57, the conjugating word was checked by name only; it is now checked by its row against the axis words, and every question word is pinned to its grade. In 58, i1 was not pinned; it is now pinned to +J of the spare wire, and the exact scalars, the reading among them, are claimed to commute with the spare wire's X and Z. `realify.py` now refuses escapes and words with several arguments. Headers and counts were brought up to date.

**Jan 2, third and fourth rounds** (reviews of bc00ef2a and b9af7141). `realify.py` now reads programs by the compiler's own tokens (comments, strings, identifiers, the compiler's whitespace), so a comment or spacing inside a word call is carried as the compiler reads it; it refuses backslashes, carriage returns and control characters, and other characters the compiler does not read make the compiler refuse the program. `realify_checks.py` compares every named word of each image, as the compiler reads it, with the map's image of the same word of the input, in both orientations, also on six crafted programs with each kind of comment (line 1 also compares the whole text with the map). Ninth round: a lone carriage return, which the compiler reads as a space, could turn comment text into code; it is now refused, and the refusal tests are full programs checked by realify's own message. The account of 58's extra claims was revised again in the fifth round of review (about 80 of 123 repeat other claims), and "real" for the silent pair's lift is qualified: it is real with the i-wire's J playing i.

