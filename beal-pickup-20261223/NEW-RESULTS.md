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

## 2. B16 range: a second forcing law, and where the forcing stops

### 2a. The parity theorem (new, proved here)

**Theorem.** Take two lists of rational numbers with lengths n and m that have no common
factor. If their power means 1 .. J are equal and n·m < 2^J, both lists are constant.

So the record of J power means forces the length as soon as 2^J is larger than the product
of the two lengths. The lengths do not need to be prime.

**Proof.** Multiply by a common denominator: the lists are integer lists a (length n) and b
(length m). Equal means 1..J say that n·(sum of b_i^j) = m·(sum of a_i^j) for j = 0..J.
So the polynomial D(X) = n·(sum of X^(b_i)) - m·(sum of X^(a_i)) and its first J
derivatives are zero at X = 1, and D(X) = (X - 1)^(J+1) Q(X) with integer Q. Put X = -1.
Let E be (number of even entries) - (number of odd entries). Then

    n·E_b - m·E_a is divisible by 2^(J+1).

Its size is at most 2nm < 2^(J+1), so n·E_b = m·E_a. No common factor: n divides E_a, and
E_a has the parity of n and size at most n, so E_a = n or -n, and then E_b = m or -m with
the same sign. All entries of both lists have one parity. Subtract it, halve, and repeat:
the differences of the entries are divisible by every power of 2. Both lists are constant.

**Check (computed here, `b16_parity_check.py`).** 14 pairs of lengths with n·m < 2^J, every
pair of integer lists in a box: 0 shared records. Control, one mean fewer: lengths 5 and 4
with three means share 14 records in the box, for example (0,1,2,3,4) and (0,2,2,4).

**What it does to B16.** With the record's J = p - 1 means:

| p | record's range (m below) | parity range (m up to) |
|---|---|---|
| 5 | 10 | 3 |
| 7 | 21 | 9 |
| 11 | 55 | 93 |
| 13 | 78 | 315 |
| 17 | 136 | 3,855 |
| 23 | 253 | 182,361 |
| 31 | 465 | 34,636,833 |

- From p = 11 on, the parity range is larger than the triangular range, and it grows like
  2^p / p. The triangular bound is the right bound only for small primes.
- The record's largest table rows need far fewer observations than p - 1 means:
  (p, m) = (23, 252): 13 means, not 22. (29, 405): 14, not 28. (31, 464): 14, not 30.
  (101, 5049): 19, not 100.
- Real lists do not obey this. The record has real pairs of combined length k + 2 or
  k + 3 that agree on k - 1 means. Rational lists with lengths that have no common factor
  need n·m >= 2^(k-1). The real against rational gap of B16 is exponential, not 2.

**Finer form.** When n·m >= 2^J the congruence can still have no solution other than
"all one parity". For p = 5, J = 4 this happens at m = 11:
5·E_b = 11·E_a (mod 32) gives E_b = 15·E_a (mod 32); E_a is 1, 3 or 5 up to sign, so E_b is
15, 13 or 11 up to sign, and only 11 fits in a list of 11 entries. **So p = 5, m = 11 has no
collision.** The same test (`b16_parity.py`) excludes, past the triangular number:
p = 7: m = 22, 25, 29, 36, 43, 50, 57. p = 11: 83 of the 100 allowed lengths from 56 to 165.
p = 13: all 144 allowed lengths from 79 to 234.

**A whole class is protected (proved here).** For an odd length n and J means there is no
collision at any length m = 2^J - n·t (t = 1, 2, ..). Reason: the parity congruence becomes
E_b + t·E_a = 2^J modulo 2^(J+1), and the left side is at most m + t·n = 2^J in size, so
it is 2^J or -2^J, which needs every entry of both lists to have one parity. For a prime p
with J = p - 1 these are the lengths that leave remainder 1 on division by p, up to
2^(p-1) - p: 11 for p = 5; 57 for p = 7; 1013 for p = 11; 4083 for p = 13.

**Lengths come in classes.** If m has a collision, m + n has one too: add one more copy of
the short list. So in each residue class modulo n the lengths with no collision are an
initial run, and the question is where each run ends (`b16_parity_classes.out`).

### 2b. Where collisions do exist (computed here, `b16_structured.py`)

p = 5, four means. One example for each of the first three lengths:

| length 5 | other list | its length |
|---|---|---|
| 0, 0, 5, 5, 10 | -1, -1, 1, 1, 3, 3, 3, 4, 7, 8, 10, 10 | 12 |
| 0, 5, 10, 10, 20 | 0, 0, 3, 3, 4, 6, 6, 11, 12, 12, 15, 15, 16, 23 | 14 |
| 0, 0, 5, 5, 15 | -1, -1, 0, 1, 1, 1, 2, 2, 4, 4, 4, 5, 7, 12, 12, 16, 16 | 17 |

In one small window (a = 5u with u up to 3, b from -2 to 17) the number of collisions is
62 at m = 17, 6 at 18, 62 at 19, 18 at 21, 488 at 22, 136 at 23, 388 at 24, 420 at 26,
2,494 at 27. The residue counts of the first example are exactly the reciprocal pattern of
the proof in section 1 (1, 2, 3, 4 entries in four classes and 2 in the fifth), so that
counting step is the true reason for the triangular bound at small p.

**Theorem for p = 5 (complete).** Take a nonconstant rational list of length 5 and a
rational list of length m, m not a multiple of 5. The four power means force the length
exactly when m is one of

    1, 2, 3, 4, 6, 7, 8, 9, 11, 16.

For every other m there is a collision.

| m | result | how |
|---|---|---|
| 1, 2, 3, 4, 6, 7, 8, 9 | no collision | the record's theorem (also the local tests, except 7) |
| 11 | no collision | parity test, by hand (2a) |
| 16 | no collision | exact 2-adic test at level 7, by machine (`b16_local2.py`) |
| 12, 13, 14, 21 | collision | explicit pairs (`b16_p5_classification.py`) |
| every other m | collision | add copies of the short list to one of the four pairs |

The runs end at 16 (remainder 1), 7 (remainder 2), 8 (remainder 3) and 9 (remainder 4).
`b16_p5_classification.py` rechecks the four pairs and builds a collision for each of the
150 other lengths up to 200.

- m = 16. The parity test leaves one pattern (all of b even, a mixed). The exact test with
  the low 7 bits of every entry (sums of C(x,1..4) to precision 128, 64, 64, 16) has no
  solution in lowest form. This is a finite exhaustive computation, not a short proof.
  The same test excludes 8 at level 6 and 6 and 11 at level 5.
- m = 13: (0, 10, 10, 25, 40) and (0, 1, 3, 6, 7, 9, 15, 18, 21, 25, 36, 37, 43) share the
  means 17, 485, 16325, 594125. The reason it is rare: 13 is itself a prime, so the
  argument of section 1 runs in the other direction. The first pattern is not possible
  for five residues modulo 13 (0 of 6,188 multisets), and the second pattern leaves 209
  residue patterns for the list of length 13 (three up to shift and scale). The example
  has every residue modulo 13 once. `b16_m13.py`, `b16_m13_search.py`.

**A correction to the earlier searches.** Each run of `b16_structured.py` covers the lists
a = 5u whose largest u is exactly the stated value, not all values up to it. So "none
found" in those outputs is weaker than it reads. It no longer matters for p = 5 (11 and 16
are proved, 13 is found).

**The state for p = 7, six means.** (Superseded by section 16: collisions exist, the first at m = 39.) No collision was known for p = 7 when this was written.
- Runs (lengths with no collision, by remainder modulo 7): remainder 1 at least to 57
  (the protected class of 2a); remainder 4 at least to 25 (parity test); remainders 2, 3,
  5, 6 at least to 16, 17, 19, 20 (the record's theorem).
- Exact tests that exclude nothing more: 2-adic level 6 with all six equations, level 7
  with four, level 8 with three; 3-adic level 3 (`b16_local2_p7.out`).
- A condition on the short list: it must have at least 4 distinct values. A list with at
  most 3 distinct values is fixed by its first 6 moments (Gauss), so the other list would
  be the same distribution and its length a multiple of 7.
- Searches without a hit: m = 23, 24, 26, 27, 30 with a = 7u, largest u = 3; m = 23 with
  largest u = 2 to 9 for the pattern "every residue modulo 23 once"; symmetric lists at
  m = 30, 31, 33, 34 with entries up to 56 (`b16_p7_symmetric.out`).
- Estimate (my count of unknowns against conditions, not a result): the number of
  collisions with entries up to B is about B^(m-14) / (m! · 4·10^9). This passes 1 only
  near m = 100 with B near 90. So the first collisions for p = 7 are probably long, dense
  lists, out of reach of these searches. A lattice method on the multiplicities (they
  satisfy 7 linear equations) is the tool to try next.

### 2c. The least added distinction past the bound

- By 2a, six means force the length for p = 5 against m = 12 (60 < 64), where four do not.
- One more mean is already enough for the collisions of the reciprocal pattern: for a
  list of length p whose sum is not divisible by p (after the normalisation of section 1),
  the p-th central moment has residue sigma, not zero, and for the other list that residue
  is (1/m)·(sum of c_r r^p) = (1/m)·(sum of c_r r) = 0. Example: (0,0,5,5,10) has fifth
  power mean 21,250 and its partner of length 12 has 20,944.

### 2d. The decoder in the new range (done for odd lengths)

The decoder of section 1 reads the powers of p and is proved for the triangular range.
This one reads the powers of 2. It is for candidate lengths that are odd, have no common
factor, and satisfy 2·L·L' <= 2^J for each pair (one mean more than the forcing needs).

**The decoder (`b16_parity_decoder.py`).** Input: the J means, nothing else.

1. From the means, compute the moments of d = the difference of two independent draws
   from the list. A shift of the list does not change them.
2. Scale. For a trial exponent kappa, look at the numbers E[C(d / 2^kappa, j)] for
   j = 1 .. J (C is the binomial coefficient; each is a fixed combination of the moments).
   Take k = the largest kappa for which all of them have odd denominators.
3. Balance. g = sum over j <= J of (-2)^j E[C(d / 2^k, j)].
4. Answer the one candidate L for which g·L^2, modulo 2^(J+1), is the square of an odd
   integer smaller than L in size.

**Theorem (proved here).** For every nonconstant rational list of one of the candidate
lengths, step 2 returns the power of 2 that is common to all differences of the entries,
and step 4 returns the length of the list.

**Proof.** Write the list as x = c + 2^k v, where k is the largest exponent for which all v
are 2-adic integers. Then the v are not all of one parity. Let o be the number of odd v.

*Step 2 finds k.* For kappa <= k the numbers d / 2^kappa are 2-adic integers, binomial
coefficients of integers are integers, and the length is odd, so the test passes.
If the test passes at kappa it passes at kappa - 1: the series for (1+t)^(2D) is the series
for (1+t)^D at 2t + t^2, which has integer coefficients. So it is enough to show the test
fails at kappa = k + 1. There D = d/2. Split the pairs by the parity of d:
E[(1+t)^D] = A(t) + (1+t)^(1/2) B(t), where A and B have 2-integral coefficients and
B(0) = 2·o·(L - o) / L^2 (the share of pairs with odd d). Let 2s = (1+t)^(1/2) - 1, so that
2s·(2s + 2) = t. If the test passed, 2s·B would be 2-integral up to t^J. Put 2s·B = t·I.
Then B = (2s + 2)·I, so I is 2-integral, 2s·I = B - 2I is 2-integral up to t^(J-1), and
B(0) = 2·I(0). Repeat J times: B(0) is divisible by 2^J. But o·(L - o) has one odd factor
and one even factor below L, so B(0) has at most 1 + log2(L) factors of 2, and
J >= 1 + log2(L) + log2(L'). Contradiction.

*Step 3.* At the true scale, d is the difference of two entries v, and
sum over all j of (-2)^j C(d, j) = (1 - 2)^d = (-1)^d. The terms past J are divisible by
2^(J+1). So g = E[(-1)^d] = (E[(-1)^v])^2 = (E/L)^2 modulo 2^(J+1), with E = L - 2o.

*Step 4.* E is odd and smaller than L in size, so the true L passes. If L' passed with E',
then (E·L')^2 = (E'·L)^2 modulo 2^(J+1). Both are odd, so E·L' = E'·L or -E'·L modulo 2^J.
The two sides differ by less than 2·L·L' <= 2^J, so they are equal. L and L' have no
common factor, so L divides E. That is not possible.

**One even length (proved here).** Candidates n (odd) and m = 2^h·m1 (m1 odd), no common
factor. Run steps 1 to 4 with the single candidate n. Answer n if it is accepted, m if not.
This is correct when 2^J >= 2·n·m·2^h and 2^J >= m^2.
Reason: a list of length n is accepted (the theorem above). For a list of length m, step 2
stops at or below the true scale (the same argument after the denominators are cleared;
it needs 2^J >= m^2), so g·m^2 = E^2 modulo 2^(J+1) with E the even-minus-odd count at that scale.
If n were accepted with an odd F, then (E·n)^2 = (F·m)^2 modulo 2^(J+1); divide out 2^h
from E and m and take roots as before: n·(E/2^h) = F·m1 or its negative, so n divides F.
That is not possible.

**Checks (computed here).** Every nonconstant integer list in a box for lengths 3 and 5
(2,230 lists); 15,000 random rational lists with a hidden scale and shift for ten pairs of
odd lengths up to 17; 9,000 hard cases where the number of odd entries is a power of two
and the entries are large; 11,996 lists for ten pairs with one even length. Wrong length
or wrong scale: 0 in all four.

**Cost in means.** Odd lengths: one mean more than the forcing needs. One even length
m = 2^h·m1: h more than that. Example p = 11 against m = 56 (h = 3): 14 means.

### 2e. One law behind all of section 1 and section 2, and what else it forces

**The law.** Two integer lists a (length n) and b (length m) have equal power means 1..J
exactly when the polynomial n·(sum of X^(b_i)) - m·(sum of X^(a_i)) is divisible by
(X - 1)^(J+1). Every result above is a reading of this one statement at a root of unity:

- at -1: the parity theorem and its decoder (2a, 2d);
- at a root of order p: the record's residue-count step and the decoder of section 1
  (first "all a_i are in one class modulo p", then the reciprocal pattern);
- at a root of order 13, in the other direction: the residue patterns that found the
  collision at m = 13 (2b);
- at roots of order 4, 8, ..: the deeper 2-adic tests that exclude m = 16 (2b).

**The digit law (proved here).** For a prime l and a class r modulo l^e, let phi be the
number of units modulo l^e. If (2·n·m)^phi < l^(J+1), then

    n · (number of b_i in class r) = m · (number of a_i in class r)   for every r.

So lists with the same J means have the same share of entries in every class modulo a
small prime power. For two lists of one length L the length cancels and the condition is
(2L)^phi < l^(J+1).

**Proof.** At a root of unity z of order l^f (f <= e), the value of the polynomial is
divisible by (1 - z)^(J+1), whose norm is l^(J+1). The value is a combination of powers of
z with the integer coefficients c_r = n·(count of b in r) - m·(count of a in r), whose
sizes add to at most 2nm, so its norm is at most (2nm)^phi. A nonzero value would need a
norm of at least l^(J+1). So the value is zero for every f <= e, and then the c_r, taken
modulo l^e, are all zero.

**What it forces beyond the length (the query changes, the record stays).**
- The parity count: 4 means of an integer list of 15 entries fix how many entries are
  even. 7 means do it for 100 entries.
- The counts modulo 4: 9 means of a list of 15 entries fix all four counts.
- With lengths that have no common factor, the law says n divides each count of a, so
  all of a is in one class. That is the first step of the parity theorem; halving and
  repeating gives the rest.

**Checks (computed here, `b16_digits.py`).**
- Every pair of integer lists of one length with equal means in a box, six settings:
  where the condition holds, the histograms are equal in every case (modulo 2 and 3);
  where it does not hold, they differ (for example length 4 with two means: 80 of 848
  shared records have different parity counts).
- The parity count read from the means: 10,500 random lists, lengths 7 to 100, 0 wrong.
- The four counts modulo 4 read from the means: 2,000 random lists, lengths 5 to 40,
  0 wrong and always unique.

**In the Obelisk form.** Record: J power means. Query: the share of entries in each class
modulo l^e. The record covers the query when (2nm)^phi < l^(J+1). Below that there are
collisions, and the least added distinction is the next mean.

## 3. B05: the exact optimum is reached at every small size

(Sections 3 to 5 use a uniform random actor, a supplied measure. The measure-free content is
section 13.)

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

## 7. Entropy in the geometric frame

Sources: Beal B06 and its supplement (the actor-label and entropy-disk passage); the Fork
compression-defect identity; `entropy-29199/Result.md` and `angular-29199/Result.md` in the
research repository of 20 December. All checks: `entropy_geometry.py`.

### 7a. The frame (the record's, replayed here)

A yes/no reading is a sign X = +1 or -1 on the cases. A record R cuts the cases into
fibres. Let m_r be the mean of X on fibre r. Then

    d^2 + V + U = 1,   d = |mean of X|,   V = variance of m_r,   U = mean of (1 - m_r^2).

It is Pythagoras: the reading is one unit arrow, split into three perpendicular parts
(the constant part, the part the record shows, the part the record does not show).
- Forced on a fibre means m_r = +1 or -1. Balanced means m_r = 0.
- **R covers the question (F15) exactly when U = 0 for every weighting.** The force
  judgment is the zero set of the unresolved part. U is the measure of how far a
  question is from forced.
- Operators: P = mean over fibres, T = multiply by X, J = 2P - I. The Fork defect
  D = P T^2 P - (P T P)^2 = L*L, L = (I - P) T P, multiplies each fibre by its own
  1 - m_r^2, and U = <1, D 1>. So the Fork compression defect and the Beal unresolved
  variance are one object. (Checked: error 0; <1, D 1> = 3/4 in the one-turn experiment.)

### 7b. The angle (stated here; it joins the record's "squared sine" and "quarter turn")

On each fibre take the plane of the record function and its signed copy. J is the mirror
of what the record keeps. T is the mirror of what the reading flips. Their product J T
turns that plane by an angle a_r with

    cos a_r = m_r,    unresolved variance = sin^2 a_r,    entropy = h2(cos^2(a_r / 2)).

Proof: the two arrows are unit arrows with inner product m_r; J reflects in the first,
T swaps the two, and two reflections compose to a turn by twice the angle between their
mirrors. So:
- forced = angle 0 or 180 degrees (the plane is a line, zero entropy);
- balanced = 90 degrees = the quarter turn, (J T)^2 = -I, one full bit;
- every fibre in between has its own angle, and U <= H(X | R) <= h2((1 + sqrt(1 - U))/2).
The record's chain "H = 1 iff P T P = 0 iff J T = -T J iff (J T)^2 = -I" is the 90 degree
case of this. Checked on the one-turn experiment: actor kept gives angles 0, 90, 180;
actor hidden gives 60 and 120 (cos = 1/2), U = 3/4, V = 1/4, H = 0.811278.

### 7c. The F18 results in this frame (replayed from the definitions)

- One turn on m positive pairs: the original half-answer is O or O + A in every case;
  H(Y | O, actor) = 1 - 2^-m; with the actor hidden Pr(Y = O) = (q+1)/(2q) and
  H(Y | O) = 1 + m/2 - ((q+1)/(2q)) log2(1 + 1/q) - m/(2q), q = 2^m. All equal to the record
  for m = 1, 2, 3.
- Known compositions: every parity question is at a corner, forced or balanced, never
  between. With j = dim(gR meet R), the original answers take exactly 2^(m-j) values on
  each fibre, all equally often (600 random compositions, m = 2 and 3). So the missing
  entropy is m - j bits and the law of j is the F18 law of section 5.
- The return law F_n is a coordinate here: after n known turns a question that was forced
  is forced with share V = F_n and balanced with share U = 1 - F_n.
- Keeping the actor moves a question from V = p^2 to V = p (one turn: 1/4 to 1/2). The
  turn is the same; the angle changes from 60 degrees to "0 or 90". Entropy is a fact
  about the record, not about the turn. The record says the same.

### 7d. The arithmetic results in this frame

- A collision is a pair of cases with one record and two answers. On that pair, with
  equal weight, the question has U = 1 and one full bit. The theorem for p = 5 says: the
  worst pair entropy of "which length", given four means, is 0 for
  m = 1, 2, 3, 4, 6, 7, 8, 9, 11, 16 and 1 bit for every other m. The least added
  distinction (the fifth mean, for the pair of lengths 5 and 12) takes U from 1 to 0.
  This is the same pair test as the record's `entropy-chain` note uses for SAT.
- The digit law (2e) is a statement about the bias part d. Take a random entry of an
  integer list and read its parity sign. Then d = |even - odd| / length, and J means
  force it. So the means force the angle of that reading (cos a = d with no record on
  the entry) and its entropy h2((1 + d)/2). Example: 15 entries, 4 means. The same holds
  for the two low binary digits with more means.

### 7e. The cylinder joined (`cylinder_join.py`, n = 2 to 5)

(Words in 7e to 7g such as "time 0", "time 1", "time swap" and "tick" belong to the
cylinder construction, which is supplied (ROOTS.md). They are not a time measure of the frame;
there is none.)

The 20 December `angular-29199` work builds a quarter turn on the matched cylinder
(`engine/arena/hosts.py`, MatchedCylinder): the record is the unordered site, R splits mass
inside it by the stationary law, K = I - R, the tick is W = I + tau L, the crossing is
C = R W K, and J = Z X with Z = R - K and X the polar part of C. Replayed here: C is
injective on the hidden space and J squares to -I on its active span, for n = 2 to 5.

**The join (proved here; checked to 1e-15).**
1. Take the two-time experiment: the site now and the site after one tick. By detailed
   balance its law is symmetric, so "swap the two times" is a mirror S on these cases,
   and S = 2Q - I where Q is the record "forget which time came first". **The tick is
   this mirror seen from time 0**: W = (time swap) compressed to functions of the site now.
2. So the angular quarter turn and the Beal quarter turn are one construction: the
   polar part of the crossing of a mirror across a record. They differ only in the
   second mirror. Beal: a sign reading (it stays inside each case; static). Angular:
   the time-order mirror (it moves between cases; dynamic).
3. The Beal frame applied to the pair (record at time 0, time swap) gives angles with
   cos a = the eigenvalues of R W R. On the cylinder they run from 0 to about 145
   degrees, and some are near 90 (n = 5: 90.54 degrees).
4. The unresolved variance splits exactly. For a visible f:

       unresolved variance of the time swap = |K W f|^2 + (1 - |W f|^2).

   The first part is the angular crossing: what one tick turns into hidden information
   that is still at time 0. The second part is what the tick moves away to time 1.
   On the cylinder the angular part is 0.2% to 8% of the total. For a small tick it is
   second order in the tick size, and the loss is first order.
5. The hidden space of the angular theorem is the orientation of the site. The native
   sign reading "exterior or interior" (radial bin larger than depth bin) has a crossing
   K T R that spans the whole hidden space, one direction per unordered pair, with
   cos a = (r_i - r_j)/(r_i + r_j) and sin a = 2·sqrt(r_i r_j)/(r_i + r_j): the ratio of
   the geometric mean to the arithmetic mean of the two ring weights. So the skew part Q
   of the angular theorem is orientation information, and its entropy per pair is
   h2(r_i/(r_i + r_j)).

**What does not join, and why (proved here).** The identification asked for in the first run of
this section, a sign reading whose fibre means give the tick's crossing values, is
impossible in that strict form. A sign reading stays inside each case, so seen from the
site now it is a multiplication: it never moves mass between sites, and the tick does.
On the native cases with the native record the only angles a sign reading can have are
the ones in point 5, and the tick's values do not fit them up to one scale (n = 3: gap
0.40; n = 4: gap 0.47, after normalising both lists).

**Result.** Three mirrors on one set of cases: the record (unordered site now), the sign
reading (exterior or interior), and time order (forget which time came first). Beal's
quarter turn is the record with the sign reading. The angular quarter turn is the record
with time order, polar part. The entropy accounts of both are the same identity
(d^2 + V + U = 1), and point 4 says how the time-order account divides between them.

### 7f. Additions from a second run (`cylinder_two_mirror.py`)

A second, independent run reached the same result as 7e. What it adds:

- **The law holds for any self-adjoint operator, not only a mirror.** For any record P
  and any self-adjoint W: P W - W P = sigma · (Z X) on every active plane, with Z X a
  quarter turn. If W is a mirror, J W = cos a + sin a · (Z X) with sin a = sigma. So the
  quarter turn is the direction of the commutator, and the Beal angle is how far a
  mirror turns along it. Checked on 200 random records with random W and 200 with random
  sign readings (error below 1e-13).
- **F18 turns lose nothing.** An F18 turn acting on the cases is an involution, so the
  "moved to time 1" part of 7e point 4 is exactly zero: all 16 turns on two pairs give
  (P W P)^2 + C C* = P with error 0. The Beal frame is the reversible case of the
  cylinder's identity.
- **Two more facts that a sign reading cannot match.** Only 36 to 50 percent of the
  tick's crossing stays inside one unordered site (n = 2 to 6); a sign reading keeps all
  of it inside. And the n visible directions outside the active planes are not the n
  diagonal sites (cosines 1.00, 0.69, 0.56 at n = 3).

### 7g. The cylinder built from F18 turns (n = 2 and n = 4)

Question from 7e/7f: is there an Obelisk record on the cylinder under which its mirror is
an F18 turn? Reformulated: is the cylinder tick an average of F18 turns over a hidden actor
(the random F18 process of B05 with some actor law), read through a record "which site"?
If so, the mirror one level up is simply the turn with the actor kept in the case.

**The law that connects them (proved; checked on the B05 process, m = 1, 2, 3).** If a tick
is an average of mirrors over a hidden actor, then for every direction u

    what one tick erases  =  1 - |W u|^2  =  average over actors of |T_a u - W u|^2,

the spread over the actor. Keep the actor and nothing is erased. This is B06's sentence
"loss concerns retention and actor information, not a change in the reversible transform",
now as an equation, and it is the "erased" term of 7e point 4.

**n = 2: the cylinder's own tick is two F18 turns (checked exactly against `hosts.py`).**
On GF(2)^4 (16 equal cases), with the four sites as blocks of 2, 2, 6, 6 cases:

    W = I + L/4  =  1/2 · T_0001  +  1/2 · T_1000

One radial actor and one vertical actor, silent to each other (the two turns commute).
A second, non-product form also works: 1/2 · T_0111 + 1/2 · T_1001 (`cylinder_f18.py`).

**n = 4: the generator is F18 turns (checked exactly, 256 cases, error 0).** The cylinder
generator splits as radial plus vertical, and each part is an average of turns on its own
GF(2)^4. Together, on GF(2)^8, with the 16 sites as blocks:

    L  =  2(T_00000111 - I) + (T_00001111 - I) + 2(T_01010000 - I) + (T_11000000 - I)

so I + tau·L is an average of F18 turns for every tau up to 1/6.

**Two limits (proved).**
- *Half the mass.* One turn moves exactly half of the cases (those with B(a, x) = 1). So an
  average of turns moves at most half the mass per step, and tau · E[out rate] <= 1/2. For
  the cylinder E[out rate] = 4(n-1)/n, so tau <= n / (8(n-1)). The cylinder's own tick
  (tau = 1/4) fits only for n = 2. For n = 4 the bound 1/6 is attained (least total rate
  over every partition of each part: 3 + 3).
- *Counting.* With equal-weight cases the blocks must hold 4^m · (2i+1)/n^3 cases, so n
  must be a power of 2. n = 3, 5, 6, 7, .. are not records of an F18 process in this sense.

**What the radial chain is (proved; checked n = 2 to 8).** The cylinder's radial chain is
the walk on an n x n square grid read through the square shell max(x, y): shell i has 2i+1
points and 2(i+1) edges to the next shell. So the cylinder is a three-dimensional grid walk
read through (shell radius, height), and it is an F18 process for every n for which the
n-step path is one.

**n = 8 is open.** The 8-step path has no F18 form when its blocks are the cosets of a
subspace, in any path order, on GF(2)^6 or GF(2)^8 (both kinds of subspace; 2,520 orders
each; `cylinder_f18_cosets.py`). The reason for the simple labelings can be seen by hand:
a turn's move vector is fixed by its comparison functional, so when the block bits cut
across a symplectic pair, the middle moves 1-2, 3-4, 5-6 cannot be made without also
moving cases between blocks that are not neighbours. Blocks that are not cosets were not
searched.

**Reading this.** For n = 2 and n = 4 the angular quarter turn of `angular-29199` and the
Beal F18 frame are one process: the random F18 process with a fixed actor law, read
through "which site". The cylinder's dissipation is the hidden actor. Keep the actor and
the tick becomes a single mirror (an F18 turn) with no loss.

**Correction (section 37, Dec 31).**
- "One process" is too strong. The match is for one tick, from a case drawn evenly inside its
  site. The partitions are not lumpable: on construction (a), two ticks without a fresh draw
  inside the site differ from two cylinder ticks in 12 of 16 entries. From A the return is 1/2,
  not 5/24 (`cylinder_two_tick_check.py`).
- The cylinder's chain is realized only with that fresh draw at every tick.
- n = 8 is no longer open at one tick (section 37).

## 8. B14's open premise with a native cost

**The record's question (B14, 10:02 AM).** A binary reading with persistence (each value
holds for at least m readings) and the least predictive memory forces the quarter turn 0011
(m = 2). The record says the choice "least memory" is supplied, not derived from the kernel.

**Native replacement.** Cost = the least number of F18 turns that enact the map. Question:
among deterministic F18 words, read by comparison with a fixed profile, which persistent
readings come first, and are they the quarter turn? (`quarter_turn_cost.py`,
`quarter_turn_actors.py`, `quarter_turn_types.py`)

**Theorem (proved by exhaustion over all types; valid in every dimension).** A k-turn word
moves only inside the span of its actors, so dimension 2k shows every reading it can make;
and by Witt's theorem a word is fixed up to the symplectic group by the comparisons and the
linear relations of its actors. All 21 types of words with one to three turns were tested
in GF(2)^6.

- No word of one or two turns has a persistent reading. (One turn gives 01; two turns on
  a positive pair give order three, the record's B00 counterexample, with a run of 1.)
- Three turns is the least cost. A three-turn word has a persistent reading exactly when
  its actors are independent and at least one pair compares positively.
- At that cost the comparison graph decides the pattern:
  - actors in one connected piece (a chain a-b-c of positive comparisons, or a triangle):
    the only persistent reading is **0011, the quarter turn**;
  - one positive pair and one silent actor: the only persistent reading is 000111.

In Sp(4,2) (the symmetric group on six letters, with turns as swaps) these are the 90
four-cycles and the 120 "three-cycle times a separate swap" maps.

**What this changes.** B14's supplied principle "least predictive memory" can be replaced
by two native ones: least enacted turns (F18 cost) and one connected piece of comparisons
(the actors all interact). Both pick the quarter turn, and here they agree with B14: the
quarter turn needs 4 predictive states, its only rival 6.

**What it does not change.** Persistence (each value holds at least two readings) is still
supplied. Without it the cheapest motion is a single turn, which reads 01.

### 8b. Persistence derived (`persistence.py`)

Persistence (every run of the reading lasts at least two steps) was the one supplied premise
left in section 8. It follows at the least cost from two weak conditions that the frame
already has:

- **balanced:** over a cycle the reading has no preferred value (the bias d = 0 of 7a);
- **not forced:** the current reading does not determine the next one. In F15 terms, the
  record "this reading" does not cover the query "next reading" (U > 0 in 7a), so each
  step adds a distinction.

**Theorem (proved by exhaustion over all 21 word types; valid in every dimension).**
- With one or two turns, no reading is both balanced and not forced. One turn gives 01
  (balanced, but forced: the next reading is always the flip). A positive pair gives 001
  (not forced, but biased).
- With three turns, balanced and not forced leaves exactly two readings, 0011 and 000111,
  and **both are persistent**. Persistence is not assumed; it comes out.
- Then section 8 applies: actors in one connected piece give 0011, the quarter turn;
  a positive pair plus a silent actor gives 000111.

In the entropy frame (record = current reading, query = next reading):

| reading | bias | unresolved U | H(next given current) | turn per step |
|---|---|---|---|---|
| 0011 | 0 | 1 | 1 bit | 90 degrees |
| 000111 | 0 | 8/9 | 0.918 bit | 70.5 and 109.5 degrees |
| 01 (one turn) | 0 | 0 | 0 | 0 and 180 degrees |
| 001 (positive pair) | 1/3 | 2/3 | 0.667 bit | 0 and 90 degrees |

So the connected cheapest motion is the quarter turn in both senses at once: the orbit
0011, and a turn of exactly 90 degrees per step in the sense of 7b (the current reading
gives no information about the next).

**The full chain (each item native to the frame; least turns and balance are still choices, see Limits):**
least enacted F18 turns + a balanced reading + a reading that is not forced + actors that
all interact => the quarter turn 0011, T(a, b) = (b, 1 + a), with 4 predictive states.
B14's two supplied premises (least predictive memory; persistence) are both replaced.

**Limits.** It is a least-cost statement. Balance and non-forcing alone do not give
persistence: 001011 (period 6) is balanced and not forced and has a run of length 1. The
four conditions are native to the frame, but they are still choices: "least turns" is a
selection principle, and "balanced" excludes the cheaper biased motion 001. Whether the start
forces those two is the next layer of the same question.

### 8c. Balance derived; least turns is the algorithm's minimality step (`least_and_balance.py`)

**Balance from F16.** In 8b "not forced" was the weak, global form: the record "this
reading" does not cover the query "next reading" somewhere (F15). F16 judges force fibre by
fibre. In that form the requirement is:

    every attained value of the current reading leaves the next reading Undetermined.

**Theorem (proved by exhaustion over all 21 word types; every dimension).** With one or two
turns no reading meets it (01: each value forces the flip; 001: the reading 1 forces a 0).
With three turns it leaves exactly 0011 and 000111, and both are balanced and persistent.
So balance is not a separate premise: it comes out of the fibre-wise force judgment at the
least cost.

**Least turns.** The 18 December statement of the algorithm (`Grand150/src/28`, near line
10700, in the folder marked not authoritative; the memory of this repository records it as
the statement that held after checks) has as step 5: "Derive the least additional
distinction that separates them." Read with the record's own cost unit (enacted turns, B02):
start from no motion, where the requirement fails; add the least number of turns that meets
it. That is "least turns". So it is the algorithm's own minimality step, not an outside
principle. (This identification is my reading.)

**It does real work (checked: all 64 comparison patterns of four independent actors, in
GF(2)^8, every dimension).** Without the minimality step, four-turn words that meet the
fibre-wise requirement also give

| four actors | readings |
|---|---|
| connected, 3 positive comparisons | 00011, 00111, 000111 |
| connected, 4 | 0011, 00011, 00111, 000111 |
| connected, 5 | 0011, 000111 |
| connected, 6 (all pairs) | 00011, 00111 |

00011 and 00111 (period 5) are not balanced. So at four turns balance fails, and only
minimality excludes these readings.

**The chain now.** Obelisk algorithm step 5 (least added turns) + F16 fibre by fibre (every
current reading leaves the next Undetermined) + actors that all interact => the quarter
turn 0011, T(a, b) = (b, 1 + a). Balance, persistence and least memory are all derived, once
step 5 is declared as least turns (see 14c).

**What is left: connectedness.** At three turns the requirement is also met by 000111 (a
positive pair plus a silent actor). The sixth turn and the quarter turn are equal on every
derived criterion so far except the actors' comparison graph. B14's principle (least
memory: 4 against 6 states) would also separate them, but that is the supplied principle
this work replaces.

### 8d. Connectedness derived: the minimality step applied twice (`connectedness.py`)

The fibre-wise requirement of 8c creates a collision: two moments with the same current
reading and different next readings. The algorithm's next move is step 5: derive the least
additional distinction that separates them. Measured in readings: the least number of past
readings that, with the current one, force the next.

**Theorem (proved).** A periodic binary reading meets the fibre-wise requirement and is
resolved by one added reading exactly when it is 0011.
Proof: if the last two readings force the next, there are at most 4 states (00, 01, 10,
11), so the period is at most 4. The non-constant readings of period at most 4 are 01,
001, 011, 0001, 0111 and 0011. In all but 0011 some current value forces the next one
(01: both values; the others: the value that occurs once). Only 0011 is left.
(Checked over all 8,798 primitive readings with period up to 16: the only one.)

**Consequence.** This holds for any word, at any number of turns. Then:
- 0011 needs at least three turns (8b, 8c), so the first application of step 5 (least
  enacted turns) gives exactly three;
- at three turns, 0011 is produced exactly by actors that all interact (section 8).
So connectedness is not a premise. It follows, once step 5 is declared (14c).

**At three turns (all comparison patterns):**

| actors | reading | added readings to resolve | states | U | turn per step |
|---|---|---|---|---|---|
| connected (chain or triangle) | 0011 | 1 | 4 | 1 | 90 degrees |
| one positive pair + a silent actor | 000111 | 2 | 6 | 8/9 | 70.5, 109.5 degrees |

Without the second minimality the readings that meet the requirement grow fast with the
window: 1 at window 2 (0011), 11 at window 3, 152 at window 4, 1,208 at window 5.

**The full chain, derived from the frame once step 5 is declared (14c); periodic readings of
finite words only (11b; lifted in 14l for the readings step); the answer side only, not
permission (14d):**
F16 judged fibre by fibre (every current reading leaves the next Undetermined) + the
algorithm's step 5 (least additional distinction), applied to resolving the collision and
to enacting the motion => the reading 0011, three F18 turns, actors that all interact, the
quarter turn T(a, b) = (b, 1 + a) with 4 states and a turn of exactly 90 degrees per step.
Balance, persistence, least turns and connectedness all come out.

**How this relates to B14.** The second application of step 5 is B14's "least predictive
memory" (window 2 is 4 states). What changes is its status: it is the same minimality step
the algorithm already uses, applied at the stage of resolving a collision, not a separate
principle; and with it the other premises (persistence, balance, least turns,
connectedness) are consequences. The identification of step 5 with "least turns" and with
"least window" is my reading of the 18 December statement, which is in the folder marked
not authoritative.

## 9. The Fork session, and its 9:57 AM request picked up

Ledger: `FORK-LEDGER.md`. Replays: `fork_replay.py`. Bridges: `fork_bridges.py`.

Fork (T04) is the foundation Beal built on: its 12:19 AM report sets force inside the
architecture, its 6:48 AM report is where the frame 1 = d^2 + V + U and the compression
defect D = L*L appear, and its 7:29 AM report has the operator quarter turn and the
selector law. It ends at 9:57 AM with a request that has no visible answer: read the other
threads (Beal among them) and find the bridges, using the Obelisk algorithm.

**Replayed exactly** (27 of 44 ledger entries; settings from the record and its supplements):
the network theorem's whole census (254,253 configurations, 163,281 with one result; the
boundary condition agrees with exploring every order); the fusion theorem (XOR forced, 192
cases); the descent census 28,520 / 23,520 / 13,496 of all 65,536 functions; the one-crossing
bound 0.0928819774 bits; the crossing T_a T_x = T_c T_a = T_x T_c for all 2,142 positive
pairs; the incidence identity; the ring
matrices D*D = I + G, DG = GD = D, D^2 = T(I + G) for n = 2 to 6; the signed loop (ten +I,
six -I); the holonomy law for every turn in dimensions 2, 4, 6; the transfer counts 6,561 and
2,384; the 192 of 19,683 rectangle tables; the descent law for invisible variations; the
cubic higher-order effect; the rim thresholds 26 and 51; the visible-mark identity; the
selector law's example; 70 balanced and 16 affine functions.

**The bridges (checked here):**

1. **Rigidity is one statement.** Fork F11: at s = w(m-1) every optimum exposes a fixed
   subset of the original decisions. Beal B09: a rank-r parity record on l blocks costs
   l(m-1), least exactly when l = r. These are the same condition: least cost holds exactly
   when the record is a coordinate subspace (checked on all 283,566 records of up to three
   rows on up to six blocks). Fork's E = k - w at s = w(m-1) is Beal's cost w(m-1).
2. **The quarter turn is one object.** Fork F10's operator condition (JT)^2 = -I and Beal
   B14's reading 0011 coincide: 0011 has a one-step angle of exactly 90 degrees (7b), and
   it is the reading that F16 and the minimality step force (8d). The 90-degree angle uses
   the amplitude reading of section 7, which is supplied structure (ROOTS.md), and 0011 is
   the answer side only (14d).
3. **Forced interaction is zero erasure.** Fork F07: a balanced joint law is a mixture of
   reversible pairings, and the wiring is deterministic iff the pairing is unique. Section
   7g: what a tick erases is the spread over the hidden pairing. So "unique pairing" and
   "nothing erased" are the same condition, and both are compatible with maximal marginal
   entropy (checked: n = 52 and 12, error below 1e-15).
4. **Minimal memory is the predictive record.** Fork F05's V / K_f and the B14 register:
   the four register states have four distinct futures (K_f = 0), the 4 states of 8d.

**P vs NP (what the joined records say, nothing more).** A polynomial-time general force
judgment would decide SAT (Fork F0069), and P = NP iff some prefix of polynomially bounded
tests leaves zero worst-case pair entropy (the entropy-chain note): a characterization.
In the declared independent-selector model the cost and entropy laws are exact and
unconditional (Fork F11, Beal B09); carrying them to arbitrary circuits needs a lower
bound that neither record has. No separation is claimed.

### 9b. Why the unique turn occurs (`fork_occurrence.py`)

**Fork's open question** (supplement 0130, 1:37 AM): for a function f, the answer-preserving
turns that move the memory V / K_f are often unique, but "why a uniquely determined
nontrivial transformation must actually occur" was left open; the experiment dispatched the
turn from outside.

**Conditions on a step g** (a word of F18 turns):
1. it keeps the answer: f o g = f (F15, the required query survives);
2. it erases nothing: by 7g, a step mixed over a hidden actor erases exactly the spread
   over that actor, so erasing nothing means one determined step, not a gamble;
3. it enacts something: g is not the identity on the memory V / K_f;
4. minimality (the algorithm's step 5): the least number of turns.

**Census over all 65,536 functions on GF(2)^4 and all words of turns (exact):**

| least cost | functions | one memory move | several moves |
|---|---|---|---|
| 1 turn | 37,016 | 23,520 | 13,496 |
| 2 turns | 14,088 | 13,050 | 1,038 |
| 3 turns | 2,880 | 2,880 | 0 |
| none at any cost | 11,552 | | |

(The 1-turn row is the record's census, 23,520 / 13,496; the record counted single turns
only, so its 28,520 "no qualifying turn" split into 14,088 at two turns, 2,880 at three and
11,552 with none at all.)

**Result.**
- **Determined, and certain.** For 39,450 functions the four conditions leave exactly one
  move. It is then not dispatched from outside: it is the only step that keeps the answer,
  erases nothing and enacts something at the least cost. It occurs with certainty, not by
  chance: a hidden mixture of "neutral" and the move erases at least 0.42 of a direction
  (30 functions checked), a pure step erases nothing.
- **Frozen.** For 11,552 functions no step keeps the answer and moves the memory: any change
  of memory changes the answer.
- **Ties.** For 14,534 functions several least-cost moves remain, and they move the same
  number of memory states with the same order. In 5,134 of them the moves are exchanged by
  symmetries of the answer's partition (f o h = f or 1 - f); then no criterion built from the
  frame can pick one (any such criterion is invariant under those symmetries), so the move
  needs one added choice, and by 7g that choice is either recorded or erased. In the other
  9,400 the moves are not exchanged by symmetry. Example: for f = "the single case p", the
  turn by p itself is one kind and the six turns by actors silent to p are another. A finer
  criterion might decide these; none is proposed here.

**What this does and does not derive.** It derives *which* move occurs and that it occurs
with certainty, from the frame and the minimality step, for 39,450 of 65,536 functions.
Supplied: the cost model (enacted turns, F12's C). "Certain" uses 7g's hidden-actor average
(not rooted, ROOTS.md) and was checked on 30 functions.
It does not derive *whether* anything occurs: without condition 3, minimality picks the
neutral step (zero turns, answer kept, nothing erased). Condition 3 is the same premise as
8c's requirement in the Beal derivation ("each step adds a distinction"). So Fork's open
question and Beal's reduce to one premise: why a step must add a distinction at all.

## 10. Why a step must add a distinction (`step_adds_distinction.py`)

The premise shared by Beal (8c) and Fork (9b): each step adds a distinction. It splits into
three statements, each with a one-line proof. Claims 2 and 3 are checked over every comparison
form on GF(2)^n for n = 2 to 5 (1,098 forms, degenerate ones included), every profile and
every actor; claim 1 on the B05 process at m = 2 only. Claim 1 is narrowed in 14c: "changes
nothing" means nothing in the F22 state class.

**1. A step that adds no distinction is not a step (F22).** A state is a trace up to "same
response to every future" (F21, F22). An action that leaves the class unchanged is the
identity on states: no reading and no later turns can tell it from not acting (checked on
the B05 process). So "each step adds a distinction" is not an assumption about steps; it is
what a step is once states have emerged.

**2. Everything that is something can be changed, and its own former value sees the
change.** T_y(x) = x + B(y, x) y, so the reading by x's old value gives

    B(x, T_y x) = B(x, x) + B(y, x) B(x, y) = B(y, x).

Self-silence (B(x, x) = 0) makes the old value read 0; the reading flips to 1 exactly when
the turn changes x. And non-degeneracy (F8), which is the identity of indiscernibles
(distinct profiles have distinct comparison rows), gives every nonzero profile a positive
partner y, so a changing step exists for every profile that is not nothing.

**3. What no step can change is indiscernible from nothing.** T_y x = x for every y exactly
when B(., x) = 0, that is, when x is in the radical: no reading tells x from 0. In a
non-degenerate frame only 0 is unchangeable.

**And it does not run out.** After a changing step the new profile x + y again has a positive
partner (B(y, x + y) = B(y, x) = 1), so a changing step is always available again
("repeat after composition", step 6).

**Frozen only relative to a requirement.** Fork's 11,552 frozen functions (9b) are not frozen
in the frame: every nonzero profile still has changing turns. They are frozen because every
move of their memory changes the required answer. Stasis is a property of a requirement, not
of what there is.

**Together.** In the frame there is no step that adds nothing (1); everything discernible
can be changed and registers its own change (2); what cannot be changed is not there (3).
So the frame does not need "each step adds a distinction" as a premise: it follows from F22,
self-silence and the identity of indiscernibles. Being discernible and being changeable are
the same condition.

**What is still not derived: that a step happens at all.** The frame now forces what a step
is, that one is always available to everything that is something, and (8 to 9b) which step
it is. It does not force the trace to extend: an encounter occurring is not derived from the
comparisons. (Settled in sections 11 and 11b: the F2 reading, reading I, and no priority in
the bare frame.)

## 11. Why a step happens at all, and why a next one does (`continuation.py`)

**What was already settled** (`deep-pass-20261222/open-questions/WHY-A-STEP.md`, branch
`claude/modest-ramanujan-xt1cwm`, 24 December). Nothing static forces a step: the frozen
world (nothing performed) has the same comparison table as the full one. Billy adopted the
reading (since 28 December a named ingredient, reading W; section 38) of F2's witnessed positivity as "a distinction has been witnessed": at least one
comparison with outcome 1 was actually performed. That gives the first step, and with the
comparison symmetries in a finite space every positive comparison is performed (6 ordered
pairs at N = 4, 120 at N = 16), as a set, and then nothing more. Left open there: whether
the traces F21 makes count as new items, which would force more.

**The stopped-world test** (the dual of that note's frozen-world test). Anything that forces
a next step must be false in the stopped world: every positive comparison performed once,
then nothing.

**Two readings of a performed trace.** D1: there is one kind of expression, the query.
F21: a trace defines a query. F13: a query's profile is its meaning, its derivation is its
trace, and the semantics must not silently rewrite a derivation into its profile.
- **E (extensional):** an item is its meaning; a trace is the item that has its profile.
- **I (intensional):** an item is a derivation; a trace is a new item with an old meaning,
  compared through its profile (F8).

**Result (proved; checked at N = 4 and N = 16).**
- Under E the stopped world passes: every trace profile is an existing item and every item
  has been distinguished. Nothing forces a next step.
- Under I the stopped world fails, given the symmetry premise below (11b: in the bare frame it
  rests on two premises, P1 and P2, see 14m; without them the stopped world is consistent). A
  trace item and the
  base item with its profile have the same comparison row, so swapping them is a symmetry
  of the comparison table (checked for every trace item). The base item takes part in a
  performed positive comparison; by the symmetry premise WHY-A-STEP already uses, so does
  the trace item (24 new comparisons forced at N = 4, 1,920 at N = 16, touching every trace
  item). Those comparisons involve the trace, so they come after it: they are next steps.
  Each makes a new trace item, and the same argument applies again.
- So there is no last step: every performed step forces a later one (proved for every carrier
  in Lean, 14j). Rounds grow (with
  symmetric closure 12, 24, 48 at N = 4; 960, 7,680, 61,440 at N = 16). Every new trace has
  a nonzero profile with a positive partner, so the chain never stalls (section 10). (The 24
  and 1,920 count comparisons forced by the swaps; the 12, 960 count those the first round's
  trace items add under symmetric closure. Both are in `continuation.out`.)

**Proof in three lines.** (1) A performed comparison of x against y (x and y distinct, since
it is positive) has trace profile x + y, not 0. (2) Under I that trace and the item x + y have
equal comparison rows, so exchanging them preserves every comparison. (3) The item x + y is
in a performed positive comparison, so by symmetry the trace is too, and that comparison
needs the trace to exist first.

**My position.** Reading I is the one the register points to: D1 makes every expression a
query, F21 makes a trace a query, and F13 keeps a derivation distinct from its meaning in
the semantics ("no silent rewriting"; "traces are defined on derivations"). It is also
invariants 13 and 14 of the foundations (section 12). Under it,
Billy's F2 reading plus the symmetry premise already in use give not only a first step but
an unending sequence of steps, ordered by which trace each one needs.

**Decision (Billy, 2026-12-24, in this session): "Adopt reading I".** A performed trace is a
new item: a derivation, with the profile of the item it equals in meaning, compared through
that profile. With F2 read as witnessed and the comparison symmetries, every performed step
now forces a later step, and there is no last step. The register files in the collection are
not edited; this is recorded here.

**Limits.**
- It is a reading, like the F2 decision, not a derivation from the comparisons alone. In the
  register it is invariants 13 and 14 applied to F21's trace (section 12).
- Under I, the identity of indiscernibles holds for meanings (profiles), not for items: two
  items with one profile differ only by derivation. That is F13's separation; section 10's
  "discernible = changeable" is a statement about meanings.
- The order of steps is the order of what each step needs: a trace's comparisons come after
  the trace. There is no clock in the frame, and none is missing.

### 11b. Correction from the Drive syntheses of 23 December

Three syntheses in Billy's Drive folder `obelisk` (23 December, read on 24 December; copies in
`5-conversations/20261223-drive-recovery-syntheses/`) qualify sections 11 and 12:
- `CROSSINGS-CONTINUITY-AND-ADMISSION.md`, section 1: "The crossing law itself produces a
  future distinction, but does not select a new act." A crossing "opens a later request that
  was not readable from immediate permissions. It does not choose the request or create a new
  independent variable."
- The same file, section 5: "A derived profile is not self-admitting." "A roster supplied by
  the compiler is not a derivation of enlistment."
- `OVERLAP-ORDER-RECIPROCITY-AND-COMPOSITION.md`, section 5: "The actual mathematical route is
  more specific than saying that positivity automatically creates a second entity. Singleton
  and inert two-state countermodels defeat that implication."

**What this changes.**
- Section 12 said the crossing "puts the trace to work as a new factor". That is too strong.
  The crossing makes the trace available as an actor (a future distinction). It does not
  perform any act with it.
- In section 11 the trace item does not admit itself. The later step is forced only by the
  premise taken from WHY-A-STEP.md: what is performed respects the comparison symmetries.
  Remove that premise and the stopped world is consistent under reading I too.
- That premise is one of three options in the register's own rule: "If symmetry defeats
  individual choice, retain the invariant set, use an authorized priority or record an
  unresolved conflict" (Blueprint, "Derive a policy before optimizing it"). Continuation is
  forced only on the first option. With an authorized priority, or a recorded conflict,
  nothing here forces a next step.
- **Settled for the bare frame (Billy, 24 December)** [superseded: the condition was not met,
  and on 28 December Billy said "there are no adopted laws"; section 38]. Billy adopted "in the bare frame there
  is no priority" on the condition that it be grounded in the framework and .obl. The other
  session grounded it: `deep-pass-20261222/open-questions/SYMMETRY-PREMISE.md` and
  `tools/bare_law_check.py`, branch `claude/modest-ramanujan-xt1cwm`; rerun here, all pass at
  N = 4 and 16. **Corrected in 14m:** the deep pass's second audit showed that the grounding
  needs two premises, P1 and P2; it is not a theorem of the grammar alone.
  - D3's grammar has no names or constants, so a law about the pair (u, v) has only four
    leaves. Self-silence and symmetry reduce them to 0 and the comparison.
  - So the only laws are "perform nothing" and "perform every positive comparison". F2 read as
    witnessed leaves the second.
  - A priority needs a third anchor, and in .obl singling out lives in a `case` or `model`
    scope, which F12 calls a formulation.
  - So in the bare frame only the first option is open, and every step forces a later one.
    A stop belongs to a formulation.

**Scope of 8d** (`WITNESS-TO-AUTONOMY-AND-COST.md`, section 3): "The four-state 0011 result
concerns a minimum predictable periodic schedule under its persistence/coverage assumptions.
The oscillator shows why an unrestricted sequence of future offsets may instead force
infinitely many classes." The native B14 chain holds for periodic readings of finite words
only. (Lifted in 14l: the readings step holds for every binary reading that meets the two
force conditions. The oscillator does not meet the one-added-reading condition.)

## 12. Rooted in the primitives and the invariant (`ROOTS.md`, `rooted/`)

Parts of sections 8, 10 and 11 are now also written as native `.obl` programs from ports,
`compare`, `other` and `turn` (`rooted/`): 8d and the section 8 word orders, claims 2 and 3 of
section 10, and the trace pattern of section 11. 8b, 8c, claim 1 of section 10 and the
stopped-world test of section 11 are checked in Python only (ROOTS.md). The reader used, `rooted/obl_native.py`, agrees with the
obelisk-lang engine's own output on 111 of 111 judgments over the 17 native programs in the
collection that carry it.

**Reading I is invariants 13 and 14.** "Equal behavior alone cannot merge distinct
participants" (13) and "A correction creates a new accountable occurrence" (14), applied to
F21's trace, give section 11's reading. The central invariant (F19 crossing) makes the trace
`turn(a,x)` available as an actor (`rooted/Crossing.obl`); it does not perform an act with it
(11b).

**"A step adds a distinction" is the boundary of reducibility.** A displacement that no
response sees (in K_g) is erased by the optimal record (`Otherness-Invariant`); for the
comparison response that set is the radical (`rooted/Silent.obl`).

**The B14 chain (8 to 8d) is native.** Only 0011 meets F16 fibre by fibre with one added
reading (`rooted/Reading_*.obl`). Of the 21 word types of at most three turns, only the four
with independent, connected actors have order 4 (`rooted/Orders.obl`, 149 judgments), and
each makes 0011 (`rooted/Witness_*.obl`).

`ROOTS.md` lists, for every section, what it rests on and what it supplies. Sections 1 to 7
are mathematics on top of the frame, with supplied structure (a measure, a moment record,
amplitudes); they are not consequences of the primitives.

## 13. B05 without a measure: the invariant set (`b05_invariant_set.py`)

Sections 3 to 5 use a uniform random actor, and that measure is supplied. The register says
what to do when no actor can be singled out: "If symmetry defeats individual choice, retain
the invariant set" (Blueprint, "Derive a policy before optimizing it"). It also says
"Multiplicity, probability and relative phase demand richer data" (Blueprint, force section).
The turns act transitively, so no actor is singled out. The native object is therefore the
set of states that some sequence of actors reaches, judged by F16, not a law on that set.

**Theorem.** W_0 = R (the retained half), W_{t+1} = T_v(W_t), J = dim(W meet R).
- After t turns, J >= m - t is forced (F16: every reachable state meets it).
- Every value from m - t to m is reachable (with every actor: s partner turns give m - s, and
  the zero actor adds identity steps). From t = m on, nothing about J is forced.

Proof:
- *J drops by at most 1 per turn.* T_v W and W share W meet v-perp, which has dimension at
  least m - 1. So the part of R kept by W loses at most one dimension.
- *The bound is reached.* Turning by the partner f_i of a retained anchor e_i sends e_i to
  e_i + f_i and fixes the other e_j. So t such turns give J = m - t.

**Checked from the turn** (m = 1, 2, 3, all actor sequences):
- At t = m, all 3, 15 and 135 reachable subspaces occur (every Lagrangian of the space).
- With only actors that change W (section 10: a step that changes nothing is not a step),
  the first step forces J = m - 1 exactly. From t = m on, every J is again possible.

**What this changes.**
- In the native form, the budget at which every overlap becomes possible is m turns.
- B05's 2m (sections 3, 4) is the budget at which a mixture of stopping counts matches the
  stationary law. That is a statement about weights, and it holds only with the supplied
  uniform measure.
- So sections 3 to 5 are results about one chosen measure. The forced content, without any
  measure, is the bound J >= m - t and its attainment.

## 14. The turn derived, and what the 23 December syntheses add

Sources: the 13 syntheses of 23 December in Billy's Drive folder `obelisk`, now copied byte for
byte into `5-conversations/20261223-drive-recovery-syntheses/`. Every quote below is checked word
for word against those copies by `check_drive_quotes.py` (17 of 17).

### 14a. F18 follows from the comparison, the witness and symmetry (`turn_derived.py`)

`MULTI-CUT-COMPLEXITY-AND-ADMISSION.md`, section 4: "impose both no-new-witness outside
span(q,x) and preservation of positive comparisons on deterministic indexed map F_q. Exactly
F_q(x)=x+e(q)B(x,q)q follows, and e(q) is free. Global equivariance plus one observed change
forces all turns; the idle rule remains admissible without motion."

**Replayed here** (n = 2 and 4, every actor, every map). The conditions:
- (i) F_q(x) lies in span(q, x);
- (ii) positive comparisons stay positive;
- (iii) neither stays neither (F6).

These leave exactly two maps per actor, the identity and the turn. That gives 8 and 32,768
menus, the source's counts. Without (iii) there are four: zero has no positive comparison to
preserve, so it may be sent to q.

The comparison symmetries are transitive on actors, so a menu that respects them is all-idle
or all-turn.

**The join.**
- "One observed change" is Billy's reading of F2: a distinction has been witnessed.
- "Global equivariance" is the Blueprint's first option when symmetry defeats choice: retain
  the invariant set.
- So F2 read as witnessed, F8 and that rule give F18 for every actor. The turn is not a
  separate primitive (checked at n = 2 and 4; in the bare frame the rule is not needed, 14e;
  14g replaces kept comparisons by erase nothing). Notation: n is the dimension, N = 2^n the
  number of profiles.
- The idle rule is section 10's step that changes nothing: admissible, but not a step in the
  F22 sense.

### 14b. What reading I adds beyond the profile is one bit (my reading)

`GAMMA-FROM-RETENTION-TO-SELECTION.md`, section 2. With a turn, "arbitrary port effect on full
memory, silence as identity, and full F19 crossing equality, all positive paths with the same
endpoints have equal effects ... Retain endpoint and one first-activity bit."

So in that model a trace item differs from the item with its profile by one bit: whether a
positive comparison has acted. That is the bit Billy's F2 reading asks for. Reading I, under
full F19, keeps the derivation's identity, but its effect beyond the endpoint is that one bit.
The join is mine. The source's conditions (port effects on full memory, silence as identity)
are part of it.

### 14c. Qualifications

- **Continuation is a premise.** `HOW-THE-BREAKTHROUGHS-BECAME-POSSIBLE.md`, section 1, on a
  message of 17 December: "future continuation is an additional premise: bare otherness does
  not itself supply evolution." This agrees with 11b.
- **"Changes nothing" must name what is unchanged.** The same file, section 4: "Silent
  crossing and refusal differ: position may change without new knowledge, whereas refusal does
  not enact the interaction." Section 10, claim 1, is about the F22 state class. A silent F19
  crossing swaps the ordered slots (Blueprint, F19 paragraph). That changes position without
  changing any profile.
- **Step 5 fixes what is added, not who adds it.** The same file, section 4, on Boundary.lean:
  r is sufficient iff r = q XOR c; "This forces what new distinction must be acquired, not
  which participant supplies it." In 8d the added reading is fixed up to complement; which
  actor supplies it is not.
- **Step 5 is a declared criterion.** `GAMMA`, section 5: "selection follows only after
  declaring the criterion." The B14 chain holds once step 5 is declared as least turns and
  least window, as 8c and 8d say.

### 14d. The quarter turn appears independently, with a second cost

`FIVE-CONTACT-TO-CONTEXTUAL-REUSE.md`, section 4 (context-1220, `Cycle.md`, 20 December): in
the 48 mixed-parity triple sector, "consecutive answers transform (a,b)→(b,¬a). Four
successful-contact futures suffice, but named-edge permission takes six." That is B14's
T(a, b) = (b, 1 + a) with 4 states, in a different model. The same source adds a second
measure: "Named-edge permissions require 2n states, not four."

So 4 is the cost of predicting answers, not of predicting which act is permitted. B14's 0011
is the answer side only.

### 14e. The turn and "perform every positive comparison" are one law of the grammar (`turn_from_grammar.py`)

14a used "global equivariance" as a premise. In the bare frame it is not needed: the closed
grammar does the work, as in 11b.

- Let actor q update target x by adding q or not: x + e(q, x) q. F7: fusion is the only way
  to combine.
- e is a law about the pair (q, x) that singles out nothing else, so its leaves are anchored
  at q and x only. By the argument of `SYMMETRY-PREMISE.md`:
  - without the constant 1, e is 0 or B(q, x);
  - with it, e is 0, 1, B(q, x) or 1 + B(q, x).
- Only 0 and B(q, x) keep every positive comparison (the MULTI-CUT condition). e = 1 and
  e = 1 + B break it.
- So the update is idle, or x + B(q, x) q, which is F18.
- F2 read as witnessed (one observed change) leaves the turn, the same law for every actor.
- Checked at N = 4 and 16.

**The join.**
- The turn is "perform every positive comparison" read as an update. Its coefficient is the
  comparison itself.
- So three things are one theorem of the closed grammar plus Billy's F2 reading, for laws
  that use only the pair's anchors (P2) and read profiles only (P1); see 14m:
  - the law of what is performed (11b);
  - the law of how a target changes (14a);
  - no priority among actors (no actor is singled out).
- The steps that never stop (11, 11b) are turns. A stop or a priority needs a formulation.

**Limits.**
- The form "x plus some multiple of q" is taken from F7. Section 4 of MULTI-CUT derives it
  from "no new witness outside span(q,x)" with zero kept fixed (14a).
- The law decides each pair from that pair alone. A law that looks at the whole state would
  need a binder, which D3 excludes.

### 14f. The update form from the grammar too (`update_from_grammar.py`)

14e took "x plus a multiple of q" from F7. That form also comes from the grammar.

- An update of x by q that singles out nothing else is a profile built with `other` from the
  two anchored leaves, x and q.
- Each leaf enters with a coefficient that is a law about the pair. There are four:
  - absent;
  - present;
  - present when q and x compare positively (`change` with the comparison);
  - present otherwise (`other` of the leaf with that).
- None of these needs a constant leaf, so there are 16 updates.

**Checked at N = 4, 16 and 64.**
- From N = 16 on, exactly two keep every positive comparison: the identity and the turn.
- At N = 4 (one charge plane) two more keep them. Both send neither to q. Keeping neither as
  neither (F6) removes them.
- F2 read as witnessed then leaves the turn (14e).

**So the turn rests only on these:**
- F2 read as witnessed;
- F3, D3 and F8: anchored leaves, the closed grammar, comparisons extended to profiles;
- kept positive comparisons;
- F6, needed only on a single charge plane.

Not on F7 as an input, and not on symmetry as an outside premise. Proved here for N up to 64
by enumeration, not for every dimension.

### 14g. Kept comparisons follow from "erase nothing" (`update_no_erasure.py`)

14f assumed that the update keeps every positive comparison. That premise can be replaced by
two register items:

- **erase nothing:** the update merges no two profiles. This is F15 with the whole profile as
  the required target, and invariant 5 of the foundations ("Never erase a distinction required
  by the declared target");
- **neither stays neither** (F6).

**Checked at N = 4, 16 and 64** over the same 16 grammar-built updates:
- Exactly four are one-to-one: the identity, the turn, x + q, and x + q when q and x are
  silent.
- The last two send neither to q, which creates a witness for the zero profile. F6 removes
  them.
- The two left, the identity and the turn, both keep every positive comparison. So kept
  comparisons come out; they are not put in.

**So F18 rests on:**
- F2 read as witnessed;
- the closed grammar with anchored leaves and comparisons on profiles (D3, F3, F8);
- erase nothing (F15, invariant 5);
- neither stays neither (F6).

All four are register items. F2's witness then picks the turn over the identity. Comparison
preservation (F18's own law, `B(T_a x, T_a y) = B(x, y)`) is then a consequence. Proved for
N up to 64 by enumeration, not for every dimension.

### 14h. The turn, proved for every space, in agreement with the earlier proofs (`lean/`)

**Three earlier proofs already classify the turn.** Each has different premises, and all give
"identity or turn":
- **Foundations, section 16** ("F18 · Conditional theorem"), from full comparison
  preservation plus symmetry under every comparison-preserving involution fixing the actor:
  "the possibilities on the separated space reduce to: 1. Identity. 2. The actor's turn."
- **`obl-a1-a2-derivation/Boundary.lean`, `rigidity`**. For an update that adds the actor or
  not, keeping every comparison holds iff it is never applied or applied exactly on positive
  comparisons, given a visible actor. Rerun here with Lean 4.37.1: it depends only on
  `propext`, as its log says (`lean/check.log`).
- **The admissible-operations classification** (MULTI-CUT, section 4; 14a), from "no new
  witness" plus kept positive comparisons.

**What this folder adds: 14g for every space** (`lean/UpdateForm.lean`, checked with Lean
4.37.1, only `propext`).
- A grammar-built update takes x and q with coefficients that depend on x only through the
  comparison B(q, x). The leaves reduce to 0 and the comparison (D3, F3, F2).
- If the update merges no two profiles and keeps neither, it is the identity or the turn.
- The proof:
  - the coefficient of x must be 1 on silent targets, else 0 and q collide;
  - it must be 1 on positive targets, else z and z + q collide;
  - keeping neither makes the coefficient of q zero on silent targets.
- The enumeration up to N = 64 (14g) agrees.

**The join.** The register's own proofs and this one reach the turn from four sets of
premises:
- symmetry (Foundations);
- the add-or-not form (Boundary);
- no new witness (MULTI-CUT);
- the closed grammar with erase nothing and F6 (here).

The last uses only register items and Billy's F2 reading. So F18 is a theorem of the frame,
not a primitive, with a machine-checked proof for every space, given the two-leaf update form
(audit, 14u: in Lean the form is assumed; 14f checks it only up to N = 64).

### 14i. The grammar step and no priority, in Lean; the whole turn assembled (`lean/PairLaw.lean`)

14h left one step in words: that a law about a pair, built in the closed grammar, reduces to
"nothing" or the comparison. It is now proved for every carrier.

It uses the register kernel's own definitions of symmetry and self-silence (`Sym`,
`SilentDiag` in `fundamental-9d56c052/lean/Fundamental.lean`). The laws use only the four
anchored leaves, `other` and `change`, plus the constant 1 when it is supplied.

**The theorems** (all checked with Lean 4.37.1; `lean/check.log`):
- **`law_shape`:** every law is `c XOR (d AND D(u,v))`, with c = 0 when no constant is used.
  So a law sees the pair only through its comparison.
- **`bare_laws`:** with no constant, a law is "nothing" or the comparison itself. This is the
  grammar half of `SYMMETRY-PREMISE.md`, now general, not only checked at N = 4 and 16.
- **`witnessed_performs_every_positive`:** if a law selects one positive pair (F2 read as
  witnessed), it selects every positive pair. This classifies the pair-anchored laws; that a
  law uses only the pair's anchors is itself the no-priority premise (P2, 14m).
- **`turn_from_grammar`:** an update whose two coefficients are such laws, which merges no two
  profiles and keeps neither, is the identity or the turn. This joins `law_shape` with 14h, so
  the turn follows in one checked chain, given the two-leaf update form (assumed in Lean,
  checked to N = 64 in 14f; 14u), from:
  - F2 (symmetry, self-silence, a visible actor);
  - D3 and F3 (the closed grammar with anchored leaves);
  - erase nothing (F15);
  - neither stays neither (F6).

**Axioms.**
- These use `propext` and `Classical.choice`, both standard; there is no `sorry`.
- `UpdateForm.lean` and the earlier `Boundary.rigidity` use only `propext`.
- The extra axiom here likely comes from how Lean compiles the recursive law definition; the
  argument itself is a case analysis.

**What is now machine-checked, end to end.** From F2 and the closed grammar:
- what is performed is every positive comparison (given P1 and P2, 14m);
- how a target changes is the turn.

Both are theorems for every carrier. Still outside Lean: reading I (Billy's decision; in the
register, invariants 13 and 14) and the step from it to "no last step", which rests on 11b's
argument, checked at N = 4 and 16.

### 14j. No last step, in Lean (`lean/PairLaw.lean`)

Section 11's argument, checked so far at N = 4 and 16, is now proved for every carrier. It builds
on 14i. The setting:
- items carry profiles, and every profile has an item;
- what is performed is decided by a grammar law read through profiles (D1, F3; reading I: trace
  items are items, compared through their profiles);
- performing i against j makes a trace item with profile `prof i + prof j`;
- the space is nondegenerate (F8: every nonzero profile has a positive partner).

**The theorems:**
- **`no_last_step`:** every performed step has a later performed step that uses its trace.
  - If the pair was positive, its trace profile is not zero: equal profiles compare silently,
    by self-silence. So it has a positive partner, and the law performs that pair: no priority,
    14i.
  - If the pair was silent, the law performs silent pairs, and the trace compared with itself
    is one.
- **`endless_chain`:** from one witnessed comparison (F2 read as witnessed) there is an endless
  chain of performed steps, each using the trace of the one before.
- **`endless_chain_of_new_steps`:** read reading I as F13 gives it, a trace being a derivation
  one step deeper than what it was made from. Then no two steps of the chain use the same trace
  item: every step is new.

Under reading E (a trace is the existing item with its profile), no such depth can exist: the
trace of the zero profile with itself would be deeper than itself. The chain then only revisits
old comparisons, which F22 does not count as new steps. So the depth hypothesis is exactly where
reading I does its work.

Axioms: `no_last_step` and `endless_chain` use `propext` and `Classical.choice`;
`endless_chain_of_new_steps` also `Quot.sound` (from the arithmetic tactic); no `sorry`.

**What is now machine-checked from the start** (hypotheses listed in 14u). From F2 read as witnessed, the closed grammar,
reading I, erase nothing and F6:
- every positive comparison is performed (given P1 and P2, 14m);
- each performance produces the turned target as a new item (its profile is assumed in Lean as
  `htrace`; 14u);
- there is no last step, and every step is new (a new trace item; for bare laws each step also
  changes a profile; 14u).

Each is a theorem for every carrier, under the hypotheses listed in 14u. The register files are
unchanged.

### 14k. The readings theorem of 8d, in Lean (`lean/Readings.lean`)

The finite core of the B14 chain is proved by kernel evaluation (Lean 4.37.1; `lean/check.log`).
- **`only_0011`:** for every primitive period from 1 to 12, 8,190 lists, two tests are met only
  by the four rotations of 0011:
  - each value of the current reading leaves the next one free (F16 fibre by fibre);
  - the current and previous readings fix the next (F15 with one added reading).
- **`rotations_meet`:** those four rotations meet both tests.

Primitivity matters. Without it, 00110011 also passes: it is 0011 written twice. The Python
check of 8d counted primitive readings too.

For every period, the step is 8d's counting argument, still in prose. A reading fixed by its
last two values has at most four states, so its period is at most 4, and 1 to 4 is covered here.

### 14l. The quarter turn for every binary reading, in Lean (`lean/QuarterTurn.lean`)

14k checked 8d's readings up to period 12, and left the step to every period in prose. That step
is not needed. A stronger theorem holds for every binary reading, periodic or not, with the same
axiom as the earlier proofs (`propext` only).

**`quarter_turn_law`.** Let s be any binary sequence, with previous `s i`, current `s (i+1)` and
next `s (i+2)`. Suppose:
- the current and previous readings fix the next (F15, one added reading);
- every attained value of the current reading leaves the next one free (F16, fibre by fibre).

Then `s (i+2) = not s i` for every i. So the reading is 0011 up to rotation, and the step on
(previous, current) is the quarter turn T(a, b) = (b, 1 + a), B14's map.

**The proof.**
- For a fixed current value, different previous values give different next values.
- So next = previous XOR h(current), and all four (previous, current) states occur.
- Three choices of h are excluded:
  - h = 0 leaves only two states;
  - h = current keeps the sequence away from (0, 0) unless it starts there and stays;
  - h = not current does the same for (1, 1).
- Only h = 1 is left.

`q_covered` and `q_free` show that 0011 meets both conditions, so they are not contradictory.

**What this changes.**
- 8d holds for every binary reading, not only periodic readings of finite words. That removes
  the scope limit taken from `WITNESS-TO-AUTONOMY-AND-COST.md` (11b) for the answer side.
- The counting step and the period bound are no longer needed.
- The law is the one the 20 December study found in another model: "consecutive answers
  transform (a,b)→(b,¬a)" (14d).
- With 14e to 14j: from F2 read as witnessed, the closed grammar, erase nothing, F6 and the two
  force conditions, both the turn and the quarter turn are proved in Lean for every carrier and
  every reading.
- Still declared, not derived: step 5's choice of "one added reading" (14c).

### 14m. Correction: no priority and no last step rest on two premises, P1 and P2

The deep pass's second audit (`deep-pass-20261222/audit-20261225/E.jsonl`, finding E-01,
branch `claude/modest-ramanujan-xt1cwm`) applies to 11b, 14e, 14i and 14j. Their `STATE.md`
says of `witnessed_performs_every_positive`: it "is proved for laws that 'use only the four
anchored leaves'. That restriction is the no-priority premise (audit E-01), so it proves the
classification, not that there is no priority." That is right, and the same holds for
`no_last_step`.

**The two premises** (named as in `SYMMETRY-PREMISE.md`):
- **P1:** the law of what is performed reads meanings (profiles) only, not derivations. In
  `PairLaw.lean` this is reading the law at `prof i`, `prof j`.
- **P2:** the law uses no anchor beyond the pair it decides. In `PairLaw.lean` this is the type
  `Law` with its four leaves.

The grammar does not exclude a third anchor: F3 names leaves by any anchor, and F12 puts which
anchors are available in the formulation. Nor does it exclude a law that reads history: F21
makes a trace a query.

**What the earlier proofs settle** (`SYMMETRY-PREMISE.md`, last two sections, following Billy's
"follow the math and logic and all the theorems and proofs that have existed before you"):
- **Inside one action no premise is needed.** `Boundary.rigidity` holds for any selector: an
  add-or-not update that keeps every comparison is the identity or the turn. It was rerun here
  (`lean/check.log`).
- **Which item acts:** every earlier policy theorem assumes anonymity; none derives it.
- **What the policy reads:** the Echo and Seventh Participant theorems read the present state.
  The fork study and the Lean theorem `memorylessReturn` read history. Under history-reading
  anonymous selection, a stop is consistent. A trace item and the base item with its profile
  differ in history, as in the fork study.

**So, corrected:**
- **The turn.** `Boundary.rigidity` gives it with no premise on the selector, given the
  add-or-not form and kept comparisons. 14g and 14h give it from erase nothing and F6, but for
  coefficients that use the pair's anchors only (P2).
- **Every positive comparison performed** (11b, 14i): a theorem given P1 and P2, not without
  them.
- **No last step, every step new** (11, 14j): a theorem given P1, P2 and reading I. It is a
  consequence of one modelling class, anonymous present-state selection. It is not established
  by the frame. Under history-reading selection, a stop is consistent. A next step is then forced
  only by an added duty (the deep pass cites `q6-008`) or by restricting selection to the present
  state.
- **Decision 3** stands with that scope, as the deep pass records it [superseded: P2 is a named
  ingredient, never a standing decision; section 38]. The choice between
  present-state and history-reading selection was Billy's: present state only (14o,
  2026-12-26).

The Lean statements are unchanged and correct. What changes is how they are described: their
hypotheses include P1 and P2.

### 14n. Which turns make the quarter turn, in Lean (`lean/Orders.lean`)

Section 8's word-type theorem is now checked in Lean by kernel evaluation over all 64 profiles of
GF(2)^6 and all 64 readings. The 21 representative words are the same as in
`rooted/Orders.obl`.
- **`orders`:** each word's order, proved as the identity on every profile with no smaller
  period. The four types with three independent, connected actors have order 4. The others have
  order 1, 2, 3 or 6.
- **`no_law`:** for the 17 other types, no start and no reading give a sequence that obeys the
  quarter-turn law of 14l.
- **`law_made`:** each of the four connected types gives a start and a reading that obey it.

**Joined with 14l** (any reading that meets the two force conditions obeys the law): a word of at
most three turns can produce such a reading exactly when its three actors are independent and
connected. One or two turns never can. This is section 8's "three turns, connected actors", now
proved for the 21 representative words on GF(2)^6.

Still in prose: that the 21 types stand for every word of at most three turns in every dimension
(Witt's theorem and section 8's span argument).

### 14o. Decision (Billy, 2026-12-26): selection reads the present state only

Asked whether selection reads only the present state or may also read history, Billy answered
"Present state only". This adopts P1 (14m): the law of what is performed reads the meanings
(profiles) of the present state, not derivations. A policy that reads history belongs to a
formulation, like a priority or a stop. The register files in the collection are unchanged.

**What follows, with the earlier decisions** [after 28 December all four are named ingredients, not
adopted laws; section 38]**:**
- decision 1, F2 read as witnessed;
- decision 2, reading I;
- decision 3, no priority in the bare frame, which is P2;
- this decision, P1.

The Lean results then hold, with these further hypotheses (14u): the two-leaf update form,
every profile has an item (`base`), the trace's profile (`htrace`), reading I as derivation
depth, and nondegeneracy (F8):
- every positive comparison is performed (`witnessed_performs_every_positive`);
- each performance produces the turned target (identity or turn by `turn_from_grammar`; F2's
  witness excludes the identity, in prose; applying the rewriting theorems to the adding
  process is a reading, deep-pass audit F-01, 14u);
- there is no last step, and every step is new (`no_last_step`, `endless_chain_of_new_steps`).

Each holds for every carrier. The continuation question of sections 10, 11 and 11b is settled by
these four decisions and the theorems.

### 14p. What a formulation adds: each premise is needed (`lean/Formulation.lean`, `formulation_stops.py`)

With decisions 1 to 4, there is no last step (14o). Each of P1 and P2 is needed: dropping either
one allows a stop that still meets F2 read as witnessed (for `history_stops`, given a positive
pair of underived items; added after the audit, 14u).

- **A priority stops it** (P2 dropped, P1 kept): `priority_stops`, on one charge plane.
  - The law performs (u, v) iff u and v compare positively and both compare positively with
    one fixed anchor w. It is a Boolean function of B(u,v), B(w,u) and B(w,v), the shape a
    grammar law with leaves at u, v and w takes (that shape is not formalized here), and reads
    profiles only.
  - It performs the positive pair (isn't, both), so F2 read as witnessed holds.
  - That pair's trace has the profile of w, and w is silent to itself, so no item is ever
    performed with the trace, on either side.
  - On this model, 24 laws with one third anchor stop this way (`formulation_stops.py`). The deep
    pass (`deep-pass-20261222/open-questions/FORMULATIONS.md`, branch
    `claude/modest-ramanujan-xt1cwm`) counts the grammar laws with one anchor: 8 of 64 stop at
    N = 4, and only this parity law, 1 of 128, at N = 16 and 64. Its loop theorem says when any
    profile-reading law stops: exactly when the arrows from its first products reach no loop.
- **A history-reading policy stops it** (P1 dropped, P2 kept): `history_stops`, for any carrier.
  - The law performs positive pairs of underived items only. It reads derivation depth, and no
    trace item (depth above 0) is ever performed.
  - On the charge plane that is 6 steps, then none.

**So the four decisions are what keep the steps going.**
- In the bare frame there is no third anchor and selection reads the present state. There, no
  last step is a theorem (14j).
- Given the other hypotheses of 14j, a stop needs a formulation that supplies either one more
  anchor (a priority) or a policy that reads history.
- This is F12's division made exact: selection and the execution law are "components of a
  formulation". The frame itself gives continuation; a formulation can give a stop.

Both theorems check with Lean 4.37.1 (`history_stops`: `propext` only; `priority_stops`:
`propext`, `Classical.choice`).

### 14q. "A step adds a distinction", on the register kernel's own terms (`lean/Distinction.lean`)

Section 10's claims 2 and 3 are now proved in Lean. They build directly on the register kernel,
`fundamental-9d56c052/lean/Fundamental.lean`, using its `Term`, `pair`, `turn` and `Same` and
its theorems `pair_turn`, `pair_sym`, `pair_diag` and `same_iff_all`.

The kernel itself was first rebuilt and rerun here (`lean/build_kernel.sh`, log
`lean/kernel_check.log`):
- all 24 of its theorems check;
- four now also list `Classical.choice` (`four_profiles_emerge`, `neutral_has_no_item_rep`,
  `both_has_no_item_rep`, `turn_order_matters`). Their saved log is from Lean 4.36.0, and on
  4.37.1 `decide` brings in that axiom. The proofs are unchanged.

**The theorems** (only `propext`, like `Boundary.rigidity`):
- **`old_value_reads_coefficient`:** the turned target, read by its own former value, gives the
  turn's coefficient B(y, x). Before the turn that reading is 0 (self-silence). So a turn
  changes x exactly when x's old value reads it as 1.
- **`unmoved_iff_silent`:** no turn moves x, as a profile, exactly when x is silent to every
  item. That set is the radical: what no comparison tells from neither, the boundary of
  reducibility for the comparison response.
- **`actor_still_positive`:** after a changing step the actor still compares positively with the
  new target. So a changing step is always available again.

Claim 1 of section 10 (a step that changes nothing is no F22 step) is F22's definition. So
section 10 is now machine-checked, on the register's own kernel.

### 14r. Section 8's necessity in every carrier, without Witt's theorem (`lean/Necessity.lean`)

14n proved the word-type theorem on GF(2)^6 and left one step in prose: that the 21 types stand
for every word in every dimension (Witt's theorem). For the necessity direction that step is no
longer needed.

**The setting.** A carrier is any type with:
- an addition in which every element is its own inverse;
- a comparison that is alternating, symmetric and additive (F2, F7, F8).

The carrier need not be finite or nondegenerate. The turn is F18.

**The method.** An orbit stays in x plus the span of the actors. So every iterate is x plus a
combination of the actors, and a reading of the orbit is a Boolean function of three things:
- the actors' comparisons with each other;
- the start's comparisons with the actors;
- the reading's comparisons with the actors and the start.

Checking that function for every value of those bits proves the statement in every carrier.

**The theorems:**
- **`fewer_than_three_never`:** a word of one to three turns whose actors are among 0, a, b and
  a + b, for any a and b, never makes a reading that obeys the quarter-turn law.
  - That covers every word of one or two turns.
  - It also covers every three-turn word with dependent actors: some actor is 0, two are equal,
    or the three sum to 0, and in each case the three lie in the span of two vectors.
- **`disconnected_never`:** three turns whose actors have at most one positive comparison among
  them never obey it.
- **`control_connected_passes`:** in the same Boolean model, some connected data does pass the
  check. So the test is not vacuous.

**Joined with 14l and 14n.** In every carrier, a word of at most three turns makes a reading
that meets the two force conditions only if its three actors are independent and connected.
On GF(2)^6, each such type does make one (14n, `law_made`).

Still open in general: that every carrier containing three independent, connected actors also
has a start and a reading that realize it. That needs prescribed comparisons, which is where
Witt's theorem or nondegeneracy would come in.

Axioms: `propext`, `Classical.choice`, `Quot.sound`; no `sorry`. Run with `lean -j1`; about
15 seconds.

### 14s. The quarter turn needs a fourth participant (`lean/Necessity.lean`, `existence_search.py`)

14r left open whether every carrier with three independent, connected actors also has a start
and a reading that make the quarter turn. Searching first, in the same Boolean model, gave a
sharper answer. The three actors cannot do it alone.

- **`span_never`** (every carrier): if the start and the reading are both combinations of the
  three actors, the reading never obeys the quarter-turn law.
  - Either one alone may be a combination. The search finds 16 working cases for each
    connected pattern with the start in the span, and 16 with the reading in the span.
  - The two cannot both be.
- **`quarter_turn_realized_triangle`** (every carrier): actors with all three comparisons
  positive, start = the actor a, and a reading that is silent to a and b and positive with c
  make a reading that obeys the law at every step.
  - The proof checks that the states repeat after four steps and that the law holds on the
    first four (`law_all`).
  - The three chain patterns are the other rows of `goodCases`, one (start, reading) row each,
    checked by `check_good`; `realized_of_good` (14t) gives the every-step statement for all
    rows. The count of four working reading patterns per start comes from
    `existence_search.py`.
- **With the start an actor** (`existence_search.py`): every working reading's comparisons with
  the three actors form a pattern that no combination of the actors gives. With the start free,
  working readings can have such patterns (corrected after the audit, 14u). What Lean proves
  is `span_never`: the start and the reading cannot both lie in the actors' span.

**What this means.**
- The quarter turn is carried by three connected actors and one more participant. That
  participant's comparisons with the actors go beyond what the actors' own span can say.
- Three independent actors span a space where the comparison has rank 2, so it is
  degenerate. The fourth participant is what sees past that.
- The existence of such a reading also forces the actors to be independent: in Lean, in every
  carrier, by `fewer_than_three_never` (dependent actors never obey the law). In Python: each linear
  dependence (an actor is 0, two are equal, or the three sum to 0) forces relations among the
  comparisons, and no working data meets any of them, for any connected pattern
  (`existence_search.py`, last block). (Corrected: an earlier wording argued from the sum alone,
  which does not cover the chain patterns.)

In a nondegenerate carrier, independent actors always admit a reading with any pattern. That
step is standard linear algebra over GF(2) and is not formalized here. On GF(2)^6 it is checked
(14n).

### 14t. Section 8 complete: an if-and-only-if in every nondegenerate carrier (`lean/Necessity.lean`)

14s left one step out of Lean: in a nondegenerate carrier, independent actors admit a reading with
any pattern of comparisons. It is now proved, and with it the existence direction.

- **`any_pattern`** (every nondegenerate carrier): for three independent vectors and any pattern
  of three bits, some reading has exactly those comparisons with them.
  - The reachable patterns are closed under XOR.
  - By a finite fact about such sets of 3-bit patterns (`finite_dual`, checked over all 256
    tables), if some pattern were missed, a nonzero combination of the vectors would be silent
    to every reading.
  - Nondegeneracy would make it zero, against independence.
- **`realized_of_good`:** every row of `goodCases` gives the law at every step, in every carrier
  whose data match it. This covers the three chain patterns as well as the triangle.
- **`quarter_turn_exists`** (every nondegenerate carrier): three independent actors with
  connected comparisons have a start and a reading that obey the quarter-turn law at every step
  (the proof takes the start to be one of the actors; the statement says only that one exists).

**Section 8, complete, in every nondegenerate carrier.** A word of at most three turns makes a
reading that meets the two force conditions exactly when its three actors are independent and
connected:
- only if: 14r and 14l;
- if: 14t, with `conditions_of_law` (`QuarterTurn.lean`, added after the audit): every sequence
  that obeys the law meets both force conditions, so the law and the two conditions are
  equivalent for every binary reading. The join to `Necessity.lean`'s inline law is by
  instantiation, not by an import (14u).

It needs a fourth participant beyond the actors (14s). No appeal to Witt's theorem, and no
restriction to GF(2)^6.

### 14u. Audit of 14h to 14t, and fixes

An independent audit compared every Lean statement with the prose describing it. All files
compile as committed, the axiom reports match the logs, and no theorem is vacuous. The deep
pass's third audit (F-01, `deep-pass-20261222/STATE.md`) adds one more item. Where the prose
claimed more than the Lean proves, it is corrected in place. The corrections:

1. **The update form is assumed in Lean, not derived.** `identity_or_turn` and
   `turn_from_grammar` take the form "coefficient on x, plus coefficient on the actor" as a
   definition, with coefficients that see only B(a, x). 14f's derivation of that form is an
   enumeration up to N = 64. So "the whole chain is proved in Lean" now reads "proved in Lean
   given the two-leaf update form". The step from "identity or turn" to "turn" (F2's witness)
   is prose.
2. **Rewriting versus adding (deep-pass F-01).** `Boundary.rigidity` and the turn theorems are
   about one map that rewrites every target. Under reading I the process adds trace items
   instead, and `no_last_step` assumes the trace's profile (`htrace`) rather than deriving it
   from the turn theorems. Applying the rewriting theorems to the adding process is a reading.
   (Closed in 14v: the rule that produces traces is shown to be the turn under stated
   conditions, and the continuation theorems are re-proved from it.)
3. **The fourth participant.** Lean proves `span_never`: the start and the reading are not
   both in the actors' span. The claim "every working reading has a pattern no combination
   gives" holds only with the start an actor (Python). With the start free it is false
   (`existence_search.out`).
4. **The if-and-only-if.** The "if" direction needed "a reading obeying the law meets both force
   conditions". It was proved only for 0011. It is now proved for every sequence
   (`conditions_of_law`, `lean/QuarterTurn.lean`, added). The join to `Necessity.lean`'s inline
   law is by instantiation.
5. **"Performed" and "new".** In `no_last_step` and the chain theorems, "performed" means the law
   evaluates to true. "New" means a new trace item, not a new profile. With the constant 1 a
   law could make an endless chain of null self-comparisons. Under the decisions this cannot
   happen: bare laws plus the witness force the law to be D, and every step then changes a
   profile. `htrace` also asks the trace of a silent pair to have the sum profile. That is not
   what the turn does on a silent target, though it is harmless in the bare frame. (Fixed in
   14v: silent traces now keep the target's profile.)
6. **Hypotheses beyond decisions 1 to 4** (14o): the two-leaf update form, `base` (every profile
   has an item), `htrace`, reading I as derivation depth, and nondegeneracy (F8).
7. **Formulation.** `history_stops` now has the witnessed hypothesis (a positive pair of
   underived items), proved with `propext` only. `priority_stops` uses a Boolean function of
   the three comparisons; that grammar laws with a third anchor take this shape is not
   formalized. "A stop needs a formulation" holds given the other hypotheses of 14j.
8. **Smaller items.**
   - `check_good` checks one row per pattern.
   - 14n is proved for the 21 representative words on GF(2)^6.
   - 14j's axiom line was split by theorem.
   - Section 6 item 10 and START-HERE line 10 were stale.

None of these changes a Lean statement except the two additions in item 4 and item 7. All were
rechecked (`lean/check.log`).

### 14v. The trace's profile derived from the turn theorems (`lean/TraceTurn.lean`)

14u's items 2 and 5:
- `no_last_step` assumed the trace's profile (`htrace`) instead of deriving it;
- as stated, it gave a silent pair's trace the sum profile, which the turn does not.

Both are fixed in Lean, building on `UpdateForm` and `PairLaw` by importing them
(`lean/build_traceturn.sh`, log `lean/traceturn_check.log`).

- **`trace_is_turn`** (`propext` only). Under reading I a performance adds a trace item, and its
  profile is what the rule that produces traces gives for the target. Suppose that rule, for a
  fixed actor:
  - is built from the two leaves (target, actor) with coefficients that see only the
    comparison (the two-leaf form of 14f);
  - merges no two targets (erase nothing, F15) and keeps neither (F6);
  - records its witness: some positive target leaves a trace that differs from it (F2 read as
    witnessed).

  Then the rule is the turn. A positive pair's trace has profile target + actor; a silent
  pair's trace keeps the target's profile.
- **`rules_are_turns`** and **`hpos_of_rules`**: if every actor's rule meets those conditions,
  positive pairs' traces have profile target + actor. That is all the continuation theorems use.
- **`no_last_step_turn`** and **`endless_chain_of_new_steps_turn`**: 14j re-proved with this trace
  rule in place of the old `htrace`. They use only positive pairs' traces.

**What this changes.**
- The link "each performance is a turn" (deep-pass F-01) is now a theorem about the rule that
  produces traces, under the conditions above. It no longer rests on the rewriting picture of
  `Boundary.rigidity`.
- What stays assumed in Lean is the two-leaf form itself (checked to N = 64, 14f).
- The witness condition is F2 read as witnessed, applied to the trace: when a distinction has
  been witnessed, the trace shows it.

## 15. The Obelisk algorithm, run literally (`algorithm/run_algorithm.py`, `algorithm/*.obl`)

**The six steps**, as the 18 December statement gives them (`Grand150/src/28`, lines 10706 to
10711, in the folder marked not authoritative; the memory of this repository records it as the
statement that held after checks):
1. Specify what is admissible.
2. Specify what survives observation.
3. Find two possibilities that collide.
4. Determine whether they disagree on something required.
5. Derive the least additional distinction that separates them.
6. Repeat after composition.

**Run on the frame's own geometry:**
- profiles over GF(2), the comparison (F2, F8), and composition by `other` and the turn (F4, F18);
- the start is F2 read as witnessed: one performed positive comparison, items u and v;
- the requirement is erase nothing (F15, invariant 5): items of different meaning must stay
  distinguishable;
- observation is the comparisons with admissible items (F3).

The procedure performs each step mechanically. Each pass is checked by a native `.obl` program
(`algorithm/Charge.obl`, `algorithm/Witness.obl`, all judgments hold).

**What it forces:**
- **Pass 1.** u and v collide, since nothing is recorded yet, and their meanings differ. Step 5
  adds one reading, the comparison with u. The register's `obl-a1-a2-derivation/Boundary.lean`
  proves `oneBit` (Lean, rerun here): any sufficient single reading is this one or its
  complement.
- **Pass 2.** No collision. Step 6: composition adds "both" (u + v).
- **Pass 3.** v and "both" collide under the one reading. Step 5 adds the comparison with v.
- **Pass 4.** No collision, and composition adds nothing new. A fixed point.

**The result is F5, forced.** The record (compare with u, compare with v) is exactly the two-by-two:
neither (0,0), is, isn't, both. The turns act on it as the six symmetries of the charge plane
(F18). Nothing was chosen: each step had one answer, up to the complement that `oneBit` allows.

**Then reading I** (decision 2, with invariant 13, so distinct items must stay distinct):
- Each performance adds a trace item with the profile of the turned target (14v).
- **Step 3** finds a collision every round: each trace item shares its record with the existing
  items of its profile.
- **Step 5** finds no comparison that separates them. Comparisons read profiles only, so items of
  one profile get identical readings (`Witness.obl`: `refute covers` on every comparison). The
  least additional distinction is therefore not a comparison: it is a record, performed or not.
  That is the trace (F20), the witness Billy's F2 reading asks for (`Witness.obl`:
  `prove covers(witness, which)`).
- **Step 6 repeats forever.** With every positive comparison performed once (P1 and P2, named
  ingredients; section 38), the least record beyond comparisons that separates every item grows:
  2, 5, 10 bits over the first three rounds (classes of 3, 19 and 723 items per profile). It never
  closes. (Corrected 31 December, section 38. The first version fired used pairs again, giving
  classes of 21 and 903, and added the widths of the classes where the largest class decides,
  giving 6, 15, 30.) So the algorithm's
  own repetition never terminates. That is "no last step" (14j), reached from the algorithm's
  steps instead of from a separate argument.

**The geometry from one witness is one charge plane, for ever.** Every trace profile is a sum of
existing profiles, so all meanings stay in the plane of u and v (checked each round).

The quarter turn needs:
- three independent, connected actors;
- a fourth participant that the start and the reading cannot both lack (14s).

That is dimension at least 4: two charge planes. So from the minimal witness the algorithm forces
F5's plane and an unending record, and never the quarter turn, as long as the record bits are
not comparisons. To reach it, step 1 must admit more than the witnessed pair. (15b proposed that
the forced record bit is a comparison with a new anchor; that reading is withdrawn in 15c. The
sources keep the record beside the comparison space, so this conclusion stands.)

This bears on the deep pass's open question of the start (`deep-pass-20261222/STATE.md`, "the
start"): the minimal start gives one plane and its record; the quarter turn needs a start that
spans at least two.

**Limits.**
- The requirement (erase nothing, F15) and reading I are inputs: the first a register invariant,
  the second Billy's decision.
- The algorithm's text is from the not-authoritative folder.
- "Least" in step 5 is counted in readings (passes 1 to 4) and in record bits (reading I).

### 15b. (Withdrawn reading, see 15c.) The forced record as a comparison, and a quarter turn read by the witness (`algorithm/run_algorithm2.py`, `algorithm/Grown.obl`, `lean/Grown.lean`)

In the reading-I stage, step 5 forced a distinction that no comparison with an existing item
gives: the record bit, performed or not. Two register items say what kind of thing that bit is:
- D1: "There is one kind of expression: a query."
- F3: a query is a comparison with its anchor, q_a(x) = D(a, x).

So the forced bit is a comparison with a new anchor W. W compares positively with the trace items
and silently with everything else, and by F2 it is symmetric and silent to itself. This join
(D1 and F3 applied to the record that step 5 forces) is my reading.

**What follows, checked** (`algorithm/run_algorithm2.out`; `algorithm/Grown.obl`, all judgments
hold; `lean/Grown.lean`, kernel evaluation):
- **The trace becomes a new meaning.** Before W, the trace t of performing u against v has the same
  comparison row as "both". After W it does not: W separates them, and no comparison with u or v
  does.
- **The geometry grows from one charge plane to two.** The meanings of u, v, t and W span a
  4-dimensional space with a nondegenerate comparison (`nondegenerate`), which is the minimum the
  quarter turn needs (14s).
- **The quarter turn appears, made of the witness and its record**
  (`quarter_turn_from_witness`):
  - the three actors are u, v and t, the witnessed pair and its own trace, all positive to each
    other (a triangle);
  - the start is u;
  - the reader is W, the witness anchor, which is the fourth participant of 14s;
  - the word returns every meaning after four steps, and W reads 0, 1, 1, 0 along the orbit of u,
    obeying s(n+2) = not s(n).

**So, run literally, the algorithm gives a chain:**
- the witness (F2) forces F5's two-by-two (passes 1 to 4);
- the trace (reading I) forces a record bit (pass 5);
- that bit is a comparison with a new anchor (D1, F3);
- the meanings then span two charge planes;
- the quarter turn (B14's T(a, b) = (b, 1 + a)) exists among the witnessed pair, its trace and
  the witness that reads it.

No start beyond the witnessed pair is needed.

**Limits.**
- The step "the record bit is a comparison with a new anchor" is my reading of D1 and F3.
- That the quarter turn is performed, not only available, needs the selection to pick this word.
- Further rounds add a trace and an anchor for each performance, so the space keeps growing. Its
  geometry beyond the first anchor is not worked out here.
- The deep pass's question of the start reads differently in this light: the minimal start plus
  its forced record already spans two planes.

### 15c. What the theory says the forced record is: beside the comparison space (15b withdrawn)

Billy asked for a deep search of the theory instead of a decision. A sweep of the whole
collection, with the decisive quotes checked in their files, answers it.

**The sources keep a record beside the comparison space; they do not make it a comparison.**
- **F21:** "The trace now defines a query. Its probes are possible continuations". The record is a
  query whose arguments are futures, not items.
- **Blueprint, "Contact, independence and feedback"** keeps four structures apart:
  - "Comparison | Items and induced profiles";
  - "Contact | Live occurrences and boundary ports";
  - causation;
  - evidence.
- **The port study** (`port-holonomy-3e80/Proof.md`): the fired bit m "is itself an admissible
  port", and m is a function of existing comparisons (an OR of them).
- **`GAMMA-FROM-RETENTION-TO-SELECTION.md`, section 6:** "A probe that reports one bit about
  readiness is not itself an extra actor".
- **The Otherness-Actuality study:** "Any fixed extra static record can also be copied unless a
  rule ties its presence to realization."
- **The deep pass's own test** (`HOW-A-WITNESS-HAPPENS.md`): a kept witness, taken as an item
  defined by what it shows each probe, "is a copy of a, or zero". It adds no new meaning.

**Making the record a comparison is possible only as an added, non-invariant choice.**
- The boundary study (`boundary-29078/Read.md`): making a hidden difference visible to comparison
  needs "at least k new independent comparison directions".
- But: "The dual space of responses is intrinsic. A specific new participant need not be." And:
  "No choice is invariant".
- The register leaves the record's form open: D7, O7.2 asks "Is a record a tuple of queries ... or
  an external partition/function (a second supplied input)?"

**So 15b's step was mine, not the theory's, and it conflicts with the adopted decisions.**
- Reading I is "a derivation with an old meaning". 15b made the trace a new meaning.
- Section 11 and 14j rest on a trace and its same-profile item having equal rows, so that swapping
  them is a symmetry. An anchor W that separates them lets comparisons see derivation, and then a
  stop is consistent (`SYMMETRY-PREMISE.md`, part 3).
- Choosing W is the kind of singling out that no priority excludes in the bare frame.

**What stands.**
- **Section 15, unchanged.** From F2's one witness, the algorithm forces F5's two-by-two. Then, under
  reading I, it forces a record per trace that is kept beside the comparison space (F20, F21), and
  this never closes. All meanings stay in one charge plane.
- **15b's checks are true as a statement about a formulation.** If a formulation adjoins one
  partner W that is positive with the trace and silent otherwise, the meanings span two charge
  planes. The quarter turn then exists with actors u, v and the trace, start u, read by W
  (`lean/Grown.lean`, `algorithm/Grown.obl`). That fits 14p: a priority, a stop, and now the
  quarter turn from one witness all need something a formulation supplies.
- **Step 1 is itself a formulation component.** F12 lists the admissible cases X among a
  formulation's elements: "Changing any element can change the problem." So the quarter turn needs
  a formulation whose admissible set spans at least two charge planes, or an adjoined partner.

**The structural picture this gives (my reading).**
- The bare frame, with the four decisions, gives:
  - one charge plane (F5's two-by-two);
  - continuation without end;
  - a growing record kept beside it.
- Every further structure needs a formulation: a second plane, the quarter turn, a priority, a stop.

## 16. B16 at p = 7, by the Obelisk algorithm: collisions exist, and only finitely many lengths are forced

Files: `b16_p7_sym.py`, `b16_p7_fixedA.py`, `b16_p7_collisions.py` (outputs `.out`, lists in
`b16_p7_collisions.json`), `lean/Collision7.lean`. Section 2b said no collision was known for
p = 7 and estimated that the first would be near m = 100.

**Step 1, admissible.** A rational list A of length 7 and a rational list B of length m, where 7
does not divide m.

**Step 2, record and query.** The record is the six power means. The query is the length.

**Step 3, find a collision: look where the record is blind.**
- The record cannot see one symmetry. Reflect a list about its centre (x goes to 2c - x). On a
  list that is symmetric about c, every odd central moment is zero.
- So on pairs that are symmetric about one centre, the six means are only three equations
  (equal mu_2, mu_4, mu_6).
- The law of 2e at a root of order 7 puts A in one class modulo 7. So A = c + 7·(0, +-u, ..).
- I searched there first, with exact integer solving (CP-SAT).

**The first known collision at p = 7:**
- A = (-14, -7, -7, 0, 7, 7, 14), length 7.
- B = (-16, -14, -14, -12, -12, -12, -9, -9, -8, -8, -8, -8, -8, -6, -6, -2, 0, 0, 0, 0, 0, 0, 0, 2, 6, 6, 8, 8, 8, 8, 8, 9, 9, 12, 12, 12, 14, 14, 16), length 39.
- The six power means are equal (0, 84, 0, 12348, 0, 2218524).
- Checked two ways:
  - exact fractions in Python;
  - Lean kernel evaluation (`lean/Collision7.lean`, `seven_means_equal`).

**All collisions found** (each checked exactly):

| short list A | lengths m of partners found (class mod 7) |
|---|---|
| 7·(-2,-1,-1,0,1,1,2) | 39 (4), 73 (3), 74 (4), 78 (1), 80 (3) |
| 7·(-3,-1,-1,0,1,1,3) | 59 (3), 61 (5), 75 (5), 78 (1), 80 (3) |
| 7·(-2,-2,-1,0,1,2,2) | 62 (6) |

**Step 4, required.** The lengths differ (7 and 39), so the record does not cover the query.

**Step 5, the least added distinction is two more means, not one.**
- The seventh mean is equal in all 11 collisions. It is odd, so it is zero on symmetric lists.
- The eighth mean differs in all 11 (`lean/Collision7.lean`, `eighth_mean_differs`, for m = 39).
- Section 2c ("one more mean is already enough") holds for its pattern, a list whose sum is not
  divisible by p. These short lists have a sum divisible by 7, the other branch of section 1's
  proof. There, one more mean is not enough.

**Step 6, repeat after composition: the lengths form a semigroup.**
- Join two partners of one A and you get a partner whose length is the sum.
- Add a copy of A and the length goes up by 7.
- With the first short list's five lengths (39, 73, 74, 78, 80) and 7, **every m of 150 or more
  that 7 does not divide has a collision**.
- So the six means force the length at only finitely many m. Section 2b's estimate (first
  collision near m = 100) was wrong because symmetry halves the equations.

**Where p = 7 stands, by class modulo 7:**
- smallest collision found: 78 (class 1), 156 (2), 59 (3), 39 (4), 61 (5), 62 (6);
- forced, proved: every m below 21 (the record's theorem); 22, 25, 29, 36, 43, 50 and 57 (2a);
- open: the lengths between those two lists, all below 150.

**Searches with no collision** (exact within their box, integer entries):
- The short list 7·(-2,-1,-1,0,1,1,2) has no symmetric partner at any length from 22 to 38.
  This is exhaustive for integer partners: the sixth moment keeps every entry of B within 20,
  inside the box of 24.
- No symmetric pair with A in 7·[-4, 4] and B in [-28, 28] at m = 23, 24, 26, 27, 30, 31.

**In the Obelisk form.**
- On the admissible set, the record (six means) does not cover the query (length).
- The collisions sit on the fixed set of a symmetry the record cannot see.
- The least added distinction is the eighth mean.
- Composition turns one collision into collisions at all large lengths, so "covers" holds at only
  finitely many m.

**Limits.**
- All collisions found are symmetric. Pairs that are not symmetric were searched in one window
  only (m = 40: none with A in [0, 70] and B in [-7, 77]).
- The open lengths below 150 are not decided.
- The box results cover integer partners only. A partner with fractions is not excluded by them.

### 16b. Deeper: an exhaustive method, shorter collisions, and the question for every prime

Files: `b16_lattice.py` (method), `b16_scan.py` (scans), outputs `b16_p7_lattice_part1.json`,
`b16_p11_lattice.json` and their `.out` files, `b16_general_sym.py`.

**The method.** For a fixed symmetric short list A and length m, the counts of B satisfy a few
linear equations with very large numbers.
- Lattice reduction (LLL, the Aardal-Hurkens-Lenstra reformulation) rewrites the counts as one
  particular solution plus small combinations of a reduced basis.
- The exact solver then works only with small numbers.
- Two bounds make a "no" exhaustive:
  - the largest moment bounds every entry of B;
  - the combination coefficients are bounded exactly from the counts.
- So INFEASIBLE means: A has no symmetric integer partner of length m.
- The known p = 7 collision at m = 39 is found in 0.4 s.

**p = 7: a shorter collision in class 6, and exclusions.**
- New: m = 48 (class 6, down from 62), with A = 7·(-5,-2,-2,0,2,2,5). Also m = 55 (class 6),
  with A = 7·(-4,-2,-1,0,1,2,4). Both checked exactly. In both, the eighth mean is again the
  first that differs.
- Exhaustive, for all 37 symmetric short lists with entries up to 35 and no common factor (the
  factor 7 aside): no symmetric integer partner
  at any of the open lengths 23, 24, 26, 27, 30, 31, 32, 33, 34, 37, 38, 40, 44, 45, 47, 51 and 58.
  This includes 32, the only open length in class 4 below 39.
- Second pass (`b16_p7_lattice_part2.json`): a collision at m = 71 (class 1, down from 78), with
  three short lists, among them 7·(-3,-1,-1,0,1,1,3). Joining two copies gives 142 (class 2, down
  from 156). Again the eighth mean is the first that differs.
- No symmetric integer partner, for the same 37 short lists, at the class-2 lengths 65, 72, 79,
  86, 93, 100, 107, 114 and 121. With the first pass, every open class-2 length from 23 to 121
  is excluded for these short lists. Section 16c proves why: for symmetric pairs, class 2 is a
  protected class up to 121.
- Not decided within the time allowed per case: 41, 52, 54, 64, 71 and 128 (some short lists).
- With the short list 7·(-3,-1,-1,0,1,1,3) and its partners at 59, 61, 71, 75, 78 and 80, **every
  length of 136 or more** (not a multiple of 7) has a collision. Before this pass it was 150.
- Smallest collision now known, by class modulo 7: 71 (class 1), 142 (2), 59 (3), 39 (4), 61 (5),
  48 (6).

**Every prime: what to expect (my reading of a known theorem, not proved here).**
- A collision at a length m is a solution of the Hilbert-Kamke problem: m integers whose power sums
  1..p-1 take given values.
- Wooley (arXiv:2201.02699, 2022) proves the local-global principle for this problem once the
  number of unknowns is at least k(k+1), here p(p-1). Past that length, only size and congruence
  conditions can block a partner.
- The parity theorem (2a) is the first congruence condition. It blocks all lengths up to 93 at
  p = 11, and up to 315 at p = 13.
- So I expect collisions at every prime, and with them a finite forced set. The first collisions
  should come later as p grows, because the congruence conditions block more lengths.
- Not checked here: that the targets meet every local condition.

**p = 11: exhaustive scan.**
- Short lists: the 45 symmetric ones with entries up to 44 and no common factor (the factor 11
  aside).
- Every length that the parity test leaves open, from 109 to 214 (39 lengths, 1,755 cases): no
  symmetric integer partner, all exact (`b16_p11_lattice_upto214.json`).
- A sample of longer lengths (`b16_p11_lattice_sample.json`):
  - none at 250 or 350;
  - none at 300, 400 and 450 except for 4, 11 and 9 short lists that ran out of time;
  - the sample runs on to 1,000.
- So far no collision at p = 11. Undecided cases appear only from 300 up.

### 16c. The symmetric law, derived from the one law of 2e (`b16_symmetric_law.py`)

This section derives what 16 and 16b found by search, from the law of 2e and one symmetry.

**The derivation.**
- Take two lists that are symmetric about one centre. The record of means cannot see the
  reflection about that centre: every odd mean, taken about the centre, is zero on both lists.
- Take the difference of the two lists' power sums, as one function of a parameter t. Reflection
  turns t into -t, and symmetric lists leave the function unchanged, so it is an even function.
- Near t = 0, its terms are the differences of the means, one for each power. An even function has
  no odd terms, so its first nonzero term is an even power.
- So if the means agree up to an even number J, they also agree at J + 1. In the form of 2e: when
  (X - 1)^(J+1) divides the difference polynomial D, so does (X - 1)^(J+2).
- An elementary proof of the same step:
  - Equal first means give one common centre. Measured from that centre, the entries of each list
    come in pairs x and -x (plus entries at the centre), so every odd power sum is zero on both
    lists.
  - If the means agree up to an even J, the next order J + 1 is odd, so both of those sums are
    zero and agree.
  - Moving the origin back does not change which means agree. A mean of order j about one point is
    a fixed combination of the means of orders up to j about any other point (binomial expansion).

**Consequence 1: step 5, explained for every odd p.**
- A symmetric collision agrees on the means 1..p, not only 1..p-1.
- So the least added distinction is the (p+1)-th mean or a later one.
- At p = 7, all 16 symmetric collisions found have exactly order 8: the eighth mean differs.

**Consequence 2: the parity law gains one power of 2.**
- Read at X = -1: n·E_b = m·E_a modulo 2^(p+1), not 2^p.
- The proof of 2a then gives: symmetric lists with coprime lengths and n·m < 2^p are constant.
- In lengths: m up to 18 at p = 7 (inside the record's triangular range), up to 186 at p = 11, up
  to 630 at p = 13.

**Consequence 3: the protected class moves from 1 to 2 (Fermat).**
- For general pairs, 2a's protected lengths are m = 2^(p-1) - p·t. By Fermat's little theorem
  2^(p-1) leaves remainder 1 on division by p, so this is class 1.
- For symmetric pairs, the modulus doubles: the protected lengths are m = 2^p - p·t. These are
  class 2, since 2^p leaves remainder 2.
- The proof is 2a's with one more power of 2. The congruence becomes E_b + t·E_a = 2^p modulo
  2^(p+1). The left side is at most m + t·p = 2^p in size, so every entry has one parity. Halving
  keeps both lists symmetric, so the argument repeats until both lists are constant.

**At p = 7 this is exactly the class-2 gap of 16b.**
- Symmetric collisions are impossible at every class-2 length up to 121 = 2^7 - 7. The scans found
  none there, and the first open class-2 length is 128. A collision is known at 142.
- The full list of lengths the finer congruence excludes for symmetric pairs:
  - class 1: 22 to 57;
  - class 2: 23 to 121;
  - class 3: 24, 31, 38;
  - class 4: 25;
  - class 5: 19;
  - class 6: 20.
- All 12 collision lengths found lie outside this list, as they must.
- Still open for symmetric pairs below the smallest collision found:
  - class 1: 64;
  - class 2: 128, 135;
  - class 3: 45, 52;
  - class 4: 32;
  - class 5: 26, 33, 40, 47, 54;
  - class 6: 27, 34, 41.
  
  The boxes of 16b already exclude 32, 26, 33, 40, 47, 27, 34 and 45 for small short lists.
- Pairs that are not symmetric are not bound by this law. For them only 2a applies.

**At p = 11 and 13 it moves symmetric collisions out.**
- Symmetric collisions cannot occur below 207 (p = 11) or 687 (p = 13).
- Class 2 is protected up to 2,037 (p = 11) and 8,179 (p = 13).
- This explains the empty p = 11 scan of 16b.
- Symmetry halves the number of equations but adds one power of 2 to the parity barrier. At p = 7
  the barrier lies inside the triangular range and costs nothing. From p = 11 on it grows like
  2^p/p, so the first collisions at larger primes may be pairs that are not symmetric.
- A p = 11 search aimed only at the lengths this law leaves open (207, 218, 229, ..) is running
  (`b16_p11_symopen.json`).

**In the Obelisk form.**
- The record cannot see the reflection, so on its fixed set the record's odd half is silent.
- That silence has two forced effects:
  - step 5 needs two more means, not one;
  - step 3 can find collisions only past a barrier one power of 2 higher.
- It is the same move as section 14's bare-frame argument: what a law cannot see, it must treat
  alike, and the sameness has consequences that can be derived.

## 17. Entropy and the critical binary exponential in B16 (`b16_exponential.py`, `lean/Collision146.lean`)

Sources joined:
- section 7 of this file (the entropy frame, d^2 + V + U = 1; a collision pair carries one bit);
- the obelisk-v6 notes in the Drive copy, `minimum-recovery/critical-cover/README.md`, line 3:
  "The phrase *binary critical exponential* is read here as the alphabet size 2^d at the first
  feasible bit width d";
- `consciousness/critical/README.md`, line 52: records needed M_h = 2^(dim L_h), and "Each
  additional independent direction doubles it."

**17a. The parity theorem is the recovery theorem with a binary alphabet.**
- The recovery theorem: a record answers a question exactly when it never merges two cases with
  different answers.
- Read at X = -1, the record of J means fixes the parity imbalance n·E_b - m·E_a only modulo
  2^(J+1). The imbalance itself is a whole number between -2nm and 2nm.
- If 2nm is below 2^(J+1), the only allowed value is 0, and 2a's argument then forces the length.
  So the record's binary alphabet, 2^(J+1), must outgrow the range of the quantity it must fix.
- So J means force every length below about 2^J/n, and each further mean doubles that reach.
  It is the same counting as obelisk-v6's "each additional independent direction doubles it".
- For symmetric pairs, the reflection gives one binary digit free (16c): 2k equal means act like
  2k + 1. So each further symmetric equation (two means) multiplies the reach by 4.

**17b. Fermat decides the protected class.**
- The protected lengths are those where the lengths exactly fill the binary alphabet: m + t·n = 2^J
  for general pairs, and 2^(J+1) for symmetric pairs. There the congruence leaves no slack, so
  every entry has one parity.
- With J = p - 1, Fermat's little theorem says that 2^(p-1) leaves remainder 1 and 2^p leaves
  remainder 2 on division by p.
- So the critical binary exponential, taken modulo the prime, names the protected class:
  - class 1 for general pairs;
  - class 2 for symmetric pairs (the class-2 gap of 16b).

**17c. Entropy.**
- In section 7's frame, a length the record forces carries 0 bits of "which length". A collision
  pair carries 1 full bit (U = 1).
- At p = 7, six means leave 0 bits at a finite set of lengths, all below 136. They leave 1 bit at
  every length from 136 on.
- The least added distinction removes that bit:
  - for symmetric collisions, the eighth mean;
  - for the reciprocal pattern of 2c, the seventh.
- In the binary form: the means fix the bias of the parity bit of an entry (7d) to J + 1 binary
  digits. The length question needs about log2(4nm) digits. The entropy left is zero while the
  record has more binary digits than the range. That digit count is what lies behind the
  exponential.

**17d. Test: two more means, about four times the length.**

Symmetric pairs at p = 7, with k equations (means 1..2k equal, so 1..2k+1):

| k | barrier (no collision while 7m < 2^(2k+1)) | first length the finer congruence leaves open | first collision found |
|---|---|---|---|
| 3 | m <= 18 | 26 | 39 |
| 4 | m <= 73 | 90 | 146 |
| 5 | m <= 292 | 346 | not searched |
| 6 | m <= 1170 | 1370 | not searched |

- The new collision, with k = 4:
  - A = (-35, -21, -21, 0, 21, 21, 35), against a list B of length 146 with entries up to 37.
  - Power means 1..9 are equal, and the tenth differs. Means 11 and 13 are equal too, as odd means.
  - Checked with exact fractions and in Lean (`lean/Collision146.lean`, kernel evaluation).
- Searched without a hit, for 52 short lists with entries up to 42: every open length from 90 to
  143. This is exhaustive at 90, 115 and 128. At the others a few short lists ran out of time
  (`b16_exponential_k4.out`).
- So two more equal means moved the first collision found from 39 to 146, a factor of 3.7. The
  barrier and the first open length grow by a factor near 4 for each equation. Data and law agree.

**17e. In the Obelisk form.**
- The record's means are binary digits of the parity reading.
- Recovery fails only when the admissible range outgrows the record's binary alphabet. So the reach
  of J means is exponential in J, and the entropy the record leaves is zero below that reach.
- The critical binary exponential of obelisk-v6 (records needed = 2^dimension) and the B16 barrier
  (lengths forced below about 2^J/n) are the recovery theorem counted in binary digits. That join
  is my reading. Each half is proved where it stands.

## 18. Rigor pass on sections 16 and 17

**18a. "Every length from 136 up has a collision" is now a Lean theorem** (`lean/B16Seven.lean`).
- Statement: for every m of 136 or more that 7 does not divide, there is an integer list B of length
  m whose six power means equal those of A = (-21, -7, -7, 0, 7, 7, 21). Means are compared without
  division: 7·(sum of b^j) = m·(sum of a^j), for j = 1..6.
- Proof:
  - the kernel checks three partner lists, of lengths 59, 61 and 71, and A itself;
  - a join lemma, proved for all lists, says two partners joined make a partner of the summed
    length;
  - every m from 136 up is a sum of those lengths and copies of 7.
- No search enters the proof. Axioms: propext, Classical.choice, Quot.sound (the standard ones,
  from core library lemmas); no sorry.

**18b. The lattice method, checked two independent ways.**
- Plain enumeration (`b16_bruteforce.py`, no solver): every multiset of pairs that the bounds
  allow, in 8 cases. All 8 agree with the lattice method.
  - The enumeration also counts partners. The length-39 partner of (-14, -7, -7, 0, 7, 7, 14) is
    the only symmetric integer partner at that length. (-21, -7, -7, 0, 7, 7, 21) has exactly five
    at length 59.
  - No partner at 26, 32, 33, 40 and 45 in the cases tried, as the lattice method says.
- The direct exact model on the counts (`b16_crosscheck.py`), 120 random cases:
  - 46 decided by both, all agree;
  - 74 not decided by the direct model within 20 s, which is why the lattice method is needed.

**18c. The symmetric step has an elementary proof** (added to 16c): from the common centre the
entries pair off as x and -x, so every odd power sum vanishes on both lists.

**18d. What is proved, what is computed, and what is a reading.**
- Proved in Lean:
  - the collisions at 39 and 146 (`Collision7.lean`, `Collision146.lean`);
  - collisions at every length from 136 up (`B16Seven.lean`).
- Proved in prose, from the law of 2e:
  - the symmetric law (16c), with the stronger parity bound and the protected class 2;
  - the results of 2a.
- Computed exhaustively within stated boxes (lattice method, cross-checked above): every "no
  symmetric partner" statement in 16b, 16c and 17d. These cover integer partners of the listed
  short lists only.
- Readings, not proved here:
  - that collisions exist at every prime (Hilbert-Kamke, 16b);
  - that the obelisk-v6 critical exponential and the B16 barrier are one counting (17e).

## 19. B16 at p = 7: pairs that are not symmetric, and the classification down to 17 open lengths

Files: `b16_lattice_general.py` (method), `b16_scan_general.py` (scan, output `b16_p7_general.out`
and `.json`), `lean/Collision37.lean`, `lean/B16SevenAll.lean`, `b16_local7.py`, state in
`b16_p7_state.json`.

**19a. The exhaustive method for any short list.**
- The lattice method of 16b, without symmetry. The unknowns are the counts of every value of B in
  the window the sixth central moment allows, with seven equations (the count and six moments).
- INFEASIBLE again means: no integer partner of this short list at this length, of any shape.
- First result: (-14, -7, -7, 0, 7, 7, 14) has no partner at all at length 32, symmetric or not.

**19b. Scan of all 49 short lists 7·u with u from 0 to K, K up to 4.** Each has at least 4
distinct values and no common factor, and one list of each mirror pair is taken.
- No partner of any shape, exhaustively, at 23, 24, 26, 27, 30, 31, 32, 33 and 34.
- Found at 37 (class 2), two collisions that are not symmetric:
  - A = (0, 0, 7, 7, 14, 21, 28);
  - A = (0, 7, 7, 14, 21, 21, 28).
  
  In both, power means 1..6 are equal and the seventh differs. Checked exactly and in Lean
  (`lean/Collision37.lean`).
- Class 2 is barred for symmetric pairs up to 121 (16c), but not for the others. The smallest class-2
  collision drops from 142 to 37.
- Not decided within 20 s for some short lists: 38 (3 lists), 40 (4), 41 (6) and 64 (28).

**19c. Every length from 65 up has a collision (Lean theorem, `lean/B16SevenAll.lean`).**
- Four explicit short lists, six kernel-checked partner lists (lengths 37, 39, 48, 59, 61, 71),
  the join lemma, and copies of each short list. No search enters the proof.

**19d. Where p = 7 stands.**
- Forced, proved: every length below 21 (section 1), and 22, 25, 29, 36, 43, 50 and 57 (2a).
- Collision, proved: every other length that 7 does not divide, except the 17 below.
- Open, 17 lengths: 23, 24, 26, 27, 30, 31, 32, 33, 34, 38, 40, 41, 45, 47, 52, 54 and 64.
  - The first nine have no partner among the 49 short lists of 19b.
  - Smallest collision by class: 71 (class 1), 37 (2), 59 (3), 39 (4), 61 (5), 48 (6).
- For comparison, at p = 5 the forced set is complete: 1, 2, 3, 4, 6, 7, 8, 9, 11, 16 (2b). The
  p = 5 collision at 13 needed short-list entries up to 40, so larger short lists may still close
  some of the 17.

**19e. The 7-adic route to proofs, and why the simple form fails.**
- A collision in lowest form has A inside 7Z and B not. The six equations must then hold modulo
  every power of 7, as linear congruences on the counts of residues (`b16_local7.py`).
- At precision 49 the test is too weak: it passes length 8, which section 1 proves forced.
- The record's own proof (section 1, Tests 1 and 2) uses 7-adic precision up to the fifth power. A
  count over all residue classes at that precision is too large.
- So excluding more lengths needs the structure of section 1's two tests, carried one digit
  further, not a bigger enumeration. That is the next step for the 17.

## 20. Pruning by the law of 2e, and the search for the 17 (`b16_filters.py`, `b16_scan_filtered.py`)

**20a. Necessary conditions on the short list alone.**
- The law of 2e says (X - 1)^7 divides D(X) = 7·f_B(X) - m·f_A(X). At a root of unity z, (1 - z)^7
  must divide D(z).
- B is free, but it has only m entries, so its value f_B(z) ranges over a finite set. A's value is
  fixed. If no allowed value of B makes D(z) divisible, then A has no partner of length m.
- Three exact tests:
  - z = -1: the even/odd balance;
  - z = i: residue counts modulo 4;
  - z = a cube root of 1: residue counts modulo 3.
- Check: all 13 collisions found so far pass all three, as they must.
- Effect: at lengths 26, 33, 40 and 47 only 6 of the 93 short lists with largest entry 35 pass. At
  23 and 30, 20 of 93 pass. The filters prune; they do not search.

**20b. Why these tests cannot prove the 17 forced (my assessment).**
- In lowest form, what is the same for every short list at once is the stronger exact 2-adic and
  3-adic test of 2b, and it excludes nothing beyond the parity lengths.
- 7-adically, the record's two tests leave the length-m list many free entries in each residue
  class at the depths that matter. For example, at m = 23 the reciprocal branch needs counts 1..6
  in six classes and 2 in the seventh. So no 7-adic obstruction is in sight either.
- So the 17 will be settled by collisions, or by a new argument that uses size and integers
  together, as the parity theorem does.

**20c. Scan of the short lists that pass the filters, largest entry 35 or 42 (running).**
- Lengths are taken in order, smallest open length of each class first. A collision there closes
  that class's larger open lengths.
- So far, no collision:
  - 23: 66 short lists tested, 3 undecided;
  - 24: 73 tested, 9 undecided;
  - 26: 55 tested, 4 undecided.
- 27: 154 tested, 22 undecided.
- Output: `b16_p7_filtered_K56.out` and `.json`, written after each length.

**20d. Length 32 is the p = 7 analogue of p = 5's length 16 (proved structure, proof of
forcing still open).**
- 32 = 2^5, as 16 = 2^4. The parity congruence of 2a, 7·E_b = 32·E_a modulo 128, leaves only
  E_b = 32 or -32 for a list of 32 entries. So in every collision of length 32, all of B has one
  parity:
  - all odd when E_a leaves remainder 1 on division by 4;
  - all even when it leaves remainder 3.
- After a shift by 7, which flips every parity, B is all even, and A has 1, 3 or 5 even entries.
  A cannot have all 7 even, because that is not lowest form.
- At p = 5 the same pattern (all of B even, A mixed) was the last one standing at length 16, and
  the exact 2-adic test at level 7 then excluded it (2b).
- At p = 7 that test at level 7 with all six equations has about 10^9 states, beyond this
  machine's memory at once.
- With B even, B = 2·B' and the equations become 7·S_j(B') = 2^(5-j)·S_j(A) (j up to 5) and
  14·S_6(B') = S_6(A). The short list's side needs less 2-adic precision in this form. A test
  built on it is the next step for 32.

## 21. Lengths 32 and 64 are forced at p = 7 (proofs), and powers of two (`b16_m32.py`, `b16_m64.py`, `b16_local2c.py`)

**21a. Length 32 is forced.** No list of 32 rationals has the same six power means as a nonconstant
list of 7 rationals.
- Lowest form for 2: if every entry of both lists has one parity, shift and halve. This keeps
  the means equal and stops, because the lists are not constant.
- Step 1, parity (2a): 7·E_b = 32·E_a modulo 128 leaves only E_b = 32 or -32. So all of B has one
  parity. A shift by 1 makes B even, and then A has 2, 4 or 6 odd entries.
- Step 2, central form: the common mean is a 2-adic integer, and it is even. Its parity is that of
  A's number of odd entries.
  - Measure A's entries from the mean (deviations d), and B's in half-steps (e = deviation / 2).
  - Equal moments then read: the sum over B of e^j equals 2^(5-j) times A's j-th central moment,
    for j = 1..6.
- Step 3, A with 2 or 6 odd entries:
  - The j = 6 relation makes the number N of odd half-steps odd. The sixth central moment of A has
    exactly one factor 2.
  - The j = 1 relation (the half-steps sum to 0) makes N even.
  - Contradiction.
- Step 4, A with 4 odd entries:
  - The j = 4 relation (fourth powers of odd numbers are 1 modulo 16) gives N = 8 modulo 16.
  - The j = 6 relation then needs the sum of sixth powers of the half-steps to be 0 modulo 8. A's
    side gives 2 or 6 modulo 8.
  - Contradiction.
- Check: `b16_m32.py` runs every pattern of A's deviations modulo 16 (10,230) against every N.
  None survives.

**21b. Length 64 is forced** (`b16_m64.py`).
- Parity again forces all of B to one parity (E_b = +-64); shift so B is even.
- If the mean is even (A has 2, 4 or 6 odd entries): the half-step relations for j = 4 and 6 give
  N = 0 modulo 8 against 6, 4 or 2 modulo 8. Contradiction.
- If the mean is odd, every deviation of B is odd. Write its square as 1 + 8t.
  - The j = 2 and j = 4 relations give: the sum of t equals 8(mu_2 - 1), and the sum of t^2 equals
    mu_4 - 2mu_2 + 1.
  - A number and its square have one parity, so mu_4 must be odd.
  - But A has an even number of odd deviations, so mu_4 is even.
  - Contradiction.
- Checked exhaustively over all residue patterns (10,230), and both identities on random lists.

**21c. Where p = 7 stands now.**
- Classes 1 and 4 are complete:
  - class 1: forced at 1, 8, 15, 22, 29, 36, 43, 50, 57, 64; collisions from 71;
  - class 4: forced at 4, 11, 18, 25, 32; collisions from 39.
- Open, 15 lengths: 23, 24, 26, 27, 30, 31, 33, 34, 38, 40, 41, 45, 47, 52, 54.

**21d. The automated test (`b16_local2c.py`).**
- It runs the same argument for every parity split that 2a allows. It counts residues of the
  deviations modulo 2^K, and reads each power sum to the precision its parts carry: odd x fixes
  x^j to 2^(K+v2(j)), and x = 2y fixes it to 2^(K+j).
- Validation:
  - it proves 32 and 64;
  - it proves p = 5's length 16 (the old test needed level 7);
  - it excludes no length with a known collision (37, 39, 44, 46, 48).
- On the 15 open lengths at K = 5: none excluded. Those lengths have few factors of 2 and let B
  mix parities.

**21e. A conjecture from the critical binary exponential: powers of two.**
- Both new forced lengths are powers of two, and so is p = 5's 16. The pattern so far:
  - p = 5: 8 and 16 are forced (the test proves both); 32 and 64 have collisions.
  - p = 7: 32 and 64 are forced; 128 has a collision (Lean, 19c).
- Conjecture: at a prime p, a length 2^k is forced exactly when k is at most p - 1, the number of
  means. J means protect every power-of-two length up to 2^J.
- Why it is plausible: for m = 2^k with k <= J, the parity step always forces B to one parity. The
  half-step relations then compare A's moments with B's at a 2-adic precision that grows with k.
- p = 11 (`b16_powers2_p11.out`, K = 5):
  - 128, 256 and 512 are forced;
  - 2,048 is not excluded, as predicted;
  - 1,024 = 2^10, the boundary case, is not excluded at this precision: 14 of its 22 parity
    splits survive (`b16_p11_1024_K5_survivors.out`). At p = 7's boundary 64, none survived.
    At K = 6, 12 of those 14 still survive (`b16_p11_1024_K6.out`). So 1,024 shows no 2-adic
    obstruction at the precision this machine reaches.
  - My reading: at p = 11 the short list can have 8 odd entries. Its moments then vanish modulo
    8, and the contradiction the p = 7 proofs use disappears. So the endpoint probably lies below
    2^J at p = 11. The clean form "k <= p - 1" may hold only while the short list has fewer than 8
    entries (p = 5 and 7).
- So at p = 11 the forced side of the conjecture holds up to 2^9, and 2^11 is not excluded (no
  collision is known there yet). 2^10 is undecided.

## 22. Length 27 is forced at p = 7, and the class-forcing lemma for prime powers (`b16_local3c.py`)

**22a. The class-forcing lemma (proved for every prime l other than p).**
- Statement: let m = l^k with k·(l - 1) <= p - 1 (the number of means). Then in every collision of a
  list of length p with a list B of length m, every entry of B lies in one residue class mod l.
- Proof:
  - At a root of unity z of order l, the law of 2e says (1 - z)^p divides p·f_B(z) - m·f_A(z).
  - f_A(z) is not divisible by 1 - z: it is congruent to f_A(1) = p, and l does not divide p. So
    m·f_A(z) is divisible by (1 - z) exactly k(l - 1) times, which is fewer than p.
  - So f_B(z) must be divisible by (1 - z) exactly that often, and its norm is at least
    l^(k(l-1)) = m^(l-1).
  - Each conjugate of f_B(z) is a sum of m roots of unity, so it has size at most m. The norm is
    therefore at most m^(l-1), with equality only when all m entries sit in one class.
- The 2a case l = 2 (one parity) is the first instance.
- Checked on the splits the code enumerates: at m = 9, 27, 32, 64, 243 and 1,024 (inside the bound
  for their p) B is always in one class. At 27 (p = 5), 81, 128, 729 and 2,048 (outside) it is not.

**22b. Length 27 is forced at p = 7.**
- By 22a, all 27 entries of B are in one class mod 3. Shift so B lies in 3Z. Then A does not (lowest
  form for 3: otherwise shift and divide by 3).
- If the mean is divisible by 3 (proof by hand):
  - B's deviations are multiples of 3; divide them by 3. The sixth-power relation then needs the
    sixth central moment of A to be divisible by 27.
  - Each deviation of A that 3 does not divide has sixth power 1 modulo 9, so the number of them
    must be divisible by 9. With 7 entries that number is 0.
  - Then every entry of both lists lies in 3Z, which is not lowest form.
- In both cases, the mean divisible by 3 or not, the 3-adic central test (`b16_local3c.py`, K = 4)
  finds every one of the 105 class splits impossible.

**22c. The tests are sound on a known classification.**
- At p = 5 every length outside {1-4, 6-9, 11, 16} has a known collision (2b).
- On 26 such lengths, neither the 3-adic test (12 .. 81, including 27 and 81) nor the 2-adic test
  (12 .. 64, including 32 and 64) excludes any (`b16_soundness_p5.out`).
- The 3-adic test also excludes none of p = 7's collision lengths 39, 48, 51, 60 and 81.

**22d. Prime powers: the law so far.** A prime power l^k with k(l - 1) <= p - 1 is forced:
- l = 2: p = 5 (up to 16), p = 7 (up to 64; 32 and 64 in section 21), p = 11 (128, 256, 512
  proved; 1,024 undecided);
- l = 3: p = 5 (9), p = 7 (27, here), p = 11 (243 proved forced, all 231 splits impossible;
  `b16_local3c_p11.out`).
- Just past the bound the length is not forced: 32 and 27 at p = 5, 128 and 81 at p = 7 have
  collisions; 2,048 and 729 at p = 11 are not excluded.
- For l = 2 the bound is 2^(p-1): exactly the critical binary exponential of section 17, now as a
  statement about which lengths are protected. For l = 3 it is 3^((p-1)/2).
- The one open instance: 1,024 at p = 11. There A can have 8 odd entries, and its moments then
  vanish modulo 8, which defeats the step that closes 64 at p = 7.
- Not a full "if and only if": 25 is forced at p = 7 by the parity theorem, although 5^2 is outside
  the 5-adic bound.

**22e. Where p = 7 stands.**
- Forced, proved: every length below 21, and 22, 25, 27, 29, 32, 36, 43, 50, 57, 64.
- Collision, proved: every other length except the 14 below.
- Open, 14 lengths: 23, 24, 26, 30, 31, 33, 34, 38, 40, 41, 45, 47, 52, 54.
- Class 6 now: forced 6, 13, 20, 27; open 34, 41; collisions from 48.

## 23. The joint search: collisions at 38, 45, 52 and 54 (`b16_joint.py`, `b16_joint_highs.py`)

**23a. The method.**
- Earlier searches fixed the short list and asked for a partner, one short list at a time.
- The joint search makes both unknown: the counts of A on the grid 7·{0..K} and the counts of B
  on a window around it, with the seven equations (count and six moments).
- Lattice reduction rewrites all of it in small numbers, as before. One solve then covers every
  short list in the window at once.
- Solvers:
  - CP-SAT (`b16_joint.py`) finds the known collisions at 37 and 39 in seconds. At 39 it also found
    a new collision that is not symmetric, with the same short list that pairs at 37.
  - HiGHS, a branch-and-cut solver (`b16_joint_highs.py`), finds feasible points faster at the
    open lengths.

**23b. New collisions** (each checked with exact fractions and in Lean, `lean/Collision23.lean`;
in each the seventh mean is the first that differs):

| length (class mod 7) | short list A |
|---|---|
| 38 (3) | (0, 7, 7, 21, 28, 35, 35) |
| 45 (3) | (0, 7, 14, 14, 21, 28, 28) |
| 52 (3) | (0, 7, 14, 14, 14, 21, 28) |
| 54 (5) | (0, 7, 7, 21, 21, 35, 35) |
| 31 (3) | (0, 14, 14, 28, 35, 35, 42) |
| 41 (6) | (0, 14, 14, 14, 28, 35, 42) |
| 41 (6) | (0, 0, 14, 14, 35, 42, 49) |

The last three came from the larger window K = 6 and 7.

**23c. Where p = 7 stands.**
- Forced, proved: every length below 21, and 22, 25, 27, 29, 32, 36, 43, 50, 57, 64.
- Open, 8 lengths: 23, 24, 26, 30, 33, 34, 40, 47.
- Every other length has a collision. By class, with the Lean theorem below:
  - class 1: complete, collisions from 71;
  - class 2: collisions from 37, open 23 and 30;
  - class 3: collisions from 31, open 24;
  - class 4: complete, collisions from 39;
  - class 5: collisions from 54, open 26, 33, 40 and 47;
  - class 6: collisions from 41, open 34.
- Lean theorem `lean/B16SevenFinal.lean` (`collision_by_class`): in each class, every length from
  the threshold above has a collision. Kernel-checked base collisions and the join lemma, no
  search in the proof. All seven new collisions are kernel-checked in `lean/Collision23.lean`.
- HiGHS reports no collision at any of the 8 for every window up to K = 7 (A inside 7·{0..7}, B
  inside [-16, 65]). HiGHS works in floating point, so these "none" reports are strong evidence,
  not proofs. (Audit, section 30: for the most lopsided short lists in that grid the moment bound
  lets B reach about [-44, 93] (short lists with at least 4 distinct values), well beyond the
  window, so the "none" is for the window, not for every short list with entries up to 49. A
  rerun with complete windows: section 31.) Larger windows are running (`b16_highs_par.out`).

## 24. Toward p = 11 (`b16_joint_p.py`, `b16_joint_sym.py`)

**Why one collision matters.** A collision at p = 11 at one length m0 that 11 does not divide
would settle a lot. Joined with copies of the short list (19c), it gives collisions at every
large enough length, because the lengths built from m0 and 11 cover all large numbers. So one
collision proves that at p = 11 only finitely many lengths are forced. So far that is known only
at p = 5 and p = 7.

**What was tried.**
- The joint search for any prime (`b16_joint_p.py`). It reproduces p = 5's collision at 12 and
  p = 7's at 37.
  - At p = 11, lengths 150 and 200, window K = 6 (A inside 11·{0..6}): HiGHS reports none.
  - That window is tight: the short list needs at least 6 distinct values out of 7 grid points.
- The symmetric joint search (`b16_joint_sym.py`): both lists symmetric and both unknown, five
  equations instead of ten. It reproduces p = 7's collision at 39.
  - At p = 11 it ran at the lengths the symmetric law allows: 300 to 780, short-list entries up
    to 88, long-list entries up to the moment bound (about 160).
  - At 300, 350, 400 and 450 the solver reached its 40-minute limit without a solution. That is
    undecided, not "none" (`b16_p11_sym_joint.out`); 500 to 780 are running.
- Lattice reduction takes under a second at these sizes; the time goes into the integer search.

**Where p = 11 stands.**
- Forced, proved: every length below 55 (section 1), the parity lengths (2a), 128, 256, 512 and
  243 (sections 21 and 22).
- No collision is known yet. By the Hilbert-Kamke reading of 16b, collisions should exist at
  large enough lengths, beyond the reach of these searches so far.

## 25. The local-global picture at p = 7, and large searches (`b16_sample_large.py`, `b16_p7_sample_sym.py`, `b16_p11_sample_sym.py`)

**25a. What the Hilbert-Kamke principle predicts (my reading of a known theorem).**
- A collision of length m is a solution of the Hilbert-Kamke system: m unknowns whose power sums
  1..6 take the values (m/7)·S_j(A).
- Wooley (arXiv:2201.02699) proves the local-global principle for this system once the number of
  unknowns is at least k(k+1). With k = 6 that is m >= 42.
- Scale the short list up by t: the targets grow like t^j, the large-target regime of the
  theorem. Then a length m >= 42 can be forced only by a local obstruction, a prime at which the
  equations have no solution.
- Check against the classification:
  - the forced lengths from 42 up are 43, 50, 57 and 64, each excluded by a 2-adic argument
    (2a, section 21);
  - every other length from 42 up has a collision, except 47, where no test at 2, 3 or 7 finds
    an obstruction.
  - So the data agree with the principle.
- Prediction: 47 has a collision, with a short list larger than the windows searched so far.
- Below 42 the principle says nothing. The open lengths 23 to 40 may be places where it fails.
- Not checked here: Wooley's hypotheses for these targets (local solvability at every prime,
  and a nonsingular real solution).

**25b. Large searches (running).**
- p = 7, non-symmetric short lists with entries from 56 to 98, sampled and filtered (20a), with
  a partner search by HiGHS for each: about 40 lists at 33, 34, 40 and 47, no partner.
- p = 7, symmetric short lists with entries up to 280 at 26, 33, 34, 40 and 47 (all allowed by the
  symmetric law). The partner search takes under a second when there is none.
- p = 11, symmetric short lists with entries up to 176 at lengths the symmetric law allows (207 to
  about 1,100). 511 lists so far at 207, 240, 300 and 350, no partner.
- Logs: `b16_sample_large.jsonl`, `b16_p7_sample_sym.jsonl`, `b16_p11_sample_sym.jsonl`.

## 26. Rigor on the searches, and what blocks 47 (`b16_localA.py`, `b16_highs_soundness.out`, `b16_scaled.py`)

**26a. Wooley's theorem, read exactly** (arXiv:2201.02699, Theorem 1.1, k = 6, s >= 42 unknowns).
- The number of solutions equals a real factor times a local factor times X^(s-21), plus a smaller
  error, once the targets are large.
- The real factor is bounded below if the system has a non-singular real solution with positive
  coordinates.
- The local factor is bounded below if the system has a primitive non-singular solution at every
  prime.
- So proving that 47 has a collision this way needs, for one short list scaled up:
  - a non-singular real solution, which is easy;
  - a primitive non-singular solution at every prime. Wooley notes this is not automatic with fewer
    than 2^k - 1 = 63 unknowns, and 47 is fewer.
- That second part is not done here.

**26b. Local tests on single short lists** (`b16_localA.py`).
- For a fixed short list, the six relations of the central form must hold modulo powers of 2, 3
  and 7, with the long list's deviations counted by residue.
- Sound on all six known collision short lists: none is excluded.
- At 47, all 120 short lists checked (entries up to 56, passing the root-of-unity filters) pass at
  2 and 3. The 7-adic test is mostly undecided at this precision.
- So, at the precision tested, a local obstruction does not explain why no partner was found.

**26c. HiGHS's "none" answers are reliable on a test set** (`b16_highs_soundness.out`).
- The 49 short lists with entries up to 28, at lengths 30, 32 and 37, where the exact solver
  (CP-SAT, integer arithmetic) had already decided each case.
- HiGHS agrees in all 144 cases both decided (0 disagreements).

**26d. What this says about 47 (my reading).**
- The short lists searched at 47 are locally fine, and HiGHS's "no partner" is reliable. So the
  absence of partners is a matter of scale: Wooley's count takes over only for larger short
  lists.
- A test of that (`b16_scaled.jsonl`): the 8 short lists of known collisions, scaled by 2 and 3,
  searched for partners at the eight open lengths.
  - First 71 of 128 cases (every scale-2 case, part of scale 3): 67 have no partner, 4 hit the time
    limit, none found.
  - So doubling a short list does not bring new partners at these lengths. If 47 has a collision
    in Wooley's sense, the scale where it appears is larger than 3 times these short lists, or it
    needs a different short list.

## 27. The finite steps for 32 and 64 in Lean (`lean/Forced32and64.lean`)

- The proofs that 32 and 64 are forced (21a, 21b) have two parts:
  - a written reduction from "same six means" to statements about residues;
  - an exhaustive check of those statements.
- The exhaustive part is now checked by the Lean kernel, over every multiset of 7 residues
  modulo 16 for the short list's deviations (about 170,000 lists):
  - `step32`: with 2, 4 or 6 odd entries, no even count N of odd half-steps up to 32 satisfies
    both the fourth-power and the sixth-power relation;
  - `step64even`: the same for 64 when the mean is even;
  - `step64odd`: with an even number of odd deviations, the fourth central moment is even (the
    contradiction in the odd-mean case of 64).
- All three theorems depend on no axioms (pure kernel computation, about 5 minutes).
- The same predicates, run independently in Python, also find no counterexample.

## 28. Higher precision and non-symmetric searches at p = 11 (running)

- Higher precision on the open lengths at p = 7:
  - the 3-adic central test at 3^5 does not exclude 24 or 30 (`b16_local3c_K5.out`); 33 pending;
  - the 2-adic test at 2^7 for 24 and 40 is still running (`b16_local2c_K7.out`).
- Non-symmetric short lists at p = 11 (`b16_p11_sample.py`):
  - 11 entries 11u, at least 6 distinct values, entries up to 154;
  - kept only if they pass the parity and cube-root conditions of the law of 2e for n = 11;
  - lengths 109 to 300, which the parity test leaves open (non-symmetric pairs face the lower
    barrier).
  - First 52 short lists: no partner (all proved partner-free by HiGHS).
- The doubled and tripled known short lists (26d): 80 of 128 cases done, 72 proved partner-free,
  8 undecided, none found.
- The 7-adic central test at precision 343 (`b16_local7c.py`, ranges tightened) cannot even settle
  the proved-forced lengths 8 and 20: the solver ends undecided (`b16_local7c_K3_validate.out`). So
  this tool is not usable at that precision, and no 7-adic claim rests on it.

## 29. A complete written proof that 27 is forced at p = 7 (`b16_m27.py`)

Section 22b proved one case by hand and the other by the exact solver. Both are now by hand.

- Setting: by the class-forcing lemma (22a), all 27 entries of B lie in one class mod 3. Shift so B
  lies in 3Z. In lowest form A does not. The common mean is a 3-adic integer. With deviations d
  (short list) and delta (long list) from it, the six relations read
  sum over B of delta^j = 27 · mu_j, with mu_j = (sum over A of d^j)/7.
- Case 1, the mean divisible by 3 (as in 22b):
  - every delta is 3e, so the sum of e^6 is mu_6/27, and 27 must divide the sum of d^6;
  - a deviation not divisible by 3 has sixth power 1 modulo 9, so the number of such deviations must
    be divisible by 9, and with 7 entries it is 0;
  - then every entry of both lists lies in 3Z, which is not lowest form.
- Case 2, the mean not divisible by 3:
  - every delta lies in the same nonzero class, so delta = e·(1 + 3y), with e = +1 or -1 the same
    for all 27;
  - the relations for j = 1, 2, 3 give: the sum of y is -9; the sum of y^2 is 3·mu_2 + 3; the sum
    of y^3 is e·mu_3 - 1 - 3·mu_2;
  - since y^3 and y have the same remainder mod 3, the sum of y^3 is 0 mod 3, so mu_3 = e mod 3;
  - but on the short list d^3 and d have the same remainder, and the d sum to 0, so mu_3 = 0
    mod 3. Contradiction.
- Checks (`b16_m27.py`): the three identities on 4,000 random lists of 27 deviations; the two
  residue facts (x^3 = x mod 3; units have sixth power 1 mod 9).
- So all three forced lengths that sections 21 and 22 found at p = 7 beyond 2a's (27, 32, 64)
  now have written proofs. Those of 32 and 64 have their exhaustive part in Lean.

## 30. p = 5: the collision side of the classification in Lean (`lean/B16FiveFinal.lean`)

- Section 2b classified p = 5: four means force the length exactly at 1, 2, 3, 4, 6, 7, 8, 9, 11
  and 16.
- Collision side, now a Lean theorem (`collision`): every other length that 5 does not divide has
  a collision. The proof uses:
  - the four base pairs of 2b (lengths 12, 13, 14, 21, one per class mod 5), each kernel-checked;
  - the join lemma, with copies of the short list.
- Forced side:
  - lengths below 10: written proof (section 1);
  - 11: written proof (the parity theorem, 2a);
  - 16: two independent computer proofs, the exact 2-adic test at level 7 (2b) and the central
    2-adic test (21d).
- So p = 5 is complete, with its collision half kernel-checked. p = 7 has the same structure,
  except for its 8 open lengths.

## 31. The joint search with complete windows (`b16_complete.out`)

- Section 23's windows for the long list were too narrow for lopsided short lists (audit in 23c).
  The complete window for each grid is the union of the moment bounds over every short list in
  it with at least 4 distinct values: [-30, 65] for K = 5, [-37, 79] for K = 6, [-44, 93] for K = 7.
- Results (HiGHS):
  - K = 5, 6 and 7: no collision at any of the 8 open lengths (24 runs, all "Infeasible").
  - So no short list with entries up to 49 (in units where A lies in 7Z, least entry 0, at least 4
    distinct values) has a partner at 23, 24, 26, 30, 33, 34, 40 or 47.
- With complete windows, each "no collision" covers every short list in the grid (least entry 0,
  at least 4 distinct values). It rests on HiGHS, which works in floating point. Its "no partner"
  agreed with the exact solver in all 144 test cases (26c).

## 32. A short proof that p = 5, length 16 has no collision (open item 4; `b16_p5_m16.py`)

**Theorem.** No list of 16 rationals has the same four power means as a nonconstant list of 5
rationals.

**Proof.** Scale to integers and take lowest form for 2: if every entry of both lists has one
parity, shift and halve, which keeps the means equal and ends because the lists are not constant.
1. Parity (2a): 5·E_b = 16·E_a modulo 32, and E_a is odd, so E_b = 16 or -16. All of B has one
   parity. Shift by 1 if needed, so B is even. Then A has r >= 1 odd entries.
2. The common mean mu = S1(A)/5 is a 2-adic integer with the parity of r. Write d = a - mu and
   delta = b - mu. Equal means say sum over B of delta^j = 16 · mu_j, with mu_j = (sum over A of
   d^j)/5, for j = 1..4.
3. If mu is odd:
   - every delta is odd; write delta^2 = 1 + 8t;
   - the relations for j = 2 and 4 give mu_4 = 2·mu_2 - 1 + 4·(sum of t^2), so mu_4 is odd;
   - but d is odd exactly where a is even, so A has 5 - r odd deviations, an even number, and
     mu_4 = (sum of d^4)/5 is even. Contradiction.
4. If mu is even, r is 2 or 4, and every delta = 2e. The relations become: the sum of e^j equals
   2^(4-j)·mu_j. Let N be the number of odd e.
   - j = 4: odd fourth powers are 1 mod 16 and even ones 0, so N = 13·r mod 16.
   - j = 2: N = 0 mod 4. With r = 2, N = 10 mod 16, impossible; so r = 4 and N = 4 mod 16.
   - j = 2, mod 8: N + 4·gamma = 0 mod 8, with gamma the number of e that are 2 mod 4. So gamma is
     odd.
   - j = 3: odd e have e^3 = e mod 8, and even ones give 0. So the sum of e^3 equals the sum of the
     odd e, which is minus twice the sum of the halves of the even e. That sum is odd (gamma is
     odd), so the sum of e^3 is 2 mod 4, and mu_3 is odd.
   - On A: with r = 4 there is one even deviation h, and the sum of d^3 equals the sum of the odd d
     mod 8, which is -h. So mu_3 is even. Contradiction.

**Checks** (`b16_p5_m16.py`):
- the parity step;
- the identity in step 3 (3,000 random lists of 16 odd deviations);
- all residue facts;
- step 4 on every pattern of A's deviations modulo 16;
- the B-side claim of step 4 on 3,000 random lists.

The machine proofs agree: the exact 2-adic test at level 7 (2b), and the central test (21d).

## 33. The parity decoder with no extra mean (open item 3; `b16_decoder_J.py`)

**Theorem (odd lengths).** Let the candidate lengths be odd and pairwise without common factor,
with L·L' < 2^J for every pair: exactly the range where the parity theorem (2a) says J means
force the length. Then this decoder, reading only the J means, returns the length of every
nonconstant rational list of a candidate length.
1. From the means, compute the central moments up to J.
2. Scale: k is the largest kappa for which E[C(z/2^kappa, j)] has an odd denominator for every
   j = 1..J. Here z is an entry minus the mean, and each expectation is a fixed combination of
   central moments.
3. g = the sum over j = 0..J of (-2)^j · E[C(z/2^k, j)].
4. Answer the candidate L for which g·L, reduced to the range (-2^J, 2^J], is odd and smaller than
   L in size.

**Proof.**
- Write the list as c + 2^k·v, with k the largest exponent that makes every v a 2-adic integer;
  then the v do not all have one parity. Let o be the number of odd v.
- The mean of v has odd denominator L, so it is a 2-adic integer, and w = v - mean(v) is a 2-adic
  integer for every entry.
- Step 2 finds k:
  - at kappa = k every w is a 2-adic integer, so the test passes;
  - passing at kappa implies passing at kappa - 1 (2d's argument);
  - at kappa = k + 1, write E[(1+t)^(w/2)] = A(t) + (1+t)^(1/2)·B(t), with A and B 2-integral and
    B(0) the share of entries whose w is odd, c/L with 1 <= c <= L - 1;
  - 2d's descent then makes 2^J divide c, impossible since c < L < 2^J.
- Step 3: the sum over all j of (-2)^j·C(w, j) is (1 - 2)^w = (-1)^w. The terms past J are
  divisible by 2^(J+1), so g = E[(-1)^w] = +-E/L modulo 2^(J+1), where E = L - 2o is odd and
  smaller than L in size. So the true L passes.
- Step 4: if another candidate L' also passed with an odd F', then +-E·L' = F'·L modulo 2^(J+1).
  The two sides differ by less than 2·L·L' < 2^(J+1), so they are equal. Then L divides E, which is
  impossible.
- Why the extra mean goes: 2d measures each entry against another entry, to remove the unknown
  shift, and that squares the balance E/L. Measuring against the mean keeps it linear, because the
  mean of an odd-length list is a 2-adic integer.

**Checks** (`b16_decoder_J.out`):
- 6,000 random rational lists, with a hidden scale and shift, for ten pairs of odd lengths, each at
  the smallest J with L·L' < 2^J (for example 7·9 = 63 < 64 and 11·23 = 253 < 256): no wrong answer.
- One mean below the range, no collision was found in small boxes for (3, 5), (3, 7), (5, 7) and
  (3, 11). So whether J is the true minimum is not shown.

**Even alternative lengths:** done in the parallel lane (commit 001d606, `prime/README.md`). It tests
one odd length n against alternatives m, with condition (*): no even a, 0 < a < n, and b with
m·a = n·b mod 2^J. It uses the same centering on the mean and needs no extra mean. That covers 2d's
even case (for example (11, 56) with J = 10).

## 34. Same-length lists sharing k power means: size k + 1 (`lean/IdealPTE.lean`); B15's N(8) itself stays open

**Correction (made in the same pass, after section 36's source was read).** B15's N(8) is about the
equal-product problem: positive lists with equal geometric means (the log tie), equal power means
1..k-1, and a first difference at power k. The ledger's entries 55 and 56 show this: the
equal-product transform, and the real minimum Prod(t - i) + small·t, which keeps the product fixed.
The parallel lane reads it the same way ("9 through 12 per side"). The result below drops the
product condition, so it does not settle N(8). It stays as a true result about the product-free
version.

**Question answered here (the product-free version).** n(k) is the least size of two different lists
of rationals, of equal size, with the same first k power means. The record gave k + 1 <= n_Q(k) <= k(k - 1) and
9 <= N(8) <= 12. Scaling makes the question one about integers, so it is the Prouhet-Tarry-Escott
problem, and size k + 1 is its "ideal" case.

**Lower bound (written proof).** Suppose two lists of size n <= k have the same power sums 1..k.
Newton's identities then give them the same elementary symmetric functions e_1..e_n. So they have
the same polynomial (t - a_1)...(t - a_n), and they are the same list. So n_Q(k) >= k + 1.

**Upper bound = lower bound for k = 1..9 and k = 11 (Lean).** `lean/IdealPTE.lean` checks one pair
of different lists of size k + 1 with equal power sums 1..k for each of these k. For k = 8 it is
Letac's 1942 pair:
  {0, 24, 30, 83, 86, 133, 157, 181, 197} and {1, 17, 41, 65, 112, 115, 168, 174, 198}.
So, without the product condition, the least size is 9 for 8 means, and k + 1 for k <= 9 and k = 11.

**k = 10 and k >= 12: open.** This is the open ideal Prouhet-Tarry-Escott problem. No pair of size
11 is known, and none of size 13 or more. The published searches (Borwein, Lisonek and Percival,
Math. Comp. 2003; "Ideal solutions in the Prouhet-Tarry-Escott problem", Math. Comp. 2024) found
none in their ranges. So the record's claim "n_Q(k) = k + 1 in general" is a famous open problem,
not something to settle here.

**B15's question (with equal products): still 9 <= N(8) <= 12.**
- Lower bound: the product and the power sums 1..7 fix e_1..e_7 and e_n. At n = 8 that is every
  e_i, so n >= 9.
- At n = 9 a collision means two monic degree-9 polynomials with 9 positive rational roots each
  that differ only by c·x: f(x) - g(x) = c·x. This is a "linear-term" variant of the ideal
  Prouhet-Tarry-Escott problem.
- Whether such a pair exists is not settled here.

**In the algorithm's terms:**
- The record is the first k power means, at a fixed length.
- Below size k + 1 there is no collision: the record determines the list.
- At size k + 1 a collision is proved for k <= 9 and k = 11.

## 35. The crossover at nine, proved for every m (open item 6; `f18_best_count_proof.py`)

**Theorem.** For the chain of sections 4 and 5 (J on {0..m}, started at m, compared with pi), the
best single stopping count is 2m - 1 for m <= 8, and exactly 2m, uniquely, for every m >= 9.
Also, 2^m times the best distance tends to 2C/3, and the best distance divided by the stationary
distance tends to 2/3 (C = 1/prod(1 + 2^-r) = 0.41942...).

**1. The chain solves exactly (proved).**
- One step sends x^j to mu(x)·x^j + nu(x)·(x/2)^j, with mu(x) = 1/x + (1 - x)/2^(m+1) and
  nu(x) = (x + 2)(x - 1)/(2x). This holds at j = 0 and j = m too, because the missing moves have
  probability 0 there.
- So a law with generating function R(x) goes to mu(x)R(x) + nu(x)R(x/2).
- For k = 0..m, the polynomial R_k(x) = prod_{i<k}(x - 2^i) · prod_{i=1..m-k}(x + 2^i) is multiplied
  by Lambda_k = 2^-k - (2^k - 1)/2^(m+1). The proof is a direct computation: R_k(x/2)/R_k(x) =
  2^-m (x - 2^k)(x + 2^(m+1-k)) / ((x - 1)(x + 2)).
- The start is x^m = sum of c_k R_k, with
  c_k = [m choose k]_2 · (2^(m+1-k) + 2^k)/(2^(m+1-k) + 1) / (prod_{i<k}(1 + 2^i) · prod_{i=1..m-k}(1 + 2^i)).
  - Proof: x·R_k(m-1) = a·R_k(m) + (1 - a)·R_(k+1)(m), with a = 2^k/(2^k + 2^(m-k)).
  - So the c_k follow a Pascal rule with weights a and 1 - a. The closed form satisfies that rule;
    with X = 2^k, Y = 2^(m-k) this reduces to the identity
    (XY - 1)(2Y + X) = X(Y - 1)(2Y + 1) + Y(X + 2)(X - 1).
  - So the c_k are a probability distribution.
- The law at count t is the sum of c_k·Lambda_k^t·R_k. Checked exactly against the chain for
  m = 1..22.

**2. Two slow parts and a small rest (proved).**
- k = 0 is the stationary law.
- k = 1 (eigenvalue about +1/2) and k = m (eigenvalue about -1/2) are explicit multiples of
  (x - 1)·sigma(x) and (1 - x)·sigma(-x), with sigma the stationary law for m - 1. Each starts with
  weight about 2^m.
- Every other k has |Lambda_k| <= 2^-min(k, m+1-k) and c_k·||R_k|| <= [m choose k]_2·f. Together
  they have total size at most 0.91·4^-(t-m).

**3. The limit (proved).** Write t = 2m + s and e = (-1)^(m+s). 2^m·dTV tends to F(s), the sum of
the positive parts of

    (1 - 2^-(s+1))·(pi_j - pi_(j-1)) + e·(2^-s / 6)·(-1)^j·(pi_j + pi_(j-1)).

- At s = -1 (count 2m - 1), the +1/2 part cancels the stationary gap exactly (1 - 2^0 = 0). The
  -1/2 part stays alone, and F(-1) = 1/3.
- At s = 0 (count 2m), half the gap remains, and one sixth of the alternating part adds to it.
  F(0) = 2C/3 = 0.27961, for both signs e.
- F(s) >= C(1 - 2^-s/3) >= 5C/6 for s >= 1, and F(s) >= C·2^|s|/3 for s <= -2.
- So every other count is worse by at least (1 - 2C)/3 = 0.0537 in the limit.

**4. Explicit error bound (proved; `f18_best_count_proof.out`).**
- |2^m·dTV_t - F(s)| <= Delta_m(s). Delta_m(s) collects 6.5·2^-m (the stationary gap beyond first
  order), the drift of the two eigenvalues from ±1/2, 0.91·4^-(t-m) (the rest), and 4·2^-m (sigma
  against pi).
- The margin is positive for every m >= 11: 0.0155 at m = 11, 0.0537 from m = 30 on. It is computed
  to m = 1000; beyond that every term only shrinks.
- Counts t <= m + 3 are handled by monotonicity: the distance to the stationary law never
  increases, and the stationary law is within 2^-m of pi.
- Against the true values for m = 12..40, the error never exceeds 0.53 of the bound.

**5. m <= 10 (exact).** Exact distances for every count up to 6m + 40. Every later count is excluded
by the stationary distance minus the spectral rest. Result: 2m - 1 for m = 1..8, and 2m for m = 9, 10.

## 36. Exact attainment for every m: proved in a parallel lane, replayed here (open item 5)

Source: commit 001d6062b96e65a5a903e5438b6f6a3e9ea1a902 of this repository (another branch, 29 Dec),
folder `new/open-exploration-20261228/beal` (`Proof.md`, `Windows.py`, `Bounds.lean`). Found through
the Drive synthesis `Obelisk-Dec21-continuation-SYNTHESIS-20261230.md`, section 3.

- **Its claim.** For every m, an independent rational law on the counts 0..2m gives exactly pi
  conditioned on J <= m. So the optimal distance is d(m) = pi(J > m), and
  -log2 d(m) = (m+1)(m+2)/2 + log2(P_inf/C) + O(2^-m). It is a computer-assisted proof:
  - written spectral and clipping arguments;
  - 3,317 integer inequalities, each standing for a range of sizes;
  - the last implication (trivial kernel, positive solution) in Lean.
- **Its method.** It matches all m + 1 spectral values at once, with powers spaced by four and
  neighbouring odd powers. That is the route section 6 item 5 pointed to (block structure); the
  square choice m..2m fails, as noted there.
- **Agreement with section 35.** Its eigenvalues lambda_r = 2^-r - 2^(r-m-1) + 2^-(m+1) and its
  one-step transform of z^j are the same as section 35's Lambda_k and mu, nu. The two lanes found
  the same exact spectrum independently.
- **Replayed here** (scratch copy, python-flint, Lean 4.37.1):
  - `Bounds.lean` checks with no custom axiom;
  - `Budget.py`: the shorter-budget obstructions for m = 2..5;
  - `Cross.py`: all spectral targets agree for sizes 1..40;
  - `Windows.py`: 3,317 rows, bound 7, least margin 0.0446 > 0.044, as its log says.
  The written §1 to §4 of its `Proof.md` were read here but not re-derived line by line.
- **Its open point:** the least number of counts in the support lies between 3m/4 - O(log m) and
  m + 1.

Together with section 35, both B05 questions of section 6 (items 5 and 6) now have proofs for
every m.

## 37. The cylinder for every power of two, one tick (open item 8; from the Drive backfill)

Source: `Codex-sharp-full-uniform-one-turn-cylinder-20261226.md` and its zip, in
`5-conversations/20261231-drive-recovery-backfill/`. It is a construction by the recovery effort,
26 Dec, which answered section 7g's open case. Separately, `Codex-Beal-Fork-successor-cylinder-qualification-20261225.md`
qualified 7g.

**What it claims.**
- The bound is one actor turn per tick, with every case equally likely and any partition of the
  cases into sites (cosets or not). One turn moves half the cases, which gives the sharp tick:
  - n/(8(n-1)) for the cylinder (1/7 at n = 8);
  - n/(4(n-1)) for the n-step path (2/7 at n = 8).
- A counting construction attains these sharp ticks:
  - two commuting actors (turns about e0 and e2);
  - cases grouped by which actors move them: singletons, A-pairs, B-pairs, squares;
  - each moving group assigned to one edge of the site graph.
- Results:
  - the n = 8 path on GF(2)^6 at tick 1/4, and on GF(2)^8 at the sharp tick 2/7;
  - the n = 8 cylinder on GF(2)^16 at 1/7;
  - every power of two n >= 8 at n/(8(n-1)), by a rounding argument, in a large enough space.
  None of the blocks are cosets.
- Being a power of two is necessary: site (0,0) has mass 1/n^3, which must have a denominator
  dividing 4^m.
- **Limits it keeps.**
  - The host's own tick, 1/4, is beyond one elementary turn per tick for n >= 3.
  - Two ticks without a reset cannot match. The two actors commute and are involutions, so the
    block containing 0 keeps a positive two-tick excess. For n = 8: return 1409/1568 actual
    against 55/147 for the square.

**Checked here.**
- `cylinder_path8_check.py` (own code, built only from the counts the report publishes): the
  n = 8 path on GF(2)^8 at tick 2/7 is exact in every one-tick entry, and none of the 8 blocks is
  a coset.
- `cylinder_two_tick_check.py`: the two-tick mismatch on 7g's own n = 2 construction (above).
- Not run here: the report's own script (`verify_sharp.py`), and the n = 8 cylinder on GF(2)^16
  (65,536 cases). The rounding proof for all powers of two was read, not re-derived line by line.

**So item 8 is answered for one tick**, for every power of two, with sites that need not be
cosets. A single process over many ticks, with no fresh draw inside the site, is impossible for
these commuting two-actor mixtures. That is the honest form of 7g's reading.

## 38. Corrections from the Drive backfill (31 December)

The recovery effort's reports of Dec 24 to 28 (`5-conversations/20261231-drive-recovery-backfill/`)
audited this folder. Three of their points were checked here and are corrected:

1. **The algorithm demo (section 15, `algorithm/run_algorithm.py`).** Source: `INDEPENDENT-AUDIT.md`
   and `README(20261226-032416).md`.
   - Its reading-I rounds fired positive pairs again that earlier rounds had already performed.
   - It added the widths of the profile classes. The comparisons already separate the classes, so
     one added record can reuse its labels in every class, and the largest class decides.
   - Fixed and rerun: 6, 48 and 2,112 new traces; classes of 3, 19 and 723; least widths 2, 5 and
     10 bits (was 21 and 903; 6, 15 and 30).
   - Checked by hand: round 2 has 54 positive ordered pairs, 6 already performed, leaving 48, so
     3 + 16 = 19 per class.
   - The conclusion stands: the width grows without bound.
2. **The status of the readings and premises (9c, 11, 11b, 14o; `START-HERE.md`).** Billy, 28
   December, recorded in this repository's notes: "force everything with math and logic there are
   no adopted laws".
   - Reading W (F2 witnessed), reading I, P1 and P2 are named ingredients.
   - P2's 24 December adoption was conditional, and the condition (grounding in the framework and
     .obl) was found unmet on 25 December. This folder's 9c had kept calling it adopted, and the
     parallel lanes flagged the conflict ("Preserve the disagreement").
   - The Lean results are unchanged; only their description changes. They hold for the
     session-built round process, given those ingredients. They are not theorems of the register:
     its traces are ordered single acts (F20), and D7 requires a tie-break.
3. **The cylinder reading of 7g.** One tick only (section 37).

Also recorded by those reports and consistent with this folder:
- `lean/PairLaw.lean` does not show that an arbitrary formulation allows only those leaves, nor
  that the execution policy cannot read history (14m already says so).
- `lean/Grown.lean`'s new anchor W is a conditional extension: its choice is not derived from the
  old comparison and the turn.
- "timeout or UNKNOWN is not exclusion" (B16-STATE already marks solver runs that way).

The rest of the backfill is summarized in `DRIVE-FOLD-IN-20261231.md`.

## 39. The open p = 7 lengths: the 7-adic picture, and the local-global route for 47

**39a. No 7-adic argument can force an open length (proved).**
- Translate A into the class 0 mod 7. The prime theorem's argument (section 1) then gives more
  than it states. B's counts c_r in the nonzero classes satisfy r·c_r = κ mod 7 for one constant κ.
  - If κ ≠ 0 (shape I), the counts mod 7 are a permutation of 1..6. That costs at least 21
    entries, which is where 21 = p(p-1)/2 comes from.
  - If κ = 0 (shape II), every count is a multiple of 7. At most two occupied classes are ruled out
    mod 49.
- Shape I occupies all six nonzero classes. At each deeper 7-adic level the top digit of each
  class's sum is a new free variable: six unknowns against at most five equations (rows k r^(k-1)).
  So shape I is solvable at every 7-adic level, for every length with room for 21 nonzero-class
  entries. The A-side condition mod 7 is met by one entry of A' at s = -κ/m and six at 0.
- Both shapes occur in the known collisions: 31, 37, 38, 41, 45 and 54 use shape I; 37, 39, 41, 52
  and 71 use shape II with four or more classes (`b16_highs_found.json` and the Lean base pairs,
  tabulated this pass).
- So the eight open lengths are not 7-adically obstructed. If one is forced, the reason is at
  another prime, or global.

**39b. Length 47 by Wooley's theorem: the framing is right.** With A fixed, a partner of length 47
is a solution in non-negative integers of x_1^j + ... + x_47^j = n_j (j = 1..6), with
n_j = (47/7)·S_j(A). That is the Hilbert-Kamke system of arXiv:2201.02699, Theorem 1.1 (k >= 3,
s >= k^2 + k = 42; read exactly this pass). Scaling A by t makes the targets large.
- The theorem gives a partner for large t once the system has:
  - a non-singular real solution with positive coordinates;
  - a primitive non-singular p-adic solution at every prime.
- Scaling by t prime to the finitely many bad primes, and translating, keeps those local
  solutions and their densities.
- (Checked this pass: the paper's section 7 remark on coefficient systems with total 0 does not
  apply here, because A is fixed.)

**39c. Local solutions: what is certified.**
- **p >= 79, any A.** By Weil's bound the full 47-variable system has at least
  p^41 - 5^47·p^23.5 points mod p. Fewer than p^5·5^47 of them have five or fewer distinct
  coordinates, so for p >= 79 there is a point with six distinct coordinates. The Jacobian minor
  6!·V is then a unit, and Hensel's lemma lifts the point.
- **The symmetric short list A_c = 7·{0, +-1, +-2, +-3}**, with symmetric B = {0, +-y_1..y_23}
  (three even equations), certified exactly (`b16_m47_local.py`, `.json`, `.out`):
  - p = 5 mod 5^3 (minor valuation 1);
  - p = 7 and every p from 11 to 73 mod p (minor valuation 0).
- **But A_c cannot be used.**
  - It has no 3-adic partner of length 47 at all: `local_ok` (residue counts, exact solver) reports
    INFEASIBLE mod 3^3.
  - Symmetric long lists are impossible for it mod 2^6 and mod 3^3, by exact reachability
    (`b16_m47_symmetric_dp.py`, `.out`).
- **Other short lists at 47** (`local_ok`, exact solver, 120 s each):
  - 7·(0,2,2,3,4,4,6): INFEASIBLE mod 3^4;
  - 7·(0,0,2,2,5,6,7): INFEASIBLE mod 2^7;
  - 7·(0,2,2,4,5,5,6) (the length-31 short list): INFEASIBLE mod 2^7;
  - 7·(0,0,1,1,2,3,4) and 7·(0,1,1,2,3,3,4): pass mod 2^7, undecided mod 3^4;
  - five more short lists of known collisions: undecided at 2^7 or 3^4 within the time given.
  - The binomial-basis search for 7·(0,0,1,1,2,3,4) was undecided mod 3^4, 3^5, 3^7, 2^9, 2^12
    and 2^15 (240 s each).
  - So local solubility at 2 and 3 depends strongly on A. Section 26b's "all 120 pass" was tested
    only mod 2^6 and 3^3.
- **The p-adic join** (an integer partner of length m1 plus a p-adic piece of length 47 - m1) found
  nothing in 20,000 trials per case at 2, 3 and 5 (`b16_m47_join_search.py`). The pieces are
  shorter than 21, and many such lengths are p-adically impossible; at 2, for example, (*) rules
  out 8, 9 and 10.

**39d. Two tools for finishing it.**
- **The 3-adic cube-root law (proved).** Normalize by the largest power of 3 shared by all
  differences. Then 7·F_B - m·F_A lies in (1 - w)^7 = 27(1 - w) in Z[w], where F_S counts the
  entries of S by class mod 3. It follows from (X - 1)^7 dividing D(X) (section 2e), evaluated at
  a cube root of unity.
  - At p = 7 it excludes only m = 1..6, 10, 13 and 20, and no known collision
    (`b16_omega_law.py`).
  - Every open length passes it.
- **The binomial basis.** Write the equations as sum_B C(x, j) = (m/7)·sum_A C(a, j). On the core
  0..5 the Jacobian minor is V/(0!·1!·2!·3!·4!·5!) = 1. The Taylor coefficients have denominators
  dividing 6!. So p-adic Newton converges from a solution mod p^K with K = 2·d1 + v_p(6!) + 1,
  where p^d1 bounds the denominators of the inverse Jacobian: K = 15 at 2, 7 at 3, 4 at 5
  (`b16_binom_core.py`). The power basis needs 2^25, 3^11 and 5^5. (A written argument; not
  formalized.)

**39e. Where 47 stands.**
- Its existence proof is reduced to one finite certificate: a short list A with a solution mod 2^15
  and mod 3^7 in the binomial basis (core 0..5 present). Then:
  - the p >= 5 certificates are redone for that A (scripted, as in 39c);
  - a real non-singular positive solution is certified (Kantorovich).
- Not done: the solver did not decide mod 3^4 within the time given for the candidates tried.
- **A reading, not a proof.** Per short list, the number of partners with entries up to X behaves
  like X^26·J·S/47!, which reaches 1 only around X = 150 to 300. The complete searches stopped
  at entries of 49, which would explain why they found nothing.

**39f. A p-adic solver for the certificate: built, not yet strong enough (superseded: section 40 finishes the certificate another way)** (`b16_padic_z3.py`,
`b16_padic_lattice.py`, `b16_padic_solver.py`; tested this pass).
- **Bit-level (z3).** The whole system (47 entries, six power sums mod 2^E) as bit-vectors. It
  found a solution for 7·(0,0,1,1,2,3,4) mod 2^7 in 12 s, and timed out at 2^10 (300 s). Plain bit
  arithmetic does not scale to the 2^25 Hensel needs.
- **Lattice plus CP-SAT on value counts.** Lattice reduction gives a particular solution and a
  short kernel. It fails even on the case z3 solved: a count vector with 41 entries spread over
  about 100 values is not short in the lattice sense.
- **Residue tree** (`b16_padic_solver.py`).
  - Split by residue mod p. Each class's moments solve an exact linear system over Z/p^N (its
    Smith-form solver passed 300 random tests), with every solvable count vector enumerated.
  - It solves random solvable instances at low precision (3 of 6 at p = 3 mod 3^4), not above.
  - The reason, found by instrumenting it: after the parent's solve, each child's targets must
    themselves satisfy Fermat-type congruences (at p = 2 all the sums of powers must share one
    parity), and random kernel choices break these about 31 times in 32. So the tree must be
    solved several levels at once: an integer program over the counts of the residue tree, not
    level by level.
- **Next step:** that joint formulation, then the certificate (mod 2^25 and 3^11, or 2^15 and 3^7
  with the binomial lemma) for a short list that passes the low-precision screens.

## 40. Length 47 at p = 7 is a collision length (by Wooley's theorem, as read; `b16_m47_wooley_cert.py`)

**Result.** Every hypothesis of Wooley's Theorem 1.1 (arXiv:2201.02699, as read in section 39) is
certified for one explicit short list
A = [2767153280458, 4265738834014, 8457585540740, 4010404810664, 7868443340471, 4840957730357,
8282954553209] (all divisible by 7). So for every large t coprime to 2·3·5·…·73, the list tA has a
partner B of 47 non-negative integers with the same power means 1..6. **47 is a collision length.**
- This proves existence only. B is not written down, and its entries are very large.
- It rests on two things not checked here by machine: Wooley's theorem as read, and the Weil count
  for p >= 79 (section 39c, a written argument).
- The open lengths at p = 7 are now 23, 24, 26, 30, 33, 34, 40. All are below 42 = 6² + 6, where
  Wooley's theorem does not apply.

**40a. The certificate at each prime needs no precision bound.**
- Take 41 entries of B as integers. The other 6 are the roots of the degree-6 polynomial whose
  power sums are the exact residual n_j − Σ_free b^j (Newton's identities).
- If all 6 roots lie in Z_p, each certified by Hensel's lemma (v(F(x)) > 2v(F'(x))), and they are
  pairwise distinct, then B solves the system exactly in Z_p.
  - It is non-singular: 6 distinct coordinates give Jacobian rank 6.
  - It is primitive: some entry is a p-adic unit.
- This replaces the lifting solvers of 39f. Those had to reach a fixed precision (2^25, 3^11). This
  one only asks that a polynomial split, which is an open condition, so random trials find it.
- The same test over the reals gives the real hypothesis: 41 positive rational entries, and a
  residual polynomial with 6 distinct positive real roots, counted exactly (squarefree, Sturm).

**40b. A is free at each prime, and the moment law fixes the class structure.**
- A p-adic solution (A, B) with B non-singular survives when A moves slightly (Hensel). So the local
  question is joint: draw A together with B's free entries.
- p = 3: 47/7 ≡ −1 mod 27, because 47 + 7 = 54 = 2·27. So the 54 entries of A and B together have
  every binomial moment up to degree 6 divisible by 27. At a cube root of unity this forces all
  three class counts to agree mod 27 (proved): 18+18+18, 9+9+36, 0+27+27 or 0+0+54.
  - The exact joint test mod 3^4 (b16_local3c) leaves only 0+27+27 (A 2+5, B 25+22).
  - The symmetric and small short lists of section 39 all fail here.
- p = 2: the parity law (∗) gives A 4+3 and B 36+11 (7·36 − 47·4 = 64).
- Drawn inside these structures, about 1 trial in 280 gives an exact 3-adic certificate (357 in
  100,000). About 1 in 88 gives an exact 2-adic one (682 in 60,000). 50 of the 3-adic ones were
  re-checked separately to 3^55.

**40c. One A for every prime.**
- A certificate stays valid when A moves by a high enough power of p. So A is put together by CRT,
  entry by entry: the 3-adic hit's A mod 3^14, the 2-adic hit's A mod 2^18, and 0 mod 7. Both
  certificates were then re-checked on the combined A, and both hold.
- p = 5, 7, 11, …, 73: random free entries until the residual polynomial splits. The first
  certificate came after 33 to 30,403 trials, depending on the prime.
- p >= 79: the Weil count (section 39c), for any short list.
- Real: the residual polynomial is squarefree with 6 positive real roots, and the 41 free entries are positive.
- `b16_m47_wooley_recheck.out`: a separate check reads the saved certificates. At every prime it
  confirms the six equations to the stated power, the separation of the roots, and a unit entry.

**40d. Why the scaled family is enough.** Wooley's asymptotic needs the targets to grow. Take
n_j(t) = (47/7)·S_j(tA) with t coprime to every prime up to 73.
- At those primes, tB is a solution of the same kind, and the local density does not change
  (x -> tx is a bijection of Z_p^47).
- For p >= 79 the Weil count holds for any targets.
- The normalized real system does not depend on t.
- So J and S stay bounded below, and the count of partners is positive for all large such t.

## 41. The seven open p = 7 lengths have no local obstruction (`b16_open_local.py`)

**Result.** For each of 23, 24, 26, 30, 33, 34 and 40 there is an explicit short list A (7 entries,
all divisible by 7) whose partner system Σ_B b^j = (m/7)·Σ_A a^j (j = 1..6) has a non-singular
solution B of length m:
- over the positive reals;
- over Q_p for every prime p.
The lists and all certificates are in `b16_open_local_m<m>.json`.
- So no local argument can force any of these lengths: no congruence modulo any prime power, and
  no sign or size argument. A proof that one of them is forced must be global.
- This does not give a collision. All seven lengths are below 42, where no local-global theorem
  is known. Forced and collision both stay possible for each.
- It rests on Weil's bound for character sums (a written argument, below). Everything else is
  exact computation, re-checked separately (`b16_open_local_recheck.out`).

**41a. Method: section 40, for any length.**
- p = 3: joint search (A free) over every class split the cube-root law allows, up to x -> ±x + c.
- p = 2: joint search over the parity splits with m·a_even ≡ 7·b_even mod 64.
- p = 5: joint search over the class splits that the law at a fifth root of unity z allows,
  7·F_B(z) ≡ m·F_A(z) mod (1 − z)^7, up to x -> ux + c. This is new:
  - With a random A, length 23 got no 5-adic certificate in 2 million tries. With A following
    the law (for 23 and 24: all seven entries in one class mod 5), one came within 1 to 7 tries.
    So at 5, as at 2 and 3, the short list matters.
  - When 5 divides m (length 30), every target is 0 mod 5. The Vandermonde matrix mod 5 then
    makes every class count of B a multiple of 5. Random free entries cannot meet that, which is
    why the first run at 30 failed.
- A is combined by CRT (mod 3^14, 2^18, 5^12, and 0 mod 7). The 2-, 3- and 5-adic certificates are
  re-checked on the combined A.
- Every prime from 7 up to the Weil point P0(m) is certified explicitly, with random free entries
  until the residual polynomial splits.

**41b. The Weil point for a general length.**
- For p ≥ 7, count points mod p with additive characters. Each one-variable sum Σ_x ψ(f(x)), with
  1 ≤ deg f ≤ 6, has size at most 5√p (Weil). So the system has at least p^(m−6) − 5^m·p^(m/2) points mod p.
- At most 5^m·p^5 points have five or fewer distinct coordinates.
- So once p^(m−6) > 5^m·(p^(m/2) + p^5), some point has six distinct coordinates. The Jacobian
  minor 6!·V is then a unit, and Hensel's lemma lifts the point.
- From (m/2 − 6)·log p > m·log 5 + log 2 on, this holds for every larger p.

| length | P0 | primes below P0 certified explicitly |
|---|---|---|
| 23 | 950 | 161 |
| 24 | 702 | 126 |
| 26 | 436 | 84 |
| 30 | 231 | 50 |
| 33 | 169 | 39 |
| 34 | 155 | 36 |
| 40 | 105 | 27 |

**41c. What this means for the search.**
- The expected number of partners with entries up to X grows like X^(m − 21), a positive power
  for every open length. Here every local factor of that count is now known to be positive.
- The complete searches (section 31) stopped at short-list entries up to 49.
- So the evidence now points towards collisions with larger short lists, not towards forcing.
  This is a reading, not a proof.

## 42. Explicit partners: 40 is a collision length, and 47 has an explicit partner (`b16_hunt_pipeline.py`, `lean/B16SevenHunt.lean`)

**Results** (exact; kernel-checked in Lean):
- **Length 40:** A = [0, 0, 14, 21, 42, 42, 56],
  B = [-7, -1, 0, 0, 2, 2, 3, 3, 3, 3, 3, 6, 6, 6, 11, 12, 14, 15, 29, 29, 29, 29, 29, 29, 32, 33, 33, 41, 42, 44, 44, 48, 50, 53, 53, 53, 53, 53, 53, 60].
  So class 5 has collisions from 40 on (was 54), by joining copies of A (`class5_from_40`).
- **Length 47:** A = [0, 0, 14, 14, 14, 35, 56],
  B = [-3, -1, -1, -1, -1, -1, 0, 0, 0, 2, 3, 6, 6, 6, 6, 6, 9, 11, 11, 11, 14, 14, 14, 14, 14, 14, 15, 15, 15, 18, 18, 23, 23, 26, 26, 27, 29, 35, 42, 42, 50, 51, 57, 57, 57, 57, 57].
  This makes section 40 constructive; Wooley's theorem is no longer needed for 47.
- A few entries of B are negative. Adding 7 to every entry of both lists keeps the means equal
  and A divisible by 7, so both are collisions in non-negative integers too.

**Method.**
- The joint program over A and B together (section 23) did not finish at K = 8 in 10 minutes.
- So the work is split:
  1. List the short lists A = 7·A' with A' in 0..K, both 0 and K present, up to reflection.
  2. Keep those whose class counts are allowed by the laws at 3 (cube root), 2 (mod 64) and 5
     (fifth root).
  3. Keep those for which the local sampler of sections 40–41 finds exact 2-, 3- and 5-adic
     solutions.
  4. Solve for B alone, in [min A − 12, max A + 12] (HiGHS on the lattice form).
- The B-only solver recovers all seven earlier known partners from their short lists (3 to 118 s),
  and proves "no partner in the window" for most short lists in seconds.
- At K = 8, length 47: 651 short lists, 65 pass the class laws, 24 pass the sampler, and the 9th
  B search found the partner. Length 40: the same counts, and the 12th B search found it.
- The local theory of sections 40–41 was what made this work: it cut the short lists to a few
  per cent before any expensive search.

**Coverage of the hunt so far** (A' up to K, B within 12 of A's span; finished runs only; earlier
complete windows covered K up to 7). "No partner found" means each B search either proved there is
no partner in the window or stopped at its 90 s limit; these runs did not count the two apart, so they
do not rule partners out:

| length | K | short lists | pass class laws | pass local sampler | B search |
|---|---|---|---|---|---|
| 26 | 8 | 651 | 65 | 4 | no partner found |
| 26 | 9 | 1001 | 261 | 10 | no partner found |
| 26 | 10 | 1512 | 240 | 4 | no partner found |
| 26 | 11 | 2184 | 256 | 2 | no partner found |
| 26 | 12 | 3108 | 686 | 23 | no partner found |
| 26 | 13 | 4284 | 651 | 14 | no partner found |
| 26 | 14 | 5832 | 567 | 34 | no partner found ({Infeasible: 34}) |
| 26 | 15 | 7752 | 1791 | 34 | no partner found ({Infeasible: 32, Time limit reached: 2}) |
| 26 | 16 | 10197 | 1344 | 29 | no partner found ({Infeasible: 27, Time limit reached: 2}) |
| 30 | 8 | 651 | 96 | 26 | no partner found |
| 30 | 9 | 1001 | 322 | 45 | no partner found |
| 33 | 8 | 651 | 65 | 21 | no partner found |
| 33 | 9 | 1001 | 279 | 92 | no partner found |
| 33 | 10 | 1512 | 240 | 80 | no partner found |
| 33 | 11 | 2184 | 256 | 87 | no partner found ({Infeasible: 78, Time limit reached: 9}) |
| 34 | 8 | 651 | 346 | 188 | no partner found |
| 34 | 9 | 1001 | 476 | 176 | no partner found |
| 40 | 8 | 651 | 65 | 24 | partner found (at the 12th) |
| 47 | 8 | 651 | 65 | 24 | partner found (at the 9th) |

- Ordering the B searches by the product of the sampler's hit counts (a rough local density) does
  not help: the short lists with the found partners would have come 19th of 22 (47) and 11th of 24
  (40). In windows this small the fit of B near A's span matters more than the local factors.
- The sampler filter is reliable. On short lists known to be locally solvable (section 41) it
  passed in 5 runs out of 5 at every prime, for each of 26, 30, 33 and 34.
- So the small counts for 26 (4 of 240 at K = 10) are real: at short lengths few small short lists
  are locally solvable at all.
- Resumed on 1 January 2027, then stopped for the joint primitive-closure assignment (section 43). Added: 26 at
  K = 14 to 16 and 33 at K = 11 (table). Random sampling at K = 14 to 20 (`b16_hunt_random.py`) was tried for 30, 33 and
  34: at K = 16 and 20 every B search reached its time limit, so that range is beyond the solver. Short lists whose B
  search timed out are listed in `b16_hunt_undecided_m<m>.jsonl` for longer reruns; a CP-SAT rerun of two of them
  (`b16_hunt_cpsat.py`) was started and stopped before it finished.
- The short lists of the 40 and 47 partners have no partner at the shorter lengths of their class (33 and 26; and
  47's at 40), proved in a window 20 beyond their span (`b16_hunt_downward.out`).
- Ordering B searches by the product of the sampler's hit counts does not help: the found partners' short lists would
  have come 19th of 22 (47) and 11th of 24 (40).
- 23 (run on 1 and 2 January): no partner through K = 15, every search decided (section 49).
- 24 (run on 1 January, window e = 12): no partner through K = 10; every B search was decided "no partner in the
  window" (3, 15, 18, 38, 75, 88 and 141 short lists at K = 4 to 10, no time-outs). K = 11: 60 of 255 searched, none
  (stopped) (`b16_hunt_m24_K*.out`).
- Resumed again on 1 January (`b16_hunt_queue2.sh`, which restarts a K at a given list: the order is deterministic):
  - 34 at K = 10 is complete: no partner among its 461 short lists. The last 221 gave 218 "no partner in the window" and 3
    time-outs; the first 240 were searched before outcomes were counted.
  - 33 at K = 12: lists 21 to 100 of 232 searched, no partner (stopped).
  - A rerun of the 22 undecided K = 14 searches with a 15-minute limit (`b16_hunt_rerun.py`) was stopped before its
    first search ended; it decided nothing.
- **Symmetric mode** (`b16_hunt_sym.py`). By the symmetric law (16c), symmetric pairs are impossible at 23, 30 (class 2)
  and 24 (class 3) but possible at 26, 33 and 34. For a symmetric pair, A = 7·{0, ±a1, ±a2, ±a3} and B is fixed by its
  pair counts and its number of zeros: 4 linear equations (count and the means of powers 2, 4, 6). The solver finds
  the known symmetric partners at 39 and 71 in 0.1 and 2.2 s. Short lists failing the class laws at 2, 3 or 5 are
  skipped (necessary conditions); B within 12 of A's span:
  - 33: half-values up to 26. The class laws remove 3,374 symmetric short lists; of the rest, 49 + 185 have no partner
    in the window and 11 timed out (from half-value about 20 on). No partner.
  - 34: half-values up to 12. The class laws remove 212; 208 have no partner in the window. No partner.
  - 26: not run in this mode.
  - Timed-out searches are listed in `b16_hunt_undecided_m<m>.jsonl` (marked "symmetric").
- The heuristic count of partners, X^(m − 21), grows slowly for the open lengths (exponent 2 to 13,
  against 19 and 26 for 40 and 47). This is consistent with their needing larger short lists than
  this hunt reached. It is a reading, not a proof.

## 43. Joint primitive closure: replacement is not retrieval (`joint-closure-20270101/`)

The joint handoff of 31 December (`NEXT-JOINT-PRIMITIVE-CLOSURE-20261231.md` at `20f037ea1`) assigns this branch:
"Continue Beal independent witness and fixed-image reasoning only where it composes with verified contextual
equivalence/retained phase. Separate constructing a replacement witness from retrieving the actual history and actual
physical reference." The result is in `joint-closure-20270101/REPLACEMENT-IS-NOT-RETRIEVAL-20270101.md`, with an exact
replay, a Lean file (`lean/ReplacementRetrieval.lean`), an interactive view, a plate and a ledger entry. In short:
- the B16 power means are a fixed image that forces the length below 21 (section 1) and has replacement witnesses of
  other lengths above it (the partners of sections 23 and 42; the record-only decoder is wrong on each);
- for two contacts with cross matrix M, the order needs a coherent reference exactly when M is all one (kernel-checked
  for all 16 M); commutative records like B16's never see the order;
- the anchored comparator reads a relation to the actual reference: a substituted reference with the same signed action
  flips it (exact countermodel to identifying a reference by its image);
- no readout retrieves the actual history (ℓ − 1 extra bits for words of length ℓ ≤ 10).

## 44. Second joint wave: the reversible excursion keeps no record of itself (`joint-excursion-20270101/`)

Handoff `NEXT-BOUND-RELEASE-20270101.md` (1 January) asks this branch to connect "replacement is not retrieval" to the
actual source and the new finite reversible excursion (five-turn install of all five axes, five-turn undo), with the exact
cost of the actual reference against a same-image witness. Result, all exact on the actual banks:
- all 9,544 excursions (banks E and U, five seeds) end on the start bank, so the stopped world is a free same-image witness;
  saying which excursion occurred needs 4 to 13 bits kept outside the bank;
- with signed residents (supplied rule): one uniform signed turn never restores every sign; an inverse-signed undo always
  does; the best fixed convention carries at most 4 bits. No convention-free signed record exists;
- at the hold point the five-axis volume is ±1, path-dependent in 6 of 10 cases, and one supplied sign flips it with every
  grade unchanged; certifying the actual axes costs 4 adaptive or 5 fixed reads (peer result, re-derived).
- guarded writes cannot record their own order: the only reordering invisible in grades but visible in signs (two
  anticommuting actors writing one slot) is forbidden by the positivity guard itself (one-line proof; about 27.5 million
  pairs replayed). This is why an inverse-signed undo restores every sign.
- the actual source: a substituted admitted axis h + z comes back intact in its slot; over all installs the guard's refusals
  amount to exactly one linear read (8 of the 15 substitutes), and the other 7 need exactly 3 paid trusted reads. So the
  4 fixed reads that detect a substitute split as 1 supplied by the guard (only on an install that refuses: half or more of
  the installs refuse none) + 3 paid.
Kernel-checked core: `lean/ExcursionSigns.lean`. Document: `joint-excursion-20270101/EXCURSION-KEEPS-NO-RECORD-20270101.md`.

## 45. No symmetric partner at 26 or 33: the class law at 3 and a descent (`b16_sym_classlaw.py`, `b16_sym_descent_check.py`)

A symmetric short list is A = c + 7·{0, ±a1, ±a2, ±a3}; B is any list. Four facts, each checked:
1. **Residues mod 30 decide the class laws.** The laws at 2 (parity, mod 64), 3 (cube root, first order) and 5 (fifth root) are
   necessary for any integer partner in lowest form. They depend only on A's classes mod 2, 3, 5, so on the a_i mod 30, and
   translation moves the classes of A and B together. So the 4,960 residue multisets (a1, a2, a3) mod 30 cover every symmetric
   short list (`b16_sym_classlaw.out`). Controls: the known symmetric partners at 39 (A4 = 7·{0, ±1, ±1, ±2}) and 71
   (A1 = 7·{0, ±1, ±1, ±3}) in `lean/B16SevenFinal.lean` pass all three laws.
2. **At 26 and 33 the cube-root law leaves symmetric A only in one class mod 3.** At 26 it allows no symmetric class vector at
   all in lowest form; at 33 (also 40, 47) it allows only A in one class (all a_i divisible by 3).
3. **At 26, 33, 34, 40, 47, A in one class mod 3 forces B into that class.** At 26 the first-order law already does. At the
   others the first-order law also allows B with 27 entries in another class (hand check: with A in 3Z the law at a cube root
   of 1 needs 27 | b1 and 27 | b2); these splits are infeasible at precision 3^3 with the centred model of section 22 (CP-SAT)
   and at 3^4 with a fresh raw-residue model (HiGHS, `b16_sym_descent_check.out`).
4. **Descent.** If A is symmetric and all of A and B lie in c0 + 3Z (c0 the centre), then ((A − c0)/3, (B − c0)/3) is again a
   partner of the same length, with symmetric short list 7·{0, ±a1/3, ±a2/3, ±a3/3}. At 26 and 33, facts 2 and 3 apply to it
   again, so every a_i is divisible by every power of 3, so all a_i = 0 and A is constant, and then B is the same constant
   (its variance is A's, zero). That is the trivial pair, which is not a partner.

**Result: no partner at length 26 or 33 has a symmetric short list, whatever B is.** This is stronger than 16c, which is about
pairs in which both lists are symmetric: 16c closes those at 23, 24 and 30 and left 26, 33 and 34 open. The same argument
shows that no partner at 40 or 47 has a symmetric short list; the known partners there are not symmetric.

Still open for a symmetric short list with any B:
- **23, 24, 30:** the class laws leave 590, 775 and 1,025 of the 4,960 residue triples (`b16_sym_classlaw_232430.out`); only the
  both-symmetric case is closed there (16c).
- **34:** the laws allow symmetric A with mixed classes mod 3 (parity keeps those with 0 or 2 of the a_i even). Two local
  models built for symmetric lists, the centred tests of sections 21 and 22 plus what symmetry gives exactly (A's residues in
  pairs ±r with the centre, and B's odd power sums about the centre exactly zero), find no obstruction:
  - at 2 (`b16_sym_local2.py`), up to 2^6: both splits (2 odd in A, 28 in B; 6 and 20) stay alive (`b16_sym_local2_m34.out`);
  - at 3 (`b16_sym_local3.py`), up to 3^4 for the class patterns (1, 3, 3) and (3, 2, 2), 3^3 for (5, 1, 1); the one-class
    pattern dies at 3^3, as fact 3 says (`b16_sym_local3_m34.out`, `b16_sym_local3_m34_K4.out`; stopped before 3^4 for the rest).
  - Controls: the real symmetric partners pass at every precision run. At 39 the partner's pattern (class counts of B
    21, 9, 9; 4 odd entries in A and in B) survives to 3^4 and 2^6; at 71 the split (6, 6) survives to 2^6
    (`b16_sym_local3_m39_control.out`, `b16_sym_local2_controls.out`).
  - A first raw-residue model (`b16_sym_local.py`, no centring) was too weak: it still admits 33 at 3^3, where the proof above
    shows nothing exists (`b16_sym_local.out`). Its "no obstruction" at 34 (2^7, 3^3, 5^3) carries little weight.
  - The symmetric hunt of section 42 (both lists symmetric) found no partner at 34 up to half-width 12.

Also recorded: adding the mod-7 law (r·c_r constant) and the cube-root splits as linear constraints to the B-only program
(`b16_hunt_struct.py`) found the known partners no faster, and decided no undecided case that the plain program could not.
The laws are implied by the integer equations; in this form they do not help the solver.

## 46. The one-class law at 3, and how cancellation order controls what a phase readout loses (`lean/OneClassLaw.lean`)

Premises (all supplied by the B16 setting, nothing Obelisk-specific): A and B are finite lists of integers, |A| = n with
3 not dividing n (n = 7 at p = 7), and their normalized power means agree up to order J, i.e. n·S_j(B) = m·S_j(A) for
j ≤ J after any common translation.

**Theorem (one-class law, J = 6).** If every entry of A lies in one class c mod 3, and every entry of B lies in c or in one
other class, then the number N of entries of B outside c is divisible by 81.
- *Written proof.* Translate by c, so A ⊂ 3Z. Then 81 divides S_j(A) for j ≥ 4, hence 81 divides n·S_j(B), hence S_j(B)
  (3 does not divide n). Entries of B in 3Z add 0 mod 81 to S_4, S_5, S_6. For the other class use the certificate
  67 + 3x⁴ + 6x⁵ + 5x⁶ ≡ 0 (mod 81) for every x ≡ 1 (mod 3) (check the 27 residues; for x ≡ 2 use x ↦ −x, i.e. the sign of
  the x⁵ term flips). Summing it over B gives 67·N ≡ 0 (mod 81), and 67 is prime to 3.
- *Lean* (`lean/OneClassLaw.lean`, core Lean 4.37.1, no Mathlib; `lean/oneclasslaw_check.log`): `one_class_law` and
  `one_class_law2` in the B16 form (factor 7), for both other classes; axioms propext, Classical.choice, Quot.sound. The
  residue facts are kernel `decide` over all 81 residues. Scope: the hypotheses are the three equations of orders 4, 5, 6;
  the reduction from equal means to those equations (translation) is the written step above, not in Lean.
- *Native*: the same result by exhaustive search over the reduced unknowns (N mod 81, Σt mod 27, Σt² mod 9, Σt³ mod 3 with
  x = 1 + 3t, and Fermat's t³ ≡ t): only N ≡ 0 (mod 81) survives. Without Fermat's relation one false solution survives,
  (Σt, Σt², Σt³) ≡ (9, 6, 1); it is exactly Fermat that removes it.

**Controls.**
- The hypothesis "one other class" is needed: with entries in both other classes, (N1, N2) = (27, 27), (27, 54), (54, 27),
  (54, 54) all satisfy the order-4-to-6 congruences mod 81; only the one-class cases (27, 0), (54, 0), (0, 27), (0, 54) fail.
- The law is not vacuous: 27 entries equal to 1 satisfy the certificate identity while their fourth power sum is 27 mod 81
  (`control27`, Lean).
- The known partners at 39, 40, 47, 71 and the rest never have A in one class mod 3, as the corollary below requires.

**Corollary 1 (all six open lengths, any B, written proof).** At p = 7 with m < 54, a partner whose short list lies in one
class mod 3 has B in the same class too. So it is not in lowest form, and dividing by 3 gives a partner of the same length.
In lowest form at 3, A is never in one class mod 3. Proof: the law at a cube root of 1, ω, gives
D(ω) = 7(ω − 1)(N1 − N2ω²) with (1 − ω)⁷ dividing it, so 27 divides N1 and N2; with N1 + N2 ≤ m < 54 at most one of them is
non-zero; the theorem makes it 0. This holds for 23, 24, 26, 30, 33, 34, and it restricts the hunt's short lists.

**Corollary 2.** Section 45's fact 3 (B forced into A's class at 26, 33, 34, 40, 47) now has this written proof. It no longer
rests on the CP-SAT and HiGHS infeasibility runs, which agree with it. So "no symmetric partner at 26 or 33" is a complete
written argument: the class law at 3 (an exact check over the residue classes) plus the one-class law plus descent.

**Cancellation order and the first information a phase readout loses** (`b16_cancellation_depth.py`, `.json`, plate
`atlas-3d-20270101/plates/P9-cancellation-depth.png`). Same setting, but B's outside entries in one class, the equal means
up to order J, and only the consequence S_j(B) ≡ 0 (mod 3^j) used. The exact forced 3-adic depth of N (a lattice/Hermite
normal form computation over all residues) against what the reading of D at the phase ω alone forces, which is
⌈J/2⌉ (because v(D(ω)) = 1 + 2·v₃(N) ≥ J + 1):

| J | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---|---|---|---|---|---|---|---|
| all power sums force v₃(N) ≥ | 1 | 1 | 3 | 3 | 3 | 4 | 4 | 5 |
| phase readout at ω alone | 1 | 1 | 2 | 2 | 3 | 3 | 4 | 4 |

The phase readout first loses information at order 3, and loses it again at 4, 6 and 8. At J = 6 (the B16 order) the
digit it loses is exactly the 3⁴ digit that the one-class law recovers. The table is exact for the stated relaxed system
(residue level). It is not claimed that every row is attained by actual integer partners.

What this is not: not an unrestricted nonexistence result at any open length (the one-class case is only one class of
short lists); not checked against the Prouhet–Tarry–Escott literature, where divisibility properties of this kind are
studied, so no novelty is claimed.

## 47. F18 under the 7:43 contract: the recovered passages, the level-0 structure, and an independent check of the peer budget theorem

**Sources recovered** (`t03-recovery-20270101/T03-PASSAGES.md`, copied verbatim with sha256 and line ranges): B05; the T03
chain from 6:44 to 7:35 AM (`Beal-F18-stopping-and-growth.md`); 7:35 to 7:43 AM (`Beal-late-F18-chronology.md`); B14 to B16
and the supplementary B14 for 9:55 to 10:47 AM. The 7:43 AM contract, in the record's words: the supplied choices are
"Independent uniform selection of actors among all generated profiles", "An independently selected number of requests
between zero and 2m", "A specified infinite reference distribution", "Total variation as the measure of discrepancy";
d(m) is the least discrepancy with the count independent and at most 2m, and the written proof gave
−log₂ d(m) = m²/2 + O(m log m). The record's open conjecture: exact attainment of the conditioned reference on at most
m + 1 counts. (At most m + 1 counts is automatic once any attaining law exists: a basic solution of the m + 1 matching
equations has at most m + 1 non-zero weights.)

**Where this stands on the shared board (checked before writing).** The Codex lane (`new/open-exploration-20261228/beal/`
at `001d6062b`) has: exact attainment for every m with counts up to 2m (computer-assisted: written spectral arguments plus
3,317 integer inequalities; not Lean); and a complete written proof (`Budget.md`) that the least cap attaining the tail
bound is 2m − 1 for m ≤ 4 and 2m for every m ≥ 5, by the test function F(j) = 2^j(1 − β(−1)^(j−m)).
- *Independent replay of the budget theorem* (`f18_budget_replay.py`, `.out`; own chain code, exact rationals): for every
  m = 6 to 40, F ≤ 2^m on j ≤ m and F ≥ 2^m beyond, E_π F = 2, E_t F > 2 for every count t ≤ 2m − 1, and their closed form
  E_t F = s + (M − s)(a^t − D(−b)^t) holds exactly. (A first run reported failures. They were my bug, a negative power of
  −1 computed as a float, and are fixed.)

**Level-0 structure (written proof, exact range, explicit bounds; `f18_level0_obstruction.py`, `.out`, `.json`).**
- *Monotone growth.* The chain is stochastically monotone: the down probability at level j + 1 plus the up probability at
  level j equals 1 − 2^−(m+1) ≤ 1. Started at the top level m, its level-0 mass P_t(0) can only grow with t (checked
  exactly for m ≤ 30 as a control). So a count law capped at T can dominate level 0 only if P_T(0) ≥ π₀.
- *Exact profile.* P_t(0) = Σ_k c_k L_k^t R_k(0), with R_k(0) = (−1)^k 2^(k(k−1)/2 + (m−k)(m−k+1)/2) (equal to the chain for
  m ≤ 12). Three eigenvalues carry the main part: 1 (the finite stationary mass 1/∏_{i≤m}(1 + 2^−i)), L₁ ≈ 1/2 and
  L_m ≈ −1/2. So P_t(0) = π₀ + C(2^−m − 2^(m−t+d)/3) + O(m·4^−m) near t = 2m, with C = π₀ and d = 1 when t and m differ
  in parity. The limit 2^m(P_{2m+s}(0) − π₀)/π₀ → 1 − 2^(d−s)/3 matches to six digits at m = 59, 60.
- *Consequence.* The first count with P_t(0) ≥ π₀ is 2m for even m ≥ 6 and 2m − 1 otherwise (exact for m = 1 to 60).
  For all m this is proved by the explicit bound: P_t(0) − π₀ ≤ E0 + C2^−m + term₁ + term_m + mid, with 0 ≤ E0 ≤ C4^−m,
  term₁ ≤ −C2^(m−1−t)(1 − (t+1)2^−m), term_m = ±(2^m + 2)/6·π₀^(m−1)|L_m|^t, and
  |mid| ≤ 2.01·K·4^−m (K = ∏(1 − 2^−j)^−1 < 3.47), from the q-binomial bound. This gives
  −C2^−m/3 + 4^−m(4Cm + 7) < 0 at t = 2m − 1 (even m), and similar at t = 2m − 2, for every m ≥ 8. Below 8 it is checked
  exactly. So every exact attaining law under the 7:43 contract gives positive weight to the count 2m for every even m ≥ 6,
  and to 2m − 1 or 2m for every m ≥ 2. This is a second, independent proof of the even half of the Codex budget theorem;
  at odd m, level 0 alone allows 2m − 1, and the joint test function of `Budget.md` is needed.
- Plate: `atlas-3d-20270101/plates/P10-f18-level0.png`.

**What is and is not connected.** The parity term d comes from the eigenvalue near −1/2, a sign-alternating mode of J. It
makes the first detectable crossing depend on the phase of t against m, at the cost of one extra count for even m. In
section 46 the readout at the cube root ω sees the class imbalance only to depth ⌈J/2⌉. Both are phase readouts of limited
resolution. This is a parallel between the two problems, not a derived relation between them. The link from the same two spectral
signs to what a selector must carry is the Codex lane's (commit `ef1eaedc0`, `beal/Memory.md` and `beal/predictive/`):
every exact selector needs at least 3m/4 − O(log m) counts, and it has a predictive-clock and stability analysis. This
section adds no link of its own to the minimum-memory quarter turn (B14) or to entropy-rate stability, and it does not run
the native algorithm (§4.1) on these results. Still open: the exact minimum number of
counts (the Codex lane brackets it between 3m/4 − O(log m) and m + 1), and a Lean proof of any part of F18 attainment.

## 48. The minimum number of counts of an exact F18 selector is m + 1 (exact for 2 ≤ m ≤ 15) (`f18_min_support.py`, `lean/F18MinSupport.lean`)

Setting: the 7:43 AM contract (section 47): counts chosen independently, at most 2m. The open item: the least number of
distinct counts in a law that realizes the conditioned reference τ = π(· | J ≤ m) exactly. The Codex lane brackets it
between 3m/4 − O(log m) (their proof uses positivity of the weights) and m + 1 (`beal/Memory.md`).

**Theorem (exact, 2 ≤ m ≤ 15).** Every exact selector uses at least m + 1 distinct counts, so the minimum is exactly
m + 1 (section 3's exact LP solutions have support m + 1). For 3 ≤ m ≤ 15 this holds even for signed weights: no
combination of m count laws equals τ at all. For 3 ≤ m ≤ 8 it also holds with counts allowed up to 2m + 8.
- *Reduction (written).* If a law on a set S of at most m counts were exact, τ would lie in the span of the columns P_t,
  t ∈ S. Adding counts to reach |S| = m gives det[τ | P_S] = 0. τ is rational: τ_j ∝ ∏_{i=j+1}^{m} (2^i − 1), because C
  cancels. The columns are integer vectors after scaling by 2^((m+1)t).
- *Native (exact).* All C(2m+1, m) determinants, batched mod p = 2147483629; any zero is rechecked in rationals:
  m = 3 to 15, that is 35, 126, 462, 1716, 6435, 24310, 92378, 352716, 1352078, 5200300, 20058300, 77558760 and
  300540195 sets (m = 15 in four parts by the two smallest counts, `f18_min_support_part.py`, `f18_min_support_m15.out`).
  None is zero. (The sets are streamed in blocks; a first m = 14 run that held them all in memory was stopped.)
  With counts up to 2m + 8: m = 3 to 8, none is zero. (`f18_min_support.out`, `f18_min_support_m13.out`, `f18_min_support_m14.out`, the `.json` files.)
- *Lean* (`lean/F18MinSupport.lean`, core Lean 4.37.1, `decide +kernel`; `lean/f18minsupport_check.log`): the chain in
  integers, τ, fraction-free determinants, and all sets for m = 3, 4, 5. Axioms propext and Classical.choice.
- *Controls.* m = 1: the single count 1 is exact (P_1 = τ = (1/2, 1/2)), so the minimum there is 1. m = 2: exactly one
  pair, {1, 2}, combines to τ, with weights −1/7 and 8/7; so a signed two-count combination exists, but a probability law
  needs 3 counts. Both are kernel-checked, and both show the test detects zeros when they exist. The determinant routine is
  checked on known matrices.

**What it says.** For m ≥ 3 the lower bound is not about positivity. It is a linear-algebra fact about the node set (the
eigenvalues 1, about ±2^−k) and the target: τ lies in no hyperplane spanned by m of the count columns. A record that
distinguishes the selected counts therefore needs ⌈log₂(m + 1)⌉ bits, exactly, in this range (the Codex lane's
log₂ m + O(1)). The determinants have mixed signs (m = 3 to 7: about half each), so total positivity cannot give a general
proof. Their 2-adic valuations follow no simple rule either, so a unique dominant 2-adic term is not evident. **Conjecture:**
the minimum is m + 1 for every m ≥ 2. Open for m ≥ 16 (see sections 50 and 51 for the classes of sets covered further;
section 53 extends every m-set to m ≤ 18 and proves window 0 for every m).

## 49. Two controls on the new laws, and the first hunt at length 23

- **No one-class law at 5 at the residue level** (`b16_oneclass5.py`, `.out`, `.json`). Same lattice method as section 46,
  at p = 5, with orders 1 to 6. If B's off-class entries lie in a single class, their number must be divisible by 25.
  But balanced patterns survive: (N₁, N₂, N₃, N₄) = (5, 5, 5, 5) is allowed at every open length, and more patterns from
  m = 26 on. So the one-class law of section 46 depends on the structure at 3 and does not transfer to 5 at this level.
  Whether an exact 5-adic test removes (5, 5, 5, 5) at 23 and 24 is not decided here.
- **Length 23, first hunt** (pipeline of section 42, window e = 12). The local sampler passes very few short lists: 0, 2,
  1, 1, 0, 4, 3, 5, 6, 8, 3 and 10 at K = 4 to 15 (of 385, 509 and 638 that pass the class laws at K = 11, 12, 14).
  Every B search was decided "no partner in the window"; no time-outs (`b16_hunt_m23_K*.out`). This is a
  bounded negative search, not nonexistence.

## 50. Toward m + 1 for every m: the exact reformulation, the window case to m = 200, and what failed

Asked to prove section 48's conjecture for every m. **It is not proved here.** What is established:

**Reformulation (written, checked).** With A(x) = Σᵢ 2^(i(i+3)/2) ∏_{s<i} (x − L_{m−s}) (the Codex lane's polynomial), the
start row satisfies δ_m A(K) = A(1)·τ (checked exactly for m = 2 to 7). δ_m is cyclic for K, and the eigenvalues are distinct,
so the exact selectors, signed or not, are exactly the polynomials W ≡ A/A(1) (mod N), N(x) = ∏_s (x − L_s). So the
conjecture says: every polynomial of degree at most 2m that is congruent to A mod N has at least m + 1 non-zero coefficients
(m ≥ 3; for probability laws m ≥ 2).

**Structure of the nodes (exact).** L_s = 2^−s − (1/2)·2^(s−m) + 2^−(m+1). That is a q-quadratic lattice q^−s + c·q^(s−N) (plus a
constant) with q = 2, c = −1/2, N = m: the spectrum form of dual q-Krawtchouk polynomials. Whether K is exactly that
Jacobi operator (a Leonard pair) is not checked. In the integer scale u_s = 2^(m+1) L_s, the nodes other than u_0 = 2^(m+1)
pair up as u_s + u_{m+1−s} = 2, so they sit in a 2-adic tree around 1. The target values μ_s = W(L_s) are all positive, even at
the negative nodes, and fall very fast (m = 10: from 1 to 4·10^−20). So at each pair ±2^−d the even and odd parts of W must
cancel to many digits: the "matching both signs" structure of the original 7:30 AM work.

**Window case (exact for 3 ≤ m ≤ 200; `f18_window_support.py`, `.out`, `.json`).** If all counts of an exact W lie in one
window [k, k + m] (0 ≤ k ≤ m), then W = x^k V_k with V_k = A·x^−k mod N, which is unique. So such a W has at most m counts only
if some V_k has a zero coefficient. For every m from 3 to 200 and every k, all m + 1 coefficients of V_k are non-zero: no
exact selector, even signed, with at most m counts of span at most m. At m = 2 the test finds exactly the known signed pair
{1, 2}. Arithmetic is done modulo primes below 2^63, 2^62 and 2^61 (primality checked), and a prime is used only where no
scaled node vanishes modulo it. A first run used the Mersenne prime 2^61 − 1. There powers of 2 repeat and a scaled node
vanishes at m = 61, which invalidates that prime for large m. The guard caught it; the reported range rests only on valid
primes.

**What failed (recorded so it is not repeated).**
- Sign regularity: det[τ | P_S] has both signs about equally often (m = 3 to 7), so total positivity cannot give a proof.
- Plain 2-adic dominance: in the expansion det = Σᵢ aᵢ 2^(−ni) D(S ∪ {i}), the least valuation is tied in about half the
  sets, always between i and i + 2 (the ± pairs).
- Refined 2-adic dominance: the tied groups cancel deeply. The total's valuation exceeds the least term's by up to 25 at
  m = 7, so no bounded-depth valuation argument works as stated.
- No product formula: A does not factor over Q in the monomial basis for m = 3 to 6.

**Still open:** sets S of span larger than m, for m ≥ 16 (section 48 covers every S for m ≤ 15; section 51 spans m + 1 and m + 2). A proof will have to use the
specific values μ_s and the q-lattice, not generic position or positivity alone.

## 51. The m + 1 conjecture: spread sets of span m + 1 and m + 2, the zero-budget lemma, and two reformulations

Still not a proof for every m. Added:

**Span m + 1 and m + 2 (exact; `f18_nearwindow.py`, `f18_nearwindow_j1.out`, `f18_nearwindow_j2.out`, `.json`).** If the
counts lie in [k, k + m + j], then W = x^k (V_k + N·H) with deg H ≤ j − 1.
- j = 1: apart from the window case (H = 0), two coefficients must vanish together, so two ratios V_k[i]/N[i] must be
  equal. For every m from 2 to 200 and every k, all ratios are distinct.
- j = 2: beyond the j = 1 case, some triple of positions must make det[V_k | N | xN] vanish. For every m from 2 to 60, none
  does.
So no exact selector with at most m counts has span at most m + 1 (m ≤ 200) or at most m + 2 (m ≤ 60). Same valid-prime
rule as section 50.

**Zero-budget lemma (written proof, every m; `f18_zero_budget.py`, `.out`).** The nodes interleave:
1 = L₀ > |L₁| > |L_m| > |L₂| > |L_{m−1}| > …, with signs +, +, −, +, −, …. This is because |L_d| = c_d + 2^−(m+1) and
|L_{m+1−d}| = c_d − 2^−(m+1) with c_d = 2^−d − 2^(d−m−1), and c_d − c_{d+1} > 2^(1−(m+1)). It is checked exactly for
m = 1 to 300. Split s_t = Σ_k β_k L_k^t into even t (an exponential sum with bases L_k², coefficients β_k) and odd t
(coefficients β_k·sign L_k). Laguerre's rule bounds the real zeros of each by the sign changes of its coefficients in the order
of decreasing base. Along that order the signs of L_k alternate except at the first step, so the two sign-change counts add up
to at most m + 1. **So a non-zero combination of the m + 1 eigen-sequences has at most m + 1 integer zeros in total.** In the
conjecture's dual form (det[τ | P_S] = 0 iff some non-zero s vanishes on S and has Λ(s) = E_τ[y] = 0), the sequence
vanishing on an m-set has at most one spare zero. Random m-sets (m = 3 to 8, 240 trials) show none in t = −60..120. The lemma
alone does not decide Λ(s) ≠ 0.

**Two reformulations.**
- *Coding form.* C' = {polynomials of degree ≤ 2m that are ≡ c·A (mod N)} is a code of dimension m + 1 and length 2m + 1, so
  its minimum weight is at most m + 1 (Singleton bound). The signed conjecture says every vector with c ≠ 0 attains that
  bound: an MDS-type property, restricted to the part of C' outside the multiples of N.
- *q-grid form.* With q = 1/2 the nodes are L_s = q^s − q^(n−s) + q^n, the image of the geometric grid y_s = q^s under the
  two-to-one map y ↦ y − q^n/y + q^n. Every column x^t and the target become Laurent polynomials in y on a geometric grid.
  There, generalized Vandermonde determinants have product formulas, so det[μ | x^S] expands into signed products. A general
  proof by this route needs one term to dominate the rest, which is not shown.
- In the positive case, a Chebyshev-system argument predicts only about m/2 points (as in Gauss quadrature). So the m + 1
  must come from the negative nodes together with the specific target; positivity alone will not reach it.

**Status.** Every m-set for m ≤ 15. Span ≤ m + 1 for m ≤ 200 and span ≤ m + 2 for m ≤ 60. Every m for none of the wider
spreads.

## 52. Why the m + 1 bound resists a block proof (numerical evidence, `f18_musthit.py`, `.out`)

Asked again for a proof for every m: still not proved. One more route was tested, and it fails.

For probability laws the natural plan is the one the budget theorem uses at the top scale. Find m + 1 disjoint blocks of
counts that every exact selector must hit, each with a Farkas certificate: a level function y with E_m[y(J_t)] ≥ 0 outside the
block and E_τ[y] < 0. A partition of the 2m + 1 counts into m + 1 blocks needs at least m/2 + 1 blocks of size 1 or 2.
Floating-point LPs (HiGHS) for m = 4 to 12:
- Only a few counts are forced: 2m for every m ≥ 5 (the budget theorem), plus small counts such as 0 and 1 for m ≤ 8.
- Must-hit pairs without a forced count are rare: 4 of 36 (m = 5), 2 of 45 (6), 3 of 78 (7), 6 of 105 (8) and 3 of 190
  (m = 10). The 21 pairs (0, x) at m = 9 are most likely a floating-point artifact, because exact selectors put weight of
  about 10^−6 on count 0.
- So there are far fewer small must-hit blocks than a partition needs, and the block route cannot give m + 1.

What this says. Every vertex of the polytope of exact selectors has m + 1 counts, yet the supports vary widely. The bound
is a non-degeneracy property, τ in general position with respect to the count columns, not a covering property. So a proof
for every m has to show that the relevant determinants never vanish (section 48's form). The routes tried so far
(positivity, sign regularity, 2-adic dominance, must-hit blocks) all fail, for the reasons recorded in sections 50 to 52.
The open form of the problem, stated exactly: for every m ≥ 3 and every m-set S of counts in 0..2m,
det[τ | P_{t₁} … P_{t_m}] ≠ 0. Known: every S for m ≤ 15; span ≤ m + 1 for m ≤ 200; span ≤ m + 2 for m ≤ 60. (Updated in section 53:
every S for m ≤ 18, and window 0 for every m.)

## 53. The m + 1 conjecture: window 0 proved for every m, every m-set exact to m = 18, and wider spans

Asked again to prove the m + 1 conjecture for every m. **The full conjecture is still not proved.** New here: one family
is now proved for every m, the exact range for all m-sets goes from m ≤ 15 to m ≤ 18, the spread families reach
span m + 7, and four more routes are tested.

### 53.1 Theorem (every m ≥ 3): the coefficients of A never vanish, so window 0 holds for every m

**Theorem.** For every m ≥ 3, every coefficient of A is non-zero, and the coefficient of x^j has the sign
(−1)^C(m−j+1, 2), the pattern + − − + + − − … read from x^m down.

**Corollary (window 0, every m ≥ 3).** The only law on the counts 0..m, signed or not, that realizes τ exactly is
V₀ = A/A(1) (N has degree m + 1, so the residue of degree ≤ m is unique), and it gives weight to all m + 1 counts. So no
exact selector has at most m counts that all lie in 0..m. Its weights come in sign pairs, so it is not a probability law.

**Proof.** Written argument for m ≥ 60; exact integer check for 3 ≤ m ≤ 200.

*Notation.* c = 2^−(m+1), P = ⌊m/2⌋, w_d = 2^−d − 2^(d−m−1) for 1 ≤ d ≤ P. The m small nodes are exactly symmetric
about c: L_d = c + w_d and L_{m+1−d} = c − w_d, and L_{P+1} = c when m is odd. The Newton form of A (section 50) is
A = Σ_i 2^(i(i+3)/2) Π_i, with Π_i = ∏_{t=1..i} (x − L_{m+1−t}).

*Step 1 (the top pair, exact).* Π_m = Π_{m−1} (x − L₁) and L₁ − c = w₁, so
  2^(m(m+3)/2) Π_m + 2^((m−1)(m+2)/2) Π_{m−1} = 2^(m(m+3)/2) R,   R = (x − w₁) ∏_{s=2..m} (x − L_s),
with w₁ = 1/2 − 2^−m. The roots of R pair up: (w₁, L_m) with sum c, and (L_d, L_{m+1−d}) for d ≥ 2 with sum 2c. So
  R = (x − c)^(m mod 2) ∏_{d=1..P} (x² − s_d x − a_d²),   s₁ = c, s_d = 2c (d ≥ 2),   a₁² = w₁² − c w₁, a_d² = w_d² − c²,
and every a_d² > 0. R is an almost even polynomial with a small positive drift.

*Step 2 (the signs of R).* Expand the product: each term takes x², −a_d² or −s_d x from factor d. Take the coefficient
n = 2k + ι places below the top (ι = 0 or 1). The terms that use exactly ι drift factors all have the sign (−1)^(k+ι).
Their sum is e_k(a²) when ι = 0, and Σ_d s_d e_k(a² without d) ≥ c (P − k) e_k(a²) when ι = 1. Every other term uses at
least two more drift factors. With e_{k−1} ≤ k e_k / ((P − k + 1) min a²) and min a² ≥ 2^−(m+3), all of them together are
at most 4Pλ times the main sum, λ = P³ 2^(3−m). For odd m the factor (x − c) adds −c times the next coefficient. At odd
depth that has the main sign; at even depth it is one more correction of the same size. Since (−1)^(k+ι) = (−1)^C(n+1, 2):
  sign [x^(m−n)] R = (−1)^C(n+1, 2),   |[x^(m−n)] R| ≥ (1 − 4Pλ) B(n),   B(2k) = e_k(a²),   B(2k+1) = c e_k(a²).

*Step 3 (the rest of A is small).* A / 2^(m(m+3)/2) = R + Σ_{g=2..m} 2^(−g(2m−g+3)/2) Π_{m−g}. The roots of Π_{m−g} have
|L| ≤ 2^−d, each value at most twice, so its coefficient n places below x^m is at most e_{n−g} of {2^−1, 2^−1, 2^−2, 2^−2, …}.
Squaring Euler's product ∏_{d≥1} (1 + 2^−d y) = Σ_a 2^−(a(a+1)/2) y^a / (1/2; 1/2)_a bounds this by
26 · 2^−((n−g)²/4 + (n−g)/2). On the other side e_k(a²) ≥ ∏_{d≤k} a_d² ≥ 0.08 · 2^−(k(k+1)), because
w_d = 2^−d (1 − 2^(2d−m−1)) and the exponents m + 1 − 2d are distinct. The ratio of the g-th term to B(n) is at most
2^(−g(m/4 + 1) + 8.35) for even n, and 2^(−(g−1)(m−k) + g²/4 − g/2 + 8.6) for odd n. For m ≥ 60 the sum over g is below
2^−20. (`f18_window0_bounds.py` evaluates the unsimplified bounds for 60 ≤ m ≤ 400 and m = 500, 700, 1000: the worst
ratio is 2^−22.4, at m = 60. It also recomputes the two constants, 0.0834 ≥ 0.08 and 25.53 ≤ 26.) So every coefficient of
A has the sign of the corresponding coefficient of R, and none is zero.

*Step 4 (3 ≤ m ≤ 200, exact; `f18_window0_signs.py`, `.out`).* In exact integers: the signs, the top-pair identity of step 1,
and the domination of step 3 coefficient by coefficient (largest rest-to-top ratio 0.6 at m = 3, 0.0016 at m = 8,
7·10^−63 at m = 200). At m = 2 the sign pattern fails; that is where the signed pair {1, 2} of section 48 lives. ∎

**Why it stops at window 0.** For the windows k ≥ 1 the same two nodes still dominate V_k for k up to about m/3: V_k is
close to (αx + β) ∏_{s≥2} (x − L_s). But its extra root lies just below |L_m|, so the pair it forms with L_m has a negative
drift, and the sign argument of step 2 no longer applies (computed for m = 6 to 20). The windows k ≥ 1 therefore still rest on
the exact check to m = 200 (section 50).

### 53.2 Every m-set for m ≤ 18 (`f18_dfs_support.c`, `f18_dfs_support.py`; logs `f18_dfs_support_2_13.out`, `f18_dfs_support_14_17.out`, `f18_dfs_support_18.out`)

A depth-first search over the sets S keeps a basis of the orthogonal complement of span{τ, P_t : t chosen} modulo
p = 2147483629. Adding a count removes one dimension, and each complete set costs one dot product. Every zero modulo p is
rechecked exactly in rationals, and the number of sets visited is compared with C(2m + 1, m).

| m | sets | zeros mod p | exact zeros | time (4 cores) |
|---:|---:|---:|---:|---:|
| 3 to 13 | 35 to 20,058,300 | 0 | 0 | ≤ 3 s |
| 14 | 77,558,760 | 0 | 0 | 16 s |
| 15 | 300,540,195 | 0 | 0 | 57 s |
| 16 | 1,166,803,110 | 3 | 0 | 238 s |
| 17 | 4,537,567,650 | 1 | 0 | 1,022 s |
| 18 | 17,672,631,900 | 7 | 0 | 4,616 s |

m = 3 to 15 agree with section 48, which used different code. A first run of m = 14 to 18 was stopped by the 30-minute
background limit after m = 17; m = 18 was then run alone. (The work split by the first two counts is uneven: one of
the four workers carries 43% of the sets at m = 18.)
*Controls.* m = 2: the search finds exactly the known signed pair {1, 2}. Planted targets (`f18_dfs_plant_control.py`,
`.out`): for m = 4 to 10 the target is replaced by a random integer combination of m chosen counts; each time the search
reports exactly that set and no other.

### 53.3 Exact facts, and four more routes that fail

Exact (`f18_identities_check.py`, `.out`, checked for m = 2 to 12):
- (a) Schur complement on the node 1: det[μ | x^S] = det V_S · (1 − W_S(1)), where V_S holds the count columns on the m
  small nodes and W_S is the m-term combination that matches μ there. So the conjecture says: the weights of W_S never sum
  to 1.
- (b) The small nodes are symmetric about c = 2^−(m+1) (used in 53.1).
- (c) x^k V_k = N · (the tail of the power series A/N from degree k).
- (d) Observed, not proved: v₂(μ_s) = −s(m + 1 − s) − [m odd] for s ≥ 1.

Routes that fail (recorded so they are not repeated):
1. *An inequality |W_S(1)| < 1* (`f18_weightsum_test.py`, `.out`): false. |W_S(1)| reaches 5.6·10^13 at m = 7.
2. *Total positivity after the symmetric shift* (`f18_symmetric_expansion.py`, `.out`): with z = x − c, det[μ | x^S] =
   Σ_K c^(ΣS − ΣK) det[C(t_j, k_i)] det[μ | z^K], and the binomial minors are never negative. But the terms of one S have
   both signs in every set except one per m (m = 2 to 6).
3. *The lowest order in c dominates* (`f18_symmetric_leading.py`, `.out`): fails in about 20% of sets, and the worst ratio
   grows (2.4, 14.7, 14.2, 2.1·10^3, 3.5·10^3 for m = 2 to 6).
4. *2-adic dominance in the Newton basis*: the top two Newton coefficients of the target always have equal 2-adic
   valuation (their valuations differ from the top by C(m − i, 2), so i = m − 1 ties with i = m), and the least term is tied
   in about 60% of sets (m = 3 to 7).
A fifth route is not refuted but not finished: for each coefficient of V_k, the 2-adically least terms tie only among the
central pair of nodes, and after grouping that pair the cancellation was shallow (one bit or none) for every case computed
(m ≤ 12).

### 53.4 Spread sets of span up to m + 7 (`f18_span_dfs.c`, `f18_span_dfs.py`, `f18_span_dfs_j*.out`, `.json`)

If all counts of an exact W lie in [k, k + m + j], then W = x^k (V_k + N·H) with deg H ≤ j − 1 (section 51). W has at most
m counts only if some set Z of j + 1 coefficient positions makes the matrix with rows Z and columns V_k, N, xN, …, x^(j−1)N
singular. The search checks every Z for every k = 0..m − j, with the same depth-first complement update, modulo a valid
prime below 2^63 (no scaled node vanishes modulo it). A non-zero value modulo a prime is non-zero over the rationals, and
no zero occurred for m ≥ 3, so every entry below is exact. The number of (window, Z) pairs visited always equals
(m − j + 1)·C(m + j + 1, j + 1).

| span at most | no exact selector with at most m counts, for |
|---|---|
| m (windows) | every m for window 0 (53.1); every window for 3 ≤ m ≤ 200 (section 50) |
| m + 1 | 3 ≤ m ≤ 200 (section 51; reproduced here for m ≤ 60) |
| m + 2 | 3 ≤ m ≤ 200 (was m ≤ 60) |
| m + 3 | 3 ≤ m ≤ 90 and 121 ≤ m ≤ 153 (at the checkpoint; runs for 91 to 120 and 154 to 160 were still going) |
| m + 4 | 4 ≤ m ≤ 60 |
| m + 5 | 5 ≤ m ≤ 45 |
| m + 6 | 6 ≤ m ≤ 36 |
| m + 7 | 7 ≤ m ≤ 30 |

For m ≤ j the span m + j covers all m-sets, so these rows agree with 53.2 where they overlap. *Control:* at m = 2 the
search finds exactly the known signed pair {1, 2}: there A = 32x² − 4x, whose constant coefficient is 0, so window 0 fails
at m = 2 only. (Section 51's j = 1 test did not include the window case, which is why it reported nothing at m = 2.)
The rows flagged at m < j in the logs are empty families (no window fits in 0..2m), not zeros.

**Status of the m + 1 conjecture.** Proved for every m: window 0 (this section); at most m + 1 integer zeros for any
eigen-sequence combination (section 51). Exact: every m-set for m ≤ 18; span ≤ m + 2 for m ≤ 200, ≤ m + 3 for m ≤ 90 and 121 ≤ m ≤ 153,
≤ m + 7 for m ≤ 30 (table in 53.4). Open: a proof for all m-sets for every m. The most promising unfinished route is
2-adic, grouping the central pair of nodes (53.3).

## 6. What is still open after this pass

1. p = 5 is complete (collision side in Lean, section 30). p = 7: answered except for 6 lengths
   (sections 16 to 31; `B16-STATE.md`). Forced: below 21, 22, 25, 27, 29, 32, 36, 43, 50, 57,
   64. Collisions: every other length except 23, 24, 26, 30, 33, 34. 40 is a collision length
   and 47 has an explicit partner (section 42). None of the open lengths has a local
   obstruction (section 41).
2. p = 7 collisions: found (the first at 31 in class 3; section 23).
3. The parity decoder with the least number of means: answered. Odd candidate lengths: section 33.
   An odd length tested against alternatives of any parity, including 2d's even length: the
   parallel lane (commit 001d606, `prime/README.md`), by the same centering on the mean (section 36).
4. A short proof that p = 5, m = 16 has no collision: done (section 32).
5. Exact attainment for all m: proved in a parallel lane (commit 001d606, computer-assisted) and
   replayed here (section 36). Open there: the least support, between 3m/4 - O(log m) and m + 1.
   Here: exactly m + 1 for every m ≤ 18, even for signed weights (sections 48, 53); window 0 proved for every m
   (section 53); still open for every m in general.
6. Crossover at nine for all m: proved (section 35; exact solution of the chain, the limit 2C/3,
   explicit error bounds).
7. Same-length rational minimum with equal products (B15): still 9 <= N(8) <= 12. Size 9 needs two
   monic degree-9 polynomials with positive rational roots that differ only by c·x. Without the
   product condition the minimum is k + 1 for k <= 9 and k = 11 (section 34, Lean).
8. Cylinder and F18: one tick done for every power of two (n = 2, 4 in 7g; n >= 8 by the
   recovery effort's construction, path case rechecked here; section 37). Many ticks without a
   fresh draw inside the site: impossible for these mixtures (section 37).
9. B14's premises: derived (8 to 8d, native in `rooted/`) from F16 fibre by fibre and the
   algorithm's step 5, once step 5 is declared as least turns and least window (14c); the
   answer side only, not permission (14d). The readings step holds for every binary reading
   and is proved in Lean (14l).
9b. Fork and Beal shared one premise: why a step must add a distinction. Derived (10) from
    F22, self-silence and the identity of indiscernibles.
9c. (Status corrected 31 December, section 38: Billy, 28 December, "there are no adopted laws";
    reading W, reading I, P1 and P2 are named ingredients, and P2 was never adopted.) That a step
    happens at all: given reading W (WHY-A-STEP.md). That a next step happens: given reading I
    (11) and no priority in the bare frame (11b); proved for every carrier in Lean (14j), given
    P1 (the law reads profiles only) and P2 (no anchor beyond the pair), see 14m. Under
    history-reading selection a stop is consistent. Billy decided on 2026-12-26: present state
    only (14o). So no last step holds. The turn itself: derived from F2 (witnessed),
    the closed grammar, erase nothing and F6 (14e to 14i; proved in Lean given the two-leaf
    update form, which is checked to N = 64; 14u).
10. Lean: the record's written proofs were not machine-checked here; this folder's spine and
   section 8 are (14h to 14u, `lean/`).
   The Lean sources of the Beal session are not in this collection. The parity argument
   is a classical kind of argument; I did not check the literature for the statement.
