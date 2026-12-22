# "Count the failures", repaired run: fixed before anything is run (agent-written, 2026-11-11)

Authority: Will answered "Run one repaired version, or move on?" with "One repaired run" (the label
of the reply button). I told him I would do it once, with rules fixed beforehand, and stop on the
bench whatever the outcome. Standard Python on this machine; no install, no spending; files outside
the repository; independent review before anything is reported as a finding.

Written before the script exists. What I already know from the first run and its review: default
tipping sizes (about 5.5 of 24); that the leak under small challenges is set largely by how noisy
choice is; that a robust "how far the others moved at a minority of 3" was the best lead among 24
tried after the fact. All twelve conditions below are new.

## The question

At matched noise, does the size of the leak under a small failed challenge tell how large a
challenge it takes to overturn the group's name?

## What is repaired

1. The private pull now follows the name the group actually settled on (it is switched on after
   settling, followed by 10,000 meetings for the agents to absorb it).
2. Two dials that should move the tipping size, both at the same noise (sharpness 0.1,
   exploration 0.03): the pull toward the group's name (matching pays 100%, 80% or 65%, the rest
   is paid for using the group's name), and how attractive the rival is (matching on the rival
   name pays the same, or 50% more). With the two kinds of learner that is twelve conditions.
3. One simple statistic, fixed now, instead of an extrapolation: the **leak at 3** = the typical
   (median) use of the rival name by unforced agents under a minority of 3, minus the same with no
   minority, over the last 45,000 meetings of a 60,000-meeting challenge. Only challenges that
   failed are counted.
4. The true tipping size is measured more finely: every minority size from 4 to 20, 16 runs
   each, plus 40 runs each at 0, 2 and 3. Tipping size = the size at which half the runs end the
   challenge with the unforced agents using the original name less than half the time.
5. Recovery is measured in bins of 50 meetings.
6. Seeds repeat exactly. Runs whose group had not settled (under 90% on one name) are dropped
   and counted.

## Three possible outcomes (fixed now)

- **Uninformative** if the true tipping sizes cannot be measured reliably (rank agreement between
  two halves of the runs below 0.85), or if more than two conditions have fewer than 20 failed
  challenges at a minority of 3.
- **Pass** if, across the conditions, the rank agreement between leak at 3 and true tipping size
  is -0.7 or stronger (more leak, smaller tipping size), AND predicting each condition's tipping
  size from the others (straight line in the logarithm of the leak, leaving that condition out)
  has a smaller typical miss than guessing the others' average.
- **Fail** otherwise.

A leak that cannot be told from zero (less than twice its uncertainty) is scored as its
uncertainty, that is, as "at most this small".

Stated plainly: the overall test is easy if only the pull matters, because both numbers move with
it. The harder evidence is reported alongside and I will not hide it: (a) for each of the six
pairs that differ only in how attractive the rival is, does the more attractive rival (which
should tip sooner) show the larger leak; (b) the same test within each kind of learner; (c) the
tipping size after 15,000 meetings against after 60,000; (d) the recovery time after release;
(e) how much the third name rises.

## My predictions (may fail)

1. The tipping sizes will be measured reliably (0.85 or better).
2. The overall test will pass, mostly on the strength of the pull.
3. The attractiveness of the rival will NOT be read: fewer than five of the six pairs will show
   the larger leak for the more attractive rival, although it tips sooner. If so, failures read
   how firmly a group holds its own name but not how tempting the alternative is.
4. Predicting from the others will beat the average guess.
5. Recovery will take 100 to 300 meetings and will not change with the pull.

## Not claimed

Nothing here is about real systems or about the theory. This is the last run on this bench under
this go.
