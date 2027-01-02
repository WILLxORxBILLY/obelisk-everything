# If chance plays a part, how many must act at once?

Date: Dec 30, 2026 (UTC). Draft, before audit 23. Nothing in the repository was changed.

## What is given
- Billy, Dec 29: whether two things get compared depends on "only those two". Dec 30: "Must everything that can be compared get compared sooner or later?" "Yes, all of it" (both reported by other sessions).
- Dec 30: "If chance picks what's compared next, should only the two things themselves affect the odds?" "Yes, only those two". With no names and meanings only, all ready ones are then alike (step 146).
- Not given: that chance plays a part at all.

## Setting
Acts come in beats. At a beat there are N things, k comparisons are ready, and m of them are picked by chance, all alike. m may depend on N and k in any way. m = 1 is one at a time. m = k is all together.

## Claim
1. **Nothing is left out exactly when the sum of m/k over all beats has no end.** (A given ready comparison is passed over at a beat with chance 1 − m/k.)
2. **So the number of things must grow very fast.** k is at least about N√N, whatever the run was (step 150; `Late.many_ready`), and at most N². If from some beat on the number of things goes from N to at most N^p, with a fixed p below 3/2, the sum is finite, and endlessly many allowed things are never made, with chance 1.
   - One at a beat, a hundred at a beat, a doubling at each beat, a growth by any fixed factor at each beat: all of these lose things.
   - Enough: a fixed share of all that is ready, at each beat. Then N goes to about its square, times that share.
3. **So with "yes, all of it", if chance picks and nothing is favoured, the world must all but square itself, again and again.** Else chance has no part in what gets compared, or something looks at more than the two (for example at who has waited longest).

## Why (2) holds
Let N_t be the number of things at beat t, so m = N_{t+1} − N_t, and k ≥ c N_t^{3/2} for large N_t. Look at m/k ≤ (N_{t+1} − N_t) / (c N_t^{3/2}).
- Beats with N_{t+1} ≤ 2 N_t: the term is at most 2^{3/2}/c times the area under x^{−3/2} from N_t to N_{t+1}. All these areas together are at most 2/√N_0.
- Beats with N_{t+1} > 2 N_t: the term is at most N_t^{p − 3/2}/c, and N_t at least doubles from one such beat to the next. So these terms fall at least like a power of 2.
Both sums are finite, and small if N_0 is large. So m' given comparisons that are ready late are all passed over for ever with a chance as near to 1 as one likes. [paper]

## Seen
From 100 x and 100 y, chance that a given comparison, ready at the start, is never picked (`late/beats.py`):

| At each beat | Never picked so far | Beats | Things by then |
|---|---|---|---|
| one act | 0.992 | 39,800 | 10^4 |
| a hundred acts | 0.989 | 99,998 | 10^6 |
| things double | 0.982 | 192 | 10^59 |
| things grow tenfold | 0.887 | 58 | 10^59 |
| N becomes N^1.4 | 0.876 | 10 | 10^47 |
| one in ten of all that is ready | 0.478, then 0.282; × 0.9 at each beat, so to 0 | 7, then 12 | 10^58, then 10^1827 |
