"""Use native post-turn comparisons to choose the static extra carrier. Then run both phases."""
import sys
from synthesize import a,arr
import synthesize as bp
m=7
def orbit(bank,S,Z,H,K,E,sub):
    L=S[:]
    # Try every prepared tag as the actor. Compare all returned grades with
    # each head, then derive the subset keeping exactly the old owner.
    rows=[(i,j) for i in range(m) for j in range(m)]
    bp.col(L,'pool',[f'turn({Z[j+1]},{Z[i+1]})' for i,j in rows])
    L.append('read positive = '+arr(f'compare({Z[j+1]},{Z[i+1]})' for i,j in rows))
    for k in range(m):L.append(f'read b{k} = compare({H[k]},pool)')
    for k in range(m):L.append(f'read o{k} = other(b{k},change(b{k},b{(k-1)%m}))')
    L+=['refute covers(positive,o0)','prove force(positive,1,o0,"free")']
    R=a.lang('Carriers'+bank,'\n'.join(L))
    choice=[]
    for i in range(m):
        admissible=[j for j in range(m) if R['positive'][m*i+j] and
               [k for k in range(m) if R['o%d'%k][m*i+j]]==[i]]
        assert len(admissible)==1
        choice+=admissible
    assert choice==[(i+1)%m for i in range(m)]
    print(bank,'derived neighbours (0-based)',choice)
    L=S[:];cache={}
    def put(s):
        if s not in cache:
            v='node'+str(len(cache));cache[s]=v;L.append(v+' = '+s)
        return cache[s]
    def op(i,z,entry=False):
        d,v,c=H[i],H[i-1],Z[choice[i]+1]
        mark=put(sub(E['mark'],d,v,z))
        signal=put(f'other(turn({z},{mark}),{mark})')
        # signal is z at the owner and zero elsewhere.
        base=put(sub(E['launch'],d,v,z)) if entry else z
        return put(f'other({base},turn({c},{signal}))')
    docs=[Z[0]]
    for i in range(m):
        x=put(f'turn({H[i]},{Z[0]})')
        for _ in range(2):
            docs.append(x);u=op(i,x);x=put(f'turn({u},{x})')
    # Every station on every phase and x. Test all grades, including silent calls.
    ok=[];probes=[];U=[];ZZ=[];expected=[]
    for idx,z in enumerate(docs):
        for i in range(m):
            u=op(i,z)
            ok.append(f'compare({u},{z})')
            U.append(u);ZZ.append(put(f'turn({u},{z})'))
            expected.append(int(idx>0 and (idx-1)//2==i))
            probes.append(f'compare({H[i]},' + z + ')')
    L+=['read visible = '+arr(probes),'read offered = '+arr(ok),'read predicted = '+arr(expected),
        'prove covers(offered,predicted)','prove force(offered,1,predicted,1)',
        'prove force(offered,0,predicted,0)','refute covers(visible,predicted)']
    bp.audit(L,'actor',U);bp.audit(L,'post',ZZ)
    # Fixed ascending scans from original x. Only the first station has
    # the launch attachment. Its term is identical in all five scans.
    for mode,wires in [('shared',[0]*7),('private',list(range(7)))]:
        slots=[Z[0]]*(max(wires)+1);tape=[];cols=[];end=[]
        for _ in range(5):
            for i,j in enumerate(wires):
                z=slots[j];u=op(i,z,i==0)
                cols.append(f'compare({u},{z})')
                slots[j]=put(f'turn({u},{z})');tape.append((u,j))
            end.append(slots[0])
        for u,j in tape[::-1]:slots[j]=put(f'turn({u},{slots[j]})')
        bp.audit(L,mode+'phase',end);bp.audit(L,mode+'undo',slots)
        L.append('read '+mode+'hit = '+arr(cols))
    L+=['prove covers(sharedhit,privatehit)','prove force(privatehit,1,sharedhit,1)',
        'prove force(sharedhit,0,privatehit,0)']
    R=a.lang('Orbit'+bank,'\n'.join(L))
    assert R['offered']==expected
    x=K[0]
    grades=[x]+[u for i in range(m) for u in (K[i+1],K[i+1]^K[choice[i]+1])]
    for name in ['actor','post']:
        assert bp.signatures(R,name)==[bp.sense(bank,
           (K[choice[i]+1] if name=='actor' else z^K[choice[i]+1]) if expected[m*k+i] else z)
           for k,z in enumerate(grades) for i in range(m)]
    for mode in ['shared','private']:
        assert R[mode+'hit']==[1,0,0,0,0,0,0]*5
        assert bp.signatures(R,mode+'phase')==[bp.sense(bank,k) for k in [grades[1],grades[2]]*2+[grades[1]]]
        assert set(bp.signatures(R,mode+'undo'))=={bp.sense(bank,x)}
    # F22 quotient for the observable panel and full attempted-action alphabet.
    panels=[tuple(expected[i:i+m]) for i in range(0,len(expected),m)]
    actions=[[idx+(-1 if idx%2==0 else 1) if row[i] else idx for idx,row in enumerate(panels)] for i in range(m)]
    Q=a.core(bank+'Orbit',records=a.classes(panels),targets=list(range(len(grades))),actions=actions)['memory']
    assert Q['states']==m+1 and 'collision' in Q['target']
    for i,f in enumerate(Q['actions']):
        assert a.runprog(bank+'Orbit'+str(i),f,Q['ids'])==Q['ids']
    print(bank,'grades',grades,'hit quotient',Q['states'],'five spans',R['sharedhit'])
    return grades
