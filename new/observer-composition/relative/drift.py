"""Paired histories. Stronger receiver sees every unlabelled comparison graph."""
from experiment import *
def defeat():
 d,codes,lab=targets()
 for n,b in banks.items():
    O={s:canon(decode(s,b)) for s in codes}
    sig={s:grade(s,b)%4 for s in codes}
    for kind in (O,sig):
        v=codes[0];front={v:(0,'')}
        for i,a in enumerate(program['u']+'BABDCD'):
            v=move(v,a);nxt={}
            for s,(cost,w) in front.items():
                for f in ops:
                    k=move(s,f)
                    if i==16 and (lab['Y'][codes.index(k)] in (None,1)):continue
                    if kind[k]==kind[v]:nxt[k]=min(nxt.get(k,(100,'')),(cost+(a!=f),w+f))
            front=nxt
        price,word=min(front.values())
        assert price==(6 if kind is O else (3 if n=='E' else 2))
        assert lab['Y'][codes.index(move(codes[0],word[:17]))]==0
        if kind is O:assert word=='YBYBAYXDAXABXAYAXYCDBCB'
        # Recheck the entire backward history too.
        for i in range(24):
            assert kind[move(codes[0],word[:i])]==kind[move(codes[0],(program['u']+'BABDCD')[:i])]
        raw=Body(n);raw.apply(word[:17])
        assert raw.s==tuple(decode(move(codes[0],word[:17]),b))
        taps=raw.anon(census(n),word[17:])
        raw.apply(word[:17][::-1]);assert raw.s==tuple(b)
        code=raw.finish((1,0),taps)
        label='Graph' if kind is O else 'Count'
        keep(root/(n+'Drift'+label+'.obl'),code)
        with tempfile.TemporaryDirectory()as tdir:raw.run(Path(tdir)/'test.obl',code)
        print(n,label,'minimum one-way substitutions',price,word,'false +1 instead of zero, all replies agree through inverse')
if __name__=='__main__':defeat()
