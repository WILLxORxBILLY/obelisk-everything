# 04 · Forcing a sign without choosing a named actor

## 1. What is forced

In the paired grammar with p≥1 initially positive actors P and q≥0 initially negative N, take the full admissible actor symmetry within each type. Each actor must hit exactly twice, and every pair of distinct actors interacts. E is skipped in the paid order and may be interposed at its prescribed even cut. Allow a controller to grant a **set** of actors. Require all resolutions of its grants to succeed. As in [the drive argument](DRIVE.md), this is separate from providing any physical execution.

* Positive return can be forced using counts and types alone.
* A negative return is possible iff p≥2 and q≥1. Such a return cannot be forced by any controller blind to permutations of equally occupied actors of a type. Under symmetry of conditional choice probabilities the maximum negative probability given success is 1/2 when negative is possible.
* One temporary two-way distinction over an attained count state suffices for negative return. Its physical realization must preserve the order of two open actors, not merely announce that some choice is available.

## 2. What is supplied

At even paid depth the options are an unused P or an open N. At odd depth they are an unused N or an open P. Here open means used once. The number of open P minus open N is zero at even depth and one at odd depth. The guard follows by counting earlier hits by other actors. See [paired admission](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9482c83c9a6ad3cfd634c27f2df10d38a773f95f/new/joint-acquisition-frontier/PAIRED-HIT-STRUCTURAL-REDUCTION-20270101.md).

The blindness hypothesis is precise. At the first prefix with two open actors of one type the conditional law of the remaining sequence is invariant under interchanging those two names. For universal choice replace invariance of probabilities with invariance of the set. Type-equivariant Markov policies on labeled counts satisfy the hypothesis, as do policies retaining anonymous type and occupancy histories alone. A private ordering, label-specific preference, unequal rates identifying the earlier arrival or a reference root may break it. No claim is made for an arbitrary fixed asymmetric scheduler.

## 3. Minimum repair

**Lower bound.** Until there are two open P there is at most one open actor of either type. Pairs are nested or disjoint. After opening a P one can close it or open an N. After opening that N one must close it or open a second P. A completed word that never reaches two open P has positive parity. Indeed removing an adjacent double costs even inversion parity, and successive removal gives the empty word. Thus every negative word has a first fork with two open P and one open N.

Fix that prefix. Interchange just the two open P on the remaining suffix. Both have one occurrence left, so this swaps two distinct entries of the full word and flips its inversion sign. The suffix remains legal by the count symmetry and is equally possible by blindness. There are no fixed points. Consequently

    Pr(negative | complete) = ½ Pr(first fork reached | complete)

whenever completion has positive probability. This argument works with stalls if the symmetry includes the completion event. In particular conditioning on deliberate failure may not be used to evade the hypothesis. A robust universal policy cannot force negative. For the initial 44 words, 32 meet the fork and 12 are nested-only under uniform counting, giving 16 negative. This is a statement about those weights only.

**Positive construction.** At even depth close any open N if possible, else open an unused P. At odd depth open any unused N if possible, else close an open P. Every N pair is adjacent and nested in a P pair. There is no second open P. All branches complete positively.

**Negative construction.** At the first three paid steps grant unused P, unused N, unused P. Call the arrivals i,j,k. Retain which of i,k was already open when the pair formed. At the fourth close i, the older P. At the fifth close j. Run the positive rule thereafter. After removing the subsequent adjacent N pairs and subsequent adjacent P pairs the word is i j k i j k, which has odd parity. If the fourth instead closes k, the result is positive. In all cases remaining counts can be exhausted. No named choice is needed among any of the unused candidates. Equal randomized choice at the fourth attains the blind probability bound. If p<2 or q=0 the fork cannot be reached.

This also proves a sharp conditional price. At the fork the two exchanged arrivals have identical counts. No single-valued equivariant unlabeled state over this fibre can break their exchange and guarantee negative. A mark pointing to one of the two gives exactly two alternatives, transportable with the names, resolving the ambiguity. This is a local two-way alphabet **given the current pair**, not an invariant scalar under the exchange or a globally addressable name for one bit. It is erased after selection. In the original four-actor circuit [a co-turned root](SHADOW.md) supplies a distinction from the original coordinates. That circuit uses a different, repeat-free route family and needs no counts.

**What deterministic complete selection costs.** If an entire named serial word must be supplied by an equivariant deterministic mechanism with a single initial symmetry-breaking seed, the seed space must contain at least p! q! states. A full spelling uses every name. Its stabilizer in the type-permutation group is trivial. Any symmetry fixing a seed fixes its output word, hence the seed orbit is free. Conversely a full ordering within each type provides p! q! seeds and instantiates either construction deterministically when feasible. This price is for a full deterministic word. The sign-only mandate leaves the resolution of ties to the realizing contacts.

[Finite controls](anonymous.py) enumerate branches on 28 profiles through seven actors and independently pair legal suffixes through five actors. [Output](data/anonymous.json)

## 4. Next reduction

A physical tie law can itself carry information. Determining whether a proposed realization is order-blind requires testing its full conditional continuation, including the waiting rule and persistent analog state. Equivariance of a static gate drawing alone does not establish that symmetry of the actual paths.
