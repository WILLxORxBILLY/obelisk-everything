"""With the actual four-wire names visible, find the worst prefix for all parameters."""
from independent import TIMES,report_word
from collections import Counter
if not __debug__:
    raise RuntimeError('Enable assertions')
words={(r,t):report_word(r,t)[1] for r in range(8) for t in range(9)}
def transcript(trial):
    r,t,a,b=trial
    return tuple(words[r,t][i] for i in TIMES[a,b])
trials={(r,t,a,b):transcript((r,t,a,b)) for r,t in words for a,b in TIMES}
assert len(trials)==47520
for n in [30,31]:
    groups=Counter(w[:n] for w in trials.values())
    print('Named reports:',n,'distinct prefixes:',len(groups),'maximum class:',max(groups.values()))
    if n==31: assert len(groups)==47520
left,right=(0,3,16,29),(1,1,16,31)
assert trials[left][:30]==trials[right][:30] and trials[left][30]!=trials[right][30]
print('30 readings agree on',left,'and',right)
print('Report 31 differs:',trials[left][30],trials[right][30])
print('31 named readings determine all four parameters.')
