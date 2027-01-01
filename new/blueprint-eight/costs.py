"""Enumerate emitted, evaluated source calls. Exclude interpreter internals and diagnostics."""
from verify import *
def bill(g):
    src=g.run().decode()
    body='\n'.join(src.splitlines()[4:-3])
    c=sum(g.cost.values(),Counter())
    assert body.count(' = ')==c['assign']
    assert c['graph']==len(re.findall(r'^G\d+ = turn\(',body,re.M))==2*len(ENC[g.t])+9
    assert c['graph']+c['profile']==body.count('turn(')
    for op in ['read','word','compare','change','other','produce','covers']:
        assert c[op]==body.count(op+'(')
    assert c['mul']+c['inv']+c['sign']==body.count('enact(')
    assert c['sign']==body.count('"sign"') and c['inv']==body.count('"inv"')
    assert c['mul']==sum(('enact(' in l and '"' not in l) for l in body.splitlines())
    # Three-operand enact calls contain no nested subexpression in this emitter.
    ternary=len(re.findall(r'enact\(\w+,\w+,\w+\)',body))
    assert ternary==(0 if g.mode=='temporal' else 2 if g.mode=='terminal' else 12)
    c['binaryProducts']=c['mul']+ternary
    c['assertions']=3
    c['checkWidth']=sum(len(r.split(',')) for r in re.findall(r'covers\(\[([0,]+)\]',body))
    c['addressTurnsHit']=c['graph']-1
    return len(src),dict(sorted(c.items()))
def main():
    jobs=[json.loads(l) for l in (BASE/'evidence/native.jsonl').read_text().splitlines()]
    index={r['label']:r for r in jobs}
    assert len(index)==2376
    for t in 'EU':
        for m in MODES:
            cases=[bill(Machine(t,w,m)) for w in histories()]
            vals=[s for s,_ in cases]
            assert all(cost==cases[0][1] for _,cost in cases)
            print(t,m,'bytes',min(vals),max(vals),cases[0][1])
            sample=Machine(t,'ABCDDABC',m)
            b=sample.run()
            assert digest(b)==index[sample.label]['src']
            assert all(index[name(t,w,m,-1)]['bytes']==s for w,s in zip(histories(),vals))
            for w in histories():
                for f in range(8):assert index[name(t,w,m,f)]['bytes']==index[name(t,w,m,-1)]['bytes']+13
            if t=='E' and m=='terminal':
                for stage,c in sample.cost.items():print('   ',stage,dict(c))
    print('Total canonical source bytes generated',sum(j['bytes'] for j in jobs))
if __name__=='__main__':main()
