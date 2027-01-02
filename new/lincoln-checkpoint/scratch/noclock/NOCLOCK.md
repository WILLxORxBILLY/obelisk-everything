# What "no scheduler, no global clock" forces

Agent-written, Dec 26, 2026. Not audited.

Sources: "REMEMBER OBELISK IS PURE MARKOVIAN NO GLOBAL CLOCK" (quoted in `framework-20261223/FRAMEWORK.md` line 732) and "NO SCHEDULER. ZERO SCHEDULING." (quoted in `deep-pass-20261222/WRITE-UP.md` line 108, branch modest-ramanujan, as an engineering ruling).

**The reading (mine):** if nothing schedules the acts, then what gets made cannot depend on which act comes first.

**Setting.** Reading I: an item is a derivation, that is, a start item or [actor, target]. A law says which positive pairs may be performed. It may read the meanings of the pair and how many items of each meaning are present (decision 4 allows that). It may not read names (P2) or derivations (P1). At any stage, any allowed acts may be done, one or many at a time. No allowed act waits for ever.

**N1. Once ever is not an extra premise.** The same actor on the same target makes the same derivation ("Same construction", F14). Doing it again adds nothing. "Again in every round" needs rounds, so it needs a clock.

**N2. If more company never forbids an act, order never matters.** Every fair order makes the same items. [Lean: `same_items`]

**N3. The other way round, for laws that count items.** From {is, isn't}, 8 laws read "2, 3, 4, or 5 and more items present" and allow the first step. Only the law that always allows gives one result in every order. This rules out "only while fewer than four items are present", the law that escaped the first audit. [Python: every order, up to 6 items]

**N4. One step forces them all.** If more company never forbids, no names are read, and a step happens with only two things present, then every positive pair is performed in every company. [Lean: `one_step_forces_all`, `one_pair`] It needs that any other pair can be carried to any other by a map that keeps comparison. True on one, two and three pairs [Python: 6, 120 and 2,016 pairs]. From the start with one item of every meaning, the same holds. [Lean: `even_start`]

**N5. So** decision 1 (a step happens), reading I, P1, P2 and "no scheduler" give: every positive comparison is performed, once, and it never stops. The premise "the law does not read what else is present", which the first audit found missing, is replaced by "no scheduler".

**Limits**
- Only for the two starts the project considers. For other starts it can fail: on two pairs, start {a, b, c, a+d} with the law "perform if some third item is silent to both". A step happens, order never matters, and b with a+d is never performed.
- It says nothing about silent pairs. A law that also performs them is not excluded.
- N3 is an enumeration, not a proof for all laws. A law that forbids for a while and then allows again might still give one result.
- "No scheduler means order cannot matter" is a reading. The other reading is that order matters and nothing fixes it.

---

# After the audit (Dec 26). N5 above is withdrawn as worded.

**My mistake.** "NO SCHEDULER. ZERO SCHEDULING." is not about Obelisk's process. An AI had set up an hourly job, and Billy told it to stop and work straight through (`7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/5`, messages 84 to 87). "NO GLOBAL CLOCK" is about Obelisk, but it does not say that order cannot matter. The best root is "there is no clock in Obelisk (order is the order of what each step needs)" (`deep-pass-20261222/STATE.md` line 12, branch modest-ramanujan), and it supports the reading only by an argument.

**What holds** (the auditor's theorem, `audit3/AUDIT3.md` section 10; written proof, not in Lean; I checked each step by hand). Suppose: an item is a derivation, with no copies; the law reads only the meanings of a positive pair and the counts of each meaning, and no names; nothing that stays allowed waits for ever; what gets made does not depend on order; a step happens; the start is {is, isn't} or one item of every meaning. Then every positive pair is performed, in every order, and it never stops.

One step in that proof needs a line more. In "U holds the start item and at least one trace for each member of V", the traces [v, b] must be made before the last trace of type (is, isn't). They can be: the last item x of U is not yet made, so the traces [x, v'] are still to come, and by order-independence U is the same set in every order.

**Withdrawn or corrected**
- "Again in every round needs a clock": false. Repeating without rounds passes the same test. "No copies" is a premise.
- "More company never forbids" is, for the start {is, isn't}, the missing premise in other words. It is not needed in the theorem above.
- N3 fails beyond the eight laws: some laws forbid for a while and still give one result.
- N4 already fails on one pair, from {is, isn't, both, both}.
