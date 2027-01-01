# Audit of CLAIMS-symlaw.md: the attack on SYMMETRY-LAW.md at c06c07078 (Jan 1, 2027 UTC)

Own check, coded apart: `symlaw48.py`, `symlaw48.txt`. I did not rerun `symcheck.py`, and did not recount their three-bit numbers.

**In one line: claims 2, 3 and 6 stand and can be made stronger. Claim 4 as written is unfair and should be replaced. One half of its last sentence is wrong. Claims 5 and 7 need a softer tone.**

**1. Right.** 912 / 720 / 688. Incomparable: 320 / 576 / 336.

**2. Right.** All 16 translations keep every rule of their L: 0 broken in all 6,561 pairs, single sends and sets of sends at once, refusals too. Two more points for you:
- Their own three-bit S does what the runtime S leaves out. A translation of the cases turns the answer to each parity by its own amount. So the two models are treated unlike each other. And the table calls 96 "full".
- What do the 96 keep more than L? Just "these two questions have the same answer" (only the masks 0000 and 1111 keep that). That is a possible reason: Runtime.md computes a ⊕ (a⊕c)x ⊕ ..., which compares answers across inputs, and it reads if the rule is affine. So grant it: a law that may read that sees more than L. But to keep "affine or not" 8 masks are left, and **with those 8 the counts are the same as with all 16: 1,136 / 0 / 1,184.** So even the runtime's price does not bring the 720 back.

**3. Right, recounted:** 1,136 / 0 / 1,184, incomparable 704 / 0 / 528. Never several, and why: under the full group all new answers of one side are alike. So a send is kept only if its side has just one. If each side has just one, the exchange of roles swaps the two.

**4. Withdraw the countermodel.** "Least index" is a position. P2 says "no anchor beyond the pair it decides", and step 79 calls P2 "strictly stronger" than "no names, no positions". An index is an anchor. Also, they write "applied alike to every pair".
*Also wrong:* "the answer values are literals too, so D3 gives the full group". D3 forbids the literals 0 and 1. It does not forbid to compare two answers, `other(q1, q2)`. That leaves the flip of all at once. So from D3 one gets their 96, and from L the full group. They must say which.
*The better attack on (a):* P2 gives N, but it gives much more, and then parts 1 and 2 are not there. "The one act that all symmetries keep" can be found only by looking at the other acts. That is the company, which P2 forbids: step 79's `noCopy` fails for just this. Under P2 each send is decided by itself, so what is left is "all of it" (part 3). So by the settled reading of decision 3 the midnight question is answered by the whole collection. The forced act belongs to the weaker reading.

**5. Right, but it is theirs already.** `sym_core.py`, function NF, computes just this. What is missing is only the sentence in the text. Say "state it", not "the exact criterion is another". Your proof needs: productive sends make supports smaller, so runs end.

**6. Right.** Their section 0 says of the name "which is always enough". That is shown for three bits only.

**7. Right in content, "misplaced" is too hard.** A tie-break is a name fixed once, so "the name" is not wrong, only the size is per state. On the seed: their weights are about the distribution, and they say "if its use singles out nothing". What is missing: once its value is in the record, and read in a fixed way, it is no longer moved by the symmetry. At a tie it then picks one, so it acts as a name. Also, D7's words stand under "to be imposed when they are admitted".

## One more break
Section 0: "four ways on, and no others". They take the symmetries of the present state, two supports. D7 lets a law read the record. What was sent before can tell two things apart that the supports no longer do. So a kept history is a fifth way, and it is not supplied from outside (round 57, claim 3). Their counts are for laws that read the present state only. I have no runtime state where it changes a count.

## Wording
- **2, 3:** "Your S is not the full symmetry of your L. Besides L it keeps which questions have the same answer. With the full symmetry, and also if 'affine or not' is kept, the runtime counts are 1,136 forced, 0 several, 1,184 none."
- **4:** "P2 gives N, but not parts 1 and 2: to see that an act is the only kept one, a law must look at the others."
- **5:** "Your NF is the exact criterion. Please state it in part 4."
- **7:** "The tie-break is a name fixed once. The seed is a coin in its distribution, and a name once it is in the record."
