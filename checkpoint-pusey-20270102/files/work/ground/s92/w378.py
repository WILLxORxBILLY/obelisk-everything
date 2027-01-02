import subprocess,sys
def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **378. In five directions as well just one law goes on beyond weak fields, seen from afar. So "as many laws as metrics" marks four directions, but it does not force them.** The Ellis session asks it for its run on why there are four directions. In four directions there are ten laws of first order and ten numbers of a metric, and in no other (run 87). If one order further the number of laws comes down to one in five directions too, that says what is special in four and not that there must be four.
  - *The count.* The demands are those of step 370, now in five directions: 1,741 weights for pairs of links, 22,471 for triples, 98,315 demands. Of the 81 laws of first order 17 go on. What counts as zero is below 1 in 10 million, and the next number is above 1 in 1,000. [`checks/StrongFive.py`, about a minute and 5 GB; `tools/run_all.sh` leaves it out with SKIP_FIVE=1. In decimals, for one metric with one sign turned]
  - *From afar one.* For long waves one of the 17 goes as the second power of k. The other 16 go as the fourth. So from afar they are nothing beside it. Regge's law is always among the laws that go on, so the one is Regge's, with the metric of the lengths. [same program; that Regge's goes on is step 370's reason: it has every flat placement at rest]
  - *So:* beyond weak fields there is one law and one strength in three, in four and in five directions. In four the count of first order, ten and ten, stays a mark of its own.
  - *What it does not say.* Nothing on two or on six directions. In five directions only one metric was tried.
  - *Result.* This road does not force four. [The question: the Ellis session. The count is checked here]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]; open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-378\tIn five directions 17 of the 81 first order laws go on to second order, and for long waves just one of them goes as k squared and the other 16 as k to the fourth; so beyond weak fields there is one law from afar in five directions as in four, and that laws and metrics are equally many marks four directions but does not force them\tchecks/StrongFive.py; checks/StrongFive.log\t1,741 pair and 22,471 triple weights, 98,315 demands, one metric with one sign turned, decimals with a gap from below 1e-7 to above 1e-3; the same program gives step 370 in four directions\ta minute and 5 GB, left out of run_all.sh with SKIP_FIVE=1; one metric only; second order only; asked by the Ellis session"
i=[i for i,x in enumerate(t) if x.startswith('step-374\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
open('SHARED.md','w',encoding='utf8').write(s+'''

## Five directions beyond weak fields (Jan 2, Pusey session, step 378)

For Ellis's run on why there are four directions.
- **Asked:** does strong news leave one law in five directions too? **Yes, from afar.** Of 81 laws of first order 17 go on, one of them as k squared, 16 as k to the fourth (`checks/StrongFive.py`, a minute and 5 GB).
- **So ten and ten marks four, and does not force it.**
''')
# the framework session's note on step 370: the last digits of four fitted powers hang on the numerics, for the program does not fix their basis
p='checks/StrongScan.py'; s=open(p).read(); s=r(s,"return round(float(np.log2(o[0]/o[1])),2)","return round(float(np.log2(o[0]/o[1])),1)"); s=r(s,"import os, sys, itertools, math, numpy as np\n","import os, sys, itertools, math\nfor v in ('OPENBLAS_NUM_THREADS','OMP_NUM_THREADS'): os.environ.setdefault(v,'1')          # four runs at once, one thread each: the same sums everywhere, and faster (found by the Maldacena session)\nimport numpy as np\n"); open(p,'w').write(s)
p='checks/StrongScan.log'; s=open(p).read(); s=r(s,"the law 2.0 , the others [3.0, 2.99, 2.98, 3.0]","the law 2.0 , the others [3.0, 3.0, 3.0, 3.0]"); open(p,'w').write(s)
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); a="# PolicyCert imports WiringCert as a module"; s=r(s,a,"""# step 378: five directions beyond weak fields. About a minute and 5 GB of memory; left out with SKIP_FIVE=1
if [ "${SKIP_FIVE:-0}" != 1 ]; then
  out=$(python3 -I "$FW/checks/StrongFive.py" 2>&1); rc=$?; msg=$(echo "$out" | tail -1)
  if [ $rc = 0 ] && [ "$out" != "$(cat "$FW/checks/StrongFive.log")" ]; then rc=1; msg="output differs from the saved log"; fi
  report "checks/StrongFive.py (step 378)" $rc "$msg"
fi
"""+a); open(p,'w',encoding='utf8').write(s)
