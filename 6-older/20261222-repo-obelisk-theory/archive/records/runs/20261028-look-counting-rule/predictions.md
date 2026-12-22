# Predictions, written by hand before rule86.py first ran (tracker #86)

```text
tracker: #86   owner: quintus-prime (second instance)   reviewer: as the issue names (never the owner)
written: 2026-10-28, before rule86.py existed. Not committed before the run (the owner commits nothing); the
  head may check this file's text against the script's output. Every number here follows from #81's gap lists
  by arithmetic, so these are checks of the code, not findings. The only things a count can "find" here are
  slips in the hand reading.
```

## P0. Gate (the script must stop if this fails)

Under the identity rule (every distinct date one look) the script reproduces #81 RESULTS §3.1/§3.3/§3.4 for the
primary reading (W1, omitted anchors in): clause grain, stands with at least 4 looks 8, with at least 6 looks 2,
usable literal 4 / trimmed 7 at four looks and 2 / 2 at six; section grain 10 and 5, literal 8 / trimmed 10 at
four and 4 / 4 at six. Its gap lists equal the reviewer's hand-typed RUNS in review-probe-supply82.py for all 18
runs, and its lead-vs-longest (k 3), lead-vs-median (k 5) and fraction (5%) counts equal the reviewer's output.

## P1. #82's two six-look calendars (Hamilton 15:16:4:1:3; Madison 82:1:3:3:1)

| wording | Hamilton | Madison |
|---|---|---|
| lead gap vs median of later gaps, k 3 | 5 (15 >= 3 x 3.5) | 5 |
| same, k 5 / k 10 | 6 / 6 | 5 / 5 |
| lead gap vs longest later gap, any k from 1 to 27 | 6 | 5 |
| fixed day threshold 28 / 42 / 60 | 6 | 5 |
| fraction of longest gap 4 / 5 / 6% | 6 | 2 |
| bursts under 2 / 4 / 7 days | 5 / 4 / 3 | 4 / 2 / 2 |

So the head's lean (median, "Hamilton six, Madison five") holds only for k above 15/3.5 = 4.29 and up to 82/2 =
41. The longest-later-gap reading holds for every k from 15/16 up to 82/3 = 27.3.

## P2. #81's table, hand reading

- Clause grain: every set-aside wording turns Madison's apportionment run into the five-look burst, drops
  Madison on House elections (78:1:10) to 3, and leaves Hamilton on the taxing power at 6 or 7. So the six-look
  supply at clause grain is 1 under every set-aside wording and under the fraction rule, and 0 under bursts of
  4 days or more. Stands with at least four looks: 7 (House elections lost) under the set-aside wordings.
  Trimmed usable at four: 6 (House elections lost; Fed 10 freed changes nothing else).
- Section grain: Hamilton I.3 (107:1:81) keeps 4 under both relative set-aside wordings and drops to 3 under any
  fixed threshold up to 107 days. Six-look supply 5 under set-aside wordings (Madison I.2 8 to 7, Brutus I.8 7
  to 6 or 7), 4 under the fraction rule (Madison I.2 to 2).
- Fixed day threshold 28: Hamilton on armies (28:1:2:1) is set aside to 4; at 42 and 60 it keeps 5.
- Brutus I.8 (56:14:7:7:7:7): set aside under the median reading for k up to 8, under the longest-gap reading
  for k up to 4, under fixed thresholds 28 and 42, not at 60.
