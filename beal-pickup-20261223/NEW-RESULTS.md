# Beal session: work picked up on 2026-12-23

Agent-written. Source: `01-previous/Beal-arc.md` and eight Beal supplements inside the
Codex recovery zips of this collection. The session's last visible state (footer 10:47 AM)
is a started, unfinished step: "turning the existence proof into an algorithm operating on
moments alone". No result of that step is in the record.

Method, as the record states it (F15, F16, and the six steps): say what is admissible, say
what the record keeps, find two cases that collide, ask if they differ on what is required,
find the least added distinction that separates them, repeat after composition.

Status words used here:
- **proved here** = a written proof is in this file. It is not Lean-checked.
- **computed here** = exact integer or rational arithmetic, script in this folder.
- Nothing here is a Lean result. Nothing here was run through `obelisk-lang` (it does not
  build from this collection: its `obelisk-core` crate is not here).

---

## 1. B16 finished: the decoder that reads the moments only

**Setting (from the record).** p is a prime, p >= 5. A list has length p and is not
constant, or it has length m with p not dividing m and 0 < m < p(p-1)/2. Entries are
rational and can repeat. The record R is the ordinary power means M_1 .. M_{p-1}. The query
q is "which length". The Beal session proved R forces q (Lean-reported), so a decoder
exists. It did not give the decoder.

**The decoder.** Input: the p-1 means, nothing else. It does not use m.

1. Compute the central moments mu_2 .. mu_{p-1} from the means (binomial formula).
   If all are zero the list is constant.
2. For each j let v_j be the exponent of p in mu_j (negative if p is in the denominator).
   Let the scale be e = the least value of floor(v_j / j).
3. Test 1: v_j >= (e+1) j - 1 for every j.
4. Test 2: v_j = e j for every j, and the residues nu_j = mu_j / p^(e j) mod p have the
   form nu_j = (1 - j) sigma^j for one nonzero sigma. (sigma = nu_3 / (2 nu_2).)
5. Answer "length p" if Test 1 or Test 2 holds. If not, answer "not length p".

Cost: about p^2 exact operations. There is no search.

**Theorem (proved here).** (i) Every nonconstant rational list of length p gets the answer
"length p". (ii) No rational list of length m gets it, for every m with p not dividing m
and m < p(p-1)/2. One decoder serves all such m at the same time.

**Proof.** Write the list as x_i = x_1 + p^k u_i, where k is the largest exponent for which
all u_i are p-integral. Then the u_i are not all congruent mod p. Central moments do not
change under a shift, and a factor p^k multiplies mu_j by p^(k j).

*Length p.* Let s = sum of the u_i.
- If p does not divide s: the mean has one p in its denominator. A direct expansion gives
  mu_j = p^((k-1) j) * t_j with t_j congruent to (1 - j)(-s)^j mod p. For 2 <= j <= p-1
  this is not zero mod p. So v_j = (k-1) j exactly, e = k-1, and Test 2 holds with
  sigma = -s.
- If p divides s: the mean is p-integral. Let z_i = u_i - mean. Then
  mu_j = p^(k j - 1) * (sum of z_i^j). So v_j >= k j - 1 for all j. If all the sums were
  divisible by p for j = 1 .. p-1, then the count of entries in each nonzero residue class
  would be divisible by p (Vandermonde), so with only p entries all would be in one class.
  That is excluded. So v_j = k j - 1 for some j, e = k-1, and Test 1 holds.

*Length m.* Now the mean is p-integral because p does not divide m. Let z_i = u_i - mean
and let c_r be the number of z_i in residue class r. Then mu_j = p^(k j) * beta_j with
beta_j congruent to (1/m) * sum of c_r r^j.
- Test 1 would need v(beta_j) >= j - 1 for all j. Then first c_r is divisible by p for all
  nonzero r. Let S be the set of nonzero classes that occur; each has at least p entries,
  so S has at most (p-3)/2 members when m < p(p-1)/2. For r in S take the polynomial
  f = g * (1 - (g'(r)/g(r)) (x - r)), with g = x^3 * product over t in S, t not r, of
  (x - t)^2. Its degree is at most p-1 and its lowest term has degree 3. The sums of z^j
  for j >= 3 are divisible by p^2, so the sum of f(z_i) is divisible by p^2. Every class
  other than r contributes 0 mod p^2 and class r contributes c_r f(r). So p^2 divides c_r,
  and c_r <= m < p^2 gives c_r = 0. So all z_i are congruent to 0, which is excluded.
  (This is the record's own residue-isolation step.)
- Test 2 would need, after the same step, e = k and (1/m) sum c_r r^j = (1 - j) sigma^j for
  j = 2 .. p-1. With the two exact facts sum c_r = m and sum c_r r = 0 this is a full
  Vandermonde system. Its solution is c_r = m sigma / (r - sigma) mod p for r not sigma.
  These p-1 residues are a permutation of 1 .. p-1, so the counts add to at least
  p(p-1)/2 > m. Contradiction. (This is the record's reciprocal vector.)

**Checks (computed here, `b16_decoder.py`).** Every list in a box for p = 5: 1,992
nonconstant lists of length 5 and 7,721 lists of lengths 1, 2, 3, 4, 6, 7, 8, 9: 0 errors,
0 shared records. Random lists with rational shifts and scales that contain p: 49,000 of
length p and 49,000 of other lengths, for p = 5, 7, 11, 13: 0 errors.

**In .obl form.** `B16-decoder.obl`: 451 cases, four reads. `refute covers(means3,
length_is_five)`, `prove covers([means3, mean4], length_is_five)`, `prove covers(decoder,
length_is_five)` and six more: 9 of 9 hold under F15/F16 (`obl_mini.py`, which also passes
13 of 13 on the collection's `Four.obl`).

**The six steps on this result.**
- Admissible: the two length classes above. Record: the first p-2 means.
- Collision: at p = 5, (0,1,2,3,4) and (0,2,2,4) have the same means 2, 6, 20. They differ
  on the query. (For p = 7 the record's own pair of lengths 7 and 15 agrees on five means.)
- Least added distinction: one more power mean. Then the record forces the length, and the
  decoder above computes it.
- After composition: a shift or a rational scale of the list does not change the answer.
  All allowed m can be mixed in one set of alternatives.

## 2. B16 range: where the forcing stops

**Computed here (`b16_sharpness.py`).** The bound m < p(p-1)/2 cannot be replaced by "p does
not divide m". At p = 5 (triangular number 10) there are true collisions at m = 12:

| list of length 5 | list of length 12 | common means of powers 1..4 |
|---|---|---|
| 0, 0, 5, 5, 10 | -1, -1, 1, 1, 3, 3, 3, 4, 7, 8, 10, 10 | 4, 30, 250, 2250 |
| 0, 5, 5, 10, 15 | 0, 0, 2, 4, 4, 7, 7, 8, 9, 13, 14, 16 | 7, 75, 925, 12375 |

These are the only two in the windows searched, up to shift, scale and reflection (the
search also returns their mirror images and their doubles).

The residue counts of the length-12 lists are exactly the reciprocal pattern of the proof
(counts 1, 2, 3, 4 in the four classes away from one class, and 2 in that class). So the
proof's counting step is the true reason for the bound, not a loss in the argument.

Windows searched, all exhaustive: a = 5u with largest u up to 5 for m = 11, up to 4 for
m = 12, 13, 14 (and u = 5 for m = 12 in a narrower window); b any integer list within 1 to 3
units outside the span of a. Exact windows are in `b16_sharpness.out`.

m = 11 (the first allowed length past the bound), m = 13 and m = 14: no collision in these
windows. **Open:** does a collision exist at m = p(p-1)/2 + 1? The residue count allows it;
the search has not found one. If there is none, the theorem's range grows by one.

## 3. B05: the exact optimum is reached at every small size

**Record.** For the enacted F18 process, a law on {0..m} is at distance at least pi(J > m)
from the reference law pi, and a mixture of stopping counts t <= 2m reaches exactly that
distance for m = 5 and 7..40 (35 certificates). For m = 2, 3, 4, 6 "the tested selection of
lengths did not give positive weights". Conjecture: it holds for all large m.

**Computed here (`f18_mixture.py`, exact rational linear programs, each answer rechecked).**
- m = 2, 3, 4, 6 (and 1): positive weights exist. The mixture equals pi conditioned on
  J <= m exactly, with m+1 stopping counts, all <= 2m. The earlier failure was the choice
  of lengths, not an obstruction.
- Exact attainment holds for every m from 1 to 24, with no exception (the run was stopped
  at 24; the record's own certificates go to 40). The conjecture can be stated for all
  m >= 1.
- Least budget: equality "P_j >= pi_j for all j <= m" is the exact condition for the
  optimum. The least T for which a mixture of counts t <= T reaches it is 2m - 1 for
  m = 1..4 and exactly 2m for m = 5..16. So 2m requests are necessary from m = 5 on.

**Open:** a proof for all m.

## 4. B05: best single stopping count

**Record.** Best fixed count is 2m - 1 for m <= 8 and 2m for 9 <= m <= 64; "universal
crossover exactly nine remains unproved beyond the checked range".

**Computed here (`f18_process.py`).** Same answer for every m from 1 to 130 (window
t <= 6m + 40, 5,000-bit fixed point, margins asserted). Best error times 2^m: 0.322310,
0.253995, 0.192472, 0.184638, 0.173187, 0.187882, 0.257955, 0.275645, 0.279834, 0.279691
for m = 1..10, equal to the record's table. Ratio to the stationary distance goes to 2/3.

## 5. The process itself, from the definitions

**Computed here.** On GF(2)^(2m) with m positive pairs, for m = 1, 2, 3, every reachable
subspace (3, 15, 135) and every actor: the turn changes J = dim(W meet R) by -1, 0, +1 with
probabilities 1 - 2^-j, (2^-j + 2^-m)/2, (2^-j - 2^-m)/2. A forced question survives one
turn with probability exactly 1/2. The return law
F_n = 1/(2^m+1) + (2^m/(2^m+1)) ((2^m-1)/2^(m+1))^n holds for n = 0..8. The stationary law
is the product of (2^r + z)/(2^r + 1). E[(-2)^J_t] = (-2)^m (-1/2 + 3/2^(m+1))^t.
Three lengths 2m-2, 2m-1, 2m with weights 1/6, 1/2, 1/3: distance times 4^m grows by about
0.84 per unit of m, so the order is m 4^-m, as the supplement says (not 4^-m).

## 6. What is still open after this pass

1. A collision or a proof of none at m = p(p-1)/2 + 1 (section 2).
2. Exact attainment for all m, as a proof (section 3).
3. Crossover at nine for all m, as a proof (section 4).
4. Same-length rational minimum: 9 <= N(8) <= 12, and n_Q(k) = k+1 in general (B15).
5. Does the start force minimum predictive memory and persistence, or are they separate
   conditions (B14, the record's own open question at 10:02 AM)?
6. Lean: none of the written proofs of the record was replayed. The Lean sources of the
   Beal session are not in this collection.
