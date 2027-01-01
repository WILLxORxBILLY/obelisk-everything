"""One continuous identifying sequence. No reset, pinned wire or inverse assumption under the state bound."""
from routing import *
from experiment import Body,keep,recode
from pathlib import Path
import tempfile
Q='ABABCDCD'
startCut=bytes([pair(1,0)])
def run():
    d,states,answers=targets()
    pending={s:list(ops)+[''] for s in states}
    stack=[(startCut,None)];edges=[]
    while stack:
        s,prev=stack[-1]
        if pending[s]:
            word=Q+pending[s].pop()
            stack.append((move(s,word),(s,word)))
        else:
            if prev:edges.append(prev)
            stack.pop()
    edges.reverse()
    assert len(edges)==378 and not any(pending.values())
    steps='';s=startCut
    for k,w in edges:
        assert s==k;steps+=w;s=move(s,w)
    assert s==startCut and len(steps)==3348
    test=steps+Q
    assert 'XY' not in test
    table={}
    # Append a return *after* verification, then the nonreal program, anonymous read and restoration.
    for n,b in banks.items():
        val={s:grade(s,b)%4 for s in states}
        labels={s:tuple(val[move(s,Q[:i])]for i in range(9)) for s in states}
        assert len(set(labels.values()))==54
        word=steps+Q+Q[::-1]
        raw=Body(n);s=startCut
        seq=[val[s]];t=0
        for a in word:
            raw.apply(a);s=move(s,a)
            assert tuple(decode(s,b))==raw.s
            seq.append(val[s])
        assert raw.s==tuple(b) and s==startCut
        seen={};base={}
        for k,w in edges:
            assert labels[k]==tuple(seq[t:t+9])
            if len(w)==8:base[k]=move(k,w)
            else:seen[k,w[-1]]=move(k,w)
            t+=len(w)
            assert tuple(seq[t:t+9])==labels[move(k,w)]
        assert len(base)==54 and len(seen)==324
        assert len(set(base.values()))==54
        assert all(seen[k,j]==move(base[k],j)for k in states for j in ops)
        # A deterministic controller with a single added state passes the whole test.
        shadow=(startCut,True)
        def next55(s,a):
            if s==shadow:return move(startCut,'X'+('B' if a=='Y' else a))
            return shadow if s==startCut and a=='X' else move(s,a)
        def reply(s):return val[move(startCut,'X') if s==shadow else s]
        comp=startCut
        for i,a in enumerate(test):
            comp=next55(comp,a);assert reply(comp)==seq[i+1]
        assert reply(next55(next55(startCut,'X'),'Y'))!=val[move(startCut,'XY')]
        from experiment import census
        raw.apply(program['u'])
        taps=raw.anon(census(n))
        raw.apply(program['u'][::-1])
        assert raw.s==tuple(b)
        code=raw.finish(recode(1),taps)
        with tempfile.TemporaryDirectory() as tdir:raw.run(Path(tdir)/'flight.obl',code)
        keep(Path('controls')/(n+'Tour.obl'),code)
        print(n,'54 fingerprints, 378 blocks, 3356 unknown attempts. 55-state control distinguishes XY. Native continuous prices',raw.count)
        table[n]=dict(test=test,returns=seq[:len(test)+1],states=[s[0] for s,w in edges],blocks=[w for s,w in edges],price=raw.count)
    keep(Path('tour.json'),json.dumps(table,separators=(',',':'))+'\n')
if __name__=='__main__':run()
