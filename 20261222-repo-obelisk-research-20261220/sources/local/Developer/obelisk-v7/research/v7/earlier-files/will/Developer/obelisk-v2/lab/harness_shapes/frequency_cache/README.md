# Native cone versus a plain frequency cache

**The plain cache won the full-run cost comparison in all five scenarios
and all eight seeds per scenario.** At the same capacity, it finished
99.90% of the last 1,000 planted tasks without a miss, compared with
94.14% for the cone. On ordinary whole-result write-back it finished
81.74% without a miss, compared with 46.92%. It also loaded fewer
proactive tokens in every seed of both tests.

The cone had two advantages. It reached fresh results across places
before those places had asked for them. It also absorbed the immediate
swap better when it could turn. Neither advantage made up for the
higher full-run cost under one unit per loaded item and 100 per miss.

## What the comparison held fixed

In this [P16 comparison](../../specs/general-harness-principles.md#p16-every-claim-is-scored-against-the-strongest-baseline-with-the-same-information),
the plain policy ranks each place's items by how often that place has
used them. It admits items above the same break-even cost, within the
native allowance of nominally 17,800 tokens. Each policy gets the same
needs and full-sized writes, and learns a need after choosing what to
load for that task. A miss fetches the item at the same cost and updates
use history. The cache sees item IDs and sizes and a place ID. Its
histories are local to the place, with the same faded count formula and
stale cap. On the swap those histories stay with the places. Turning was
on in the native cone for the two swap runs.

The [forecast](forecast.md) and [seal](seal.sha256) define the five
scenarios and the calls. Ordinary fading was 0.998. The fast write-back
comparison used 0.97 with the same stale cap in both policies. Steady
scenarios ran 4,000 tasks. Swap scenarios ran 12,000 tasks and swapped
places 1 and 5 after task 4,000. In plotted angles they share a line at
67.5°. The arrow and axle for the cache are measured from the miss counts
after the run. The cache itself uses no angles.

## What held across seeds

- **Regular write-back.** The cache missed 0.001 of the original
  planted facts per task in the final window, against 0.566 misses per
  task for the cone. The cone still met more *result* needs, 67.22%
  against 64.14%. It met 21.09% of first requests from each non-writer
  place, against 0% for the cache. A cache entry required a prior local
  use. The cone could make a write reachable from elsewhere on arrival.
- **Fast fading.** The cone finished 75.00% of the final tasks without
  a miss, against 70.72% for the cache. The cache loaded 18.0% fewer
  tokens and had lower combined cost in all eight seeds. Both measures
  matter if choosing between completion and load.
- **Swap without writes.** In the first 1,000 tasks the cone led on
  completion overall, 91.29% against 80.91%, and at the swapped places,
  76.03% against 27.38%. The cone reached the 95% recovery criterion
  sooner in six seeds, tied in one, and took 6,250 tasks in seed 7.
  The means were close, at 2,000 for the cone and 1,969 for the cache.
  The medians were 1,375 and 2,000 respectively. Both recovered in all
  eight seeds.
- **Swap with writes.** The cone led at the swapped places in the
  first 1,000 tasks, 40.91% against 20.64%, while the cache led overall.
  Neither policy reached 95% in this run. The cone regained its own
  pre-swap level, within two points, in 1,469 tasks on average against
  2,625 for the cache, and it did so sooner in every seed. Its starting
  completion was lower.
- **Polarity.** In the first block after the swap without writes,
  the fixed axle was 0.96 for the cone and 1.00 for the cache, with
  arrows 0.07 and 0.09. The axles pointed along the swapped line in
  all eight seeds. The direction signal can arise from who misses
  after the swap, even when the cache does no spatial computation.
  The native cone on its current headings read 0.14 for the arrow
  and 0.92 for the axle.

The forecast expected the cache's ordinary write-back advantage and
the cone's head start after the swap without writes. The cone's advantage
on fast-fade late completion and the near-tie in mean recovery times
without writes qualify that forecast. These runs compare the specified
frequency cache and the native harness on the planted workload.

## Reading the tables

All figures are eight-seed means unless indicated. Cache / Tie / Cone
counts use the exact per-seed values. The seal required six seeds to
agree with the mean direction and a minimum difference to call it
clear. Proactive tokens count items loaded before the task. Fallback
tokens count the additional payload fetched after a miss. The cost
readout uses the harness's units, one unit per loaded item and 100
per miss. For the paired latency calculation only, an unrecovered run
counts as 8,250 tasks. An em dash in the per-seed table means that the
run never met that recovery criterion.

## Tasks with nothing missed

| Scenario | Window | Cone | Cache | Cache / Tie / Cone | Call |
| --- | ---: | ---: | ---: | ---: | ---: |
| Planted | All | 83.04% | 93.41% | 8/0/0 | Clear, cache |
| Planted | Final 1,000 | 94.14% | 99.90% | 8/0/0 | Clear, cache |
| Write-back | All | 49.71% | 77.96% | 8/0/0 | Clear, cache |
| Write-back | Final 1,000 | 46.92% | 81.74% | 8/0/0 | Clear, cache |
| Write-back, fast fade | All | 69.42% | 67.99% | 2/0/6 | Close |
| Write-back, fast fade | Final 1,000 | 75.00% | 70.72% | 1/0/7 | Clear, cone |
| Swap | All | 92.95% | 96.12% | 8/0/0 | Clear, cache |
| Swap | Before swap | 95.46% | 99.90% | 8/0/0 | Clear, cache |
| Swap | First 1,000 after swap | 91.29% | 80.91% | 0/0/8 | Clear, cone |
| Swap | Final 1,000 | 99.00% | 99.90% | 7/0/1 | Close |
| Swap with write-back | All | 57.27% | 79.11% | 8/0/0 | Clear, cache |
| Swap with write-back | Before swap | 55.59% | 81.74% | 8/0/0 | Clear, cache |
| Swap with write-back | First 1,000 after swap | 50.69% | 65.54% | 7/0/1 | Clear, cache |
| Swap with write-back | Final 1,000 | 61.95% | 82.16% | 7/0/1 | Clear, cache |

## Proactive tokens loaded per task

| Scenario | Window | Cone | Cache | Cache / Tie / Cone | Call |
| --- | ---: | ---: | ---: | ---: | ---: |
| Planted | All | 13,787 | 11,582 | 8/0/0 | Clear, cache |
| Planted | Final 1,000 | 13,837 | 11,879 | 8/0/0 | Clear, cache |
| Write-back | All | 17,167 | 15,140 | 8/0/0 | Clear, cache |
| Write-back | Final 1,000 | 17,763 | 16,141 | 8/0/0 | Clear, cache |
| Write-back, fast fade | All | 16,853 | 13,679 | 8/0/0 | Clear, cache |
| Write-back, fast fade | Final 1,000 | 17,332 | 14,214 | 8/0/0 | Clear, cache |
| Swap | All | 13,404 | 11,852 | 8/0/0 | Clear, cache |
| Swap | Before swap | 13,432 | 11,879 | 8/0/0 | Clear, cache |
| Swap | First 1,000 after swap | 13,549 | 12,747 | 7/0/1 | Clear, cache |
| Swap | Final 1,000 | 13,223 | 11,877 | 8/0/0 | Clear, cache |
| Swap with write-back | All | 17,378 | 15,808 | 8/0/0 | Clear, cache |
| Swap with write-back | Before swap | 17,652 | 16,141 | 8/0/0 | Clear, cache |
| Swap with write-back | First 1,000 after swap | 17,568 | 16,443 | 8/0/0 | Clear, cache |
| Swap with write-back | Final 1,000 | 17,501 | 16,065 | 8/0/0 | Clear, cache |

## Loaded items plus 100 per miss

| Scenario | Window | Cone | Cache | Cache / Tie / Cone | Call |
| --- | ---: | ---: | ---: | ---: | ---: |
| Planted | All | 134.46 | 108.28 | 8/0/0 | Clear, cache |
| Planted | Final 1,000 | 113.03 | 92.09 | 8/0/0 | Clear, cache |
| Write-back | All | 208.39 | 152.41 | 8/0/0 | Clear, cache |
| Write-back | Final 1,000 | 210.86 | 143.43 | 8/0/0 | Clear, cache |
| Write-back, fast fade | All | 174.03 | 152.07 | 8/0/0 | Clear, cache |
| Write-back, fast fade | Final 1,000 | 161.25 | 140.57 | 8/0/0 | Clear, cache |
| Swap | All | 115.91 | 103.89 | 8/0/0 | Clear, cache |
| Swap | Before swap | 108.55 | 92.09 | 8/0/0 | Clear, cache |
| Swap | First 1,000 after swap | 131.98 | 168.64 | 0/0/8 | Clear, cone |
| Swap | Final 1,000 | 103.45 | 92.09 | 7/0/1 | Clear, cache |
| Swap with write-back | All | 196.40 | 152.93 | 8/0/0 | Clear, cache |
| Swap with write-back | Before swap | 197.98 | 143.43 | 8/0/0 | Clear, cache |
| Swap with write-back | First 1,000 after swap | 223.32 | 225.69 | 5/0/3 | Close |
| Swap with write-back | Final 1,000 | 186.24 | 142.25 | 8/0/0 | Clear, cache |

## Fallback tokens and misses per task

| Scenario | Window | Cone fetch tokens | Cache fetch tokens | Cone misses | Cache misses |
| --- | ---: | ---: | ---: | ---: | ---: |
| Planted | All | 35.79 | 23.97 | 0.28 | 0.19 |
| Planted | Final 1,000 | 7.72 | 0.14 | 0.06 | 0.00 |
| Write-back | All | 97.32 | 44.73 | 0.75 | 0.35 |
| Write-back | Final 1,000 | 95.18 | 23.60 | 0.73 | 0.18 |
| Write-back, fast fade | All | 56.14 | 58.92 | 0.43 | 0.46 |
| Write-back, fast fade | Final 1,000 | 35.59 | 39.31 | 0.27 | 0.30 |
| Swap | All | 15.86 | 15.68 | 0.12 | 0.12 |
| Swap | Before swap | 6.40 | 0.14 | 0.05 | 0.00 |
| Swap | First 1,000 after swap | 34.67 | 91.02 | 0.27 | 0.70 |
| Swap | Final 1,000 | 1.38 | 0.12 | 0.01 | 0.00 |
| Swap with write-back | All | 80.56 | 39.51 | 0.62 | 0.31 |
| Swap with write-back | Before swap | 79.92 | 23.60 | 0.61 | 0.18 |
| Swap with write-back | First 1,000 after swap | 113.84 | 128.74 | 0.88 | 0.99 |
| Swap with write-back | Final 1,000 | 65.78 | 23.29 | 0.51 | 0.18 |

## Miss-free tasks at the two swapped places

| Scenario | Window | Cone | Cache | Cache / Tie / Cone | Call |
| --- | ---: | ---: | ---: | ---: | ---: |
| Swap | Before swap | 96.34% | 99.95% | 4/3/1 | Close |
| Swap | First 1,000 after swap | 76.03% | 27.38% | 0/0/8 | Clear, cone |
| Swap | Final 1,000 | 99.61% | 99.89% | 1/5/2 | Close |
| Swap with write-back | Before swap | 54.62% | 81.63% | 8/0/0 | Clear, cache |
| Swap with write-back | First 1,000 after swap | 40.91% | 20.64% | 0/0/8 | Clear, cone |
| Swap with write-back | Final 1,000 | 61.17% | 82.61% | 8/0/0 | Clear, cache |

## Swap recovery

| Scenario | Required completion | Cone recovered | Cache recovered | Cone mean tasks | Cache mean tasks | Cache / Tie / Cone | Call |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Swap | 95% | 8/8 | 8/8 | 2,000 | 1,969 | 1/1/6 | Close |
| Swap with write-back | 95% | 0/8 | 0/8 | 8,250 | 8,250 | 0/8/0 | Close |
| Swap with write-back | Pre-swap level minus 2 pp | 8/8 | 8/8 | 1,469 | 2,625 | 0/0/8 | Clear, cone |

## Recovery times by seed

| Scenario and criterion | Policy | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Swap, 95% | cone | 1,250 | 1,250 | 1,500 | 1,250 | 1,500 | 1,250 | 6,250 | 1,750 |
| Swap, 95% | cache | 2,000 | 2,000 | 2,250 | 2,000 | 2,000 | 2,000 | 1,750 | 1,750 |
| Swap with write-back, 95% | cone | — | — | — | — | — | — | — | — |
| Swap with write-back, 95% | cache | — | — | — | — | — | — | — | — |
| Swap with write-back, Pre-swap minus 2 pp | cone | 1,250 | 1,750 | 1,250 | 1,500 | 1,500 | 2,000 | 1,250 | 1,250 |
| Swap with write-back, Pre-swap minus 2 pp | cache | 2,000 | 2,500 | 4,250 | 4,000 | 2,250 | 2,250 | 2,000 | 1,750 |

## Written results present before fallback

| Scenario | Final 1,000 tasks | Cone | Cache | Cache / Tie / Cone | Requests across seeds |
| --- | ---: | ---: | ---: | ---: | ---: |
| Write-back | All result needs | 67.22% | 64.14% | 0/1/7 | 4,061 |
| Write-back | First request overall | 55.70% | 50.64% | 0/0/8 | 739 |
| Write-back | First request from each non-writer place | 21.09% | 0.00% | 0/0/8 | 1,111 |
| Write-back, fast fade | All result needs | 61.43% | 47.96% | 0/0/8 | 4,061 |
| Write-back, fast fade | First request overall | 47.75% | 34.53% | 0/0/8 | 739 |
| Write-back, fast fade | First request from each non-writer place | 18.88% | 0.00% | 0/0/8 | 1,111 |
| Swap with write-back | All result needs | 69.47% | 64.41% | 0/0/8 | 3,986 |
| Swap with write-back | First request overall | 46.71% | 50.93% | 5/0/3 | 748 |
| Swap with write-back | First request from each non-writer place | 24.33% | 0.00% | 0/0/8 | 1,107 |

## Arrow and axle strength

| Scenario | Window | Direction frame | Cone arrow / axle | Cache arrow / axle | Cone / cache misses per 250 |
| --- | ---: | ---: | ---: | ---: | ---: |
| Planted | Final 1,000 | Fixed for both | 0.40 / 0.39 | 0.25 / 0.25 | 14.94 / 0.25 |
| Write-back | Final 1,000 | Fixed for both | 0.14 / 0.14 | 0.13 / 0.14 | 183.03 / 45.69 |
| Write-back, fast fade | Final 1,000 | Fixed for both | 0.13 / 0.15 | 0.10 / 0.11 | 67.16 / 76.13 |
| Swap | First 250 after swap | Fixed for both | 0.07 / 0.96 | 0.09 / 1.00 | 234.88 / 396.63 |
| Swap | First 250 after swap | Cone current directions | 0.14 / 0.92 | — | 234.88 / 396.63 |
| Swap | Final 1,000 | Fixed for both | 0.56 / 0.70 | 0.25 / 0.25 | 2.50 / 0.25 |
| Swap | Final 1,000 | Cone current directions | 0.61 / 0.70 | — | 2.50 / 0.25 |
| Swap with write-back | First 250 after swap | Fixed for both | 0.09 / 0.62 | 0.09 / 0.90 | 395.50 / 455.88 |
| Swap with write-back | First 250 after swap | Cone current directions | 0.14 / 0.61 | — | 395.50 / 455.88 |
| Swap with write-back | Final 1,000 | Fixed for both | 0.22 / 0.21 | 0.13 / 0.13 | 127.09 / 44.63 |
| Swap with write-back | Final 1,000 | Cone current directions | 0.30 / 0.23 | — | 127.09 / 44.63 |

## Axle direction in the first 250 tasks after the swap

| Scenario | Policy and direction frame | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Swap | Cone, fixed | 67° | 68° | 68° | 68° | 67° | 68° | 69° | 67° |
| Swap | Cache, fixed | 68° | 68° | 68° | 68° | 68° | 68° | 67° | 68° |
| Swap | Cone, current | 60° | 68° | 63° | 64° | 55° | 71° | 62° | 57° |
| Swap with write-back | Cone, fixed | 67° | 70° | 65° | 70° | 67° | 70° | 69° | 68° |
| Swap with write-back | Cache, fixed | 67° | 68° | 68° | 68° | 67° | 68° | 68° | 67° |
| Swap with write-back | Cone, current | 59° | 63° | 60° | 63° | 60° | 66° | 71° | 76° |

The arrow and axle are normalized strengths from 0 to 1. A block
with one miss can have full strength. The counts in the strength
table show how much evidence goes into each reading.

## Reproduce

Use Node 22.15 or later from the repository root.

```sh
(cd lab/harness_shapes/frequency_cache && shasum -a 256 -c seal.sha256)
node lab/harness_shapes/frequency_cache/run.mjs
node lab/harness_shapes/frequency_cache/score.mjs
```

The first attempt stopped when the live harness changed during the
batch. The scored run used one byte-for-byte copy of the native source
taken before replay. The forecast was kept word for word. The runner
verified the pinned source before and after the experiment, matched
native output using the original shared random stream, and verified
identical event digests for each of the 40 pairs. All 19 native harness
tests passed. A separate smoke check covered cold misses, place-local
history, writing, the stale cap and the token limit in the plain version.

[Raw pairs](runs.jsonl) include exact 250-task counts, by-place misses,
native polarity, fallback payload and the workload digest for each seed
and scenario. [Pinned native source](harness-source/form.mjs) is included
for reruns as the live implementation evolves.
