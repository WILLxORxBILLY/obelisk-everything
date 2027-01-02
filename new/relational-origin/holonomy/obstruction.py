"""The twenty ambiguous occurrences versus the entire recurrent experiment."""
from unions import *
def test(m,S):
    return run(m,S,[[0]*9 for _ in S])
if __name__=='__main__':
    O=states[9:109]
    T=[s for s in O if 'phase'in s[2]]
    bits7=[m for m in partitions()if max(m)=='1']
    control={}
    for key,A in [('twins',T),('work',O),('one more',T+[states[41]])]:
        d=control[key]={m:test(m,A)for m in bits7+['0123']}
        print(key,len(A),{m:f['depth']for m,f in d.items()})
    failures={a[1]:[m for m in bits7 if not test(m,[a])['depth']]for a in O}
    assert [j for j in failures if '0011'in failures[j]]==[41,84]
    assert [m for m in bits7 if control['twins'][m]['depth']]==['0011']
    assert control['twins']['0011']['depth']==5 and control['twins']['0123']['depth']==3
    assert not any(control['one more'][m]['depth']for m in bits7)
    # Independently failing single-cut experiments. A union of tests is not
    # required to let different cuts compare observations with one another.
    def covers(A):return len(set(sum([failures[i]for i in A],[])))==7
    assert not any(covers(A)for A in combinations(failures,3))
    core=[18,22,41,42]
    assert covers(core)
    print('single-cut minimum 4',[(k,failures[k])for k in core])
    examples={}
    for m in bits7:
        k=next(i for i in core if m in failures[i])
        t=states[k];H=t[2]['H'];w=test(m,[t])['witness']
        a,b=[A[2:4]for A in w]
        L=w[0][4];V=[sorted(set(L)).index(c)for c in L]
        assert w[1][4]==L
        examples[m]=dict(k=k,H=H,V=V,a=a,b=b)
        print(m,k,V,a,b)
    save('obstruction.json',enc(dict(control=control,failures=failures,examples=examples))+'\n')
    code=Path('Rounds.in').read_text()+'\n'
    for m,z in examples.items():
        code+=f"\n-- E cut {z['k']}, known to the tester if desired.\n"
        code+=f"theorem case{m} : cert {int(m[::-1],2)} {z['H']} {z['V']} {max(z['V'])+1} "+" ".join(str(i)for i in z['a']+z['b'])+" = true := by decide +kernel\n"
        code+=f"#print axioms case{m}\n"
    save('Rounds.lean',code+'end Rounds\n')
