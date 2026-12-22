import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import mine as M
exps=M.load(); B=M.BASEP
used=[(e,o) for e in exps for o in [M.measure(e,B)] if 'idx' in o]
used.sort(key=lambda x:x[0]['key'])
for e,o in used[::5][:11]:
    print("\n#",e['key'],"burned" if e['burned'] else "", "share %.2f idx %.2f rise %.1f pred %.1f top %.0f"%(o['share'],o['idx'],o['rise'],o['pred'],o['top']))
    for lab in ('DRY','WET'):
        r=[w for w in e['runs'][lab] if not w['runon']][0]
        x=M.clean(r['raw'])
        print(" ",lab," ".join(f"{t:g}/{q:g}" + ("" if rr>0 else "z") for t,rr,q in x))
        print("   steps:", [(round(I), round(x[s[0]][0],1), round(x[s[-1]][0],1), round(M.mean(M.win(x,s,5 if lab=='WET' else 10,None)),1) if len(M.win(x,s,5 if lab=='WET' else 10,None))>=1 else None) for I,s in M.steps(x)])
