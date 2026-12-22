# tracker #82 recheck probe: look counts in #81 §3.4 (RESULTS.md tables, typed in by hand) under readings of the
# head's "lone early essay followed by a long silence is set aside", and under the owner's example fraction rule.
import statistics as st
RUNS = {  # (level, name): gaps in days, from records/runs/20261027-corpus-count/RESULTS.md §3.4
 ("clause", "Hamilton taxing"): [15, 16, 4, 1, 3, 3], ("clause", "Madison apportionment"): [82, 1, 3, 3, 1],
 ("clause", "Hamilton armies"): [28, 1, 2, 1], ("clause", "Hamilton treaties"): [3, 12, 6, 1],
 ("clause", "Hamilton necessary-proper"): [3, 8, 21], ("clause", "Hamilton supremacy"): [3, 8, 21],
 ("clause", "Hamilton executive"): [1, 3, 1], ("clause", "Madison House elections"): [78, 1, 10],
 ("section", "Hamilton I.8"): [5, 4, 3, 4, 3, 8, 6, 1, 2, 1, 6, 4, 1, 3, 3, 1], ("section", "Madison I.2"): [78, 1, 3, 1, 3, 3, 1],
 ("section", "Brutus I.8"): [56, 14, 7, 7, 7, 7], ("section", "Hamilton II.1"): [2, 1, 3, 1, 2],
 ("section", "Hamilton II.2"): [3, 11, 1, 6, 1], ("section", "Brutus III.2"): [7, 14, 7],
 ("section", "Hamilton I.3"): [107, 1, 81], ("section", "Hamilton VI"): [3, 8, 21],
 ("section", "Madison I.8"): [3, 1, 2], ("section", "Federal Farmer I.2"): [4, 3, 5]}

def lead_vs_max(g, k=3.0):      # lead gap at least k times every later gap
    return len(g) + 1 - (1 if len(g) > 1 and g[0] >= k * max(g[1:]) else 0)
def lead_vs_median(g, k=5.0):   # lead gap at least k times the median later gap
    return len(g) + 1 - (1 if len(g) > 1 and g[0] >= k * st.median(g[1:]) else 0)
def both_ends(g, k=5.0):        # also a lone LAST essay after a long silence (median rule at each end)
    n = lead_vs_median(g, k)
    if len(g) > 1 and g[-1] >= k * st.median(g[:-1]):
        n -= 1
    return n
def fraction(g, f=0.05):        # owner's example: a separate look only if its gap >= f x the run's longest gap
    return 1 + sum(1 for x in g if x >= f * max(g))

print(f"{'run':36s} looks  lead>=3x max  lead>=5x median  both ends  fraction 5%")
for (lvl, name), g in RUNS.items():
    print(f"{lvl:8s}{name:28s} {len(g)+1:5d}  {lead_vs_max(g):12d}  {lead_vs_median(g):15d}  {both_ends(g):9d}  {fraction(g):11d}")
