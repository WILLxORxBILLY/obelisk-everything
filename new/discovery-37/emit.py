from blocks import *
S="""import Std.Tactic.BVDecide
namespace Obelisk37
-- One selected axis among all the places capable of separating this pair.
def singleton (w : BitVec 64) : Bool := (w != 0) && ((w &&& (w - 1)) == 0)

"""
for i,(seed,rows) in enumerate(zip(json.load(open('seeds.json')),json.load(open('blocks.json')))):
    tests=[]
    for m,k,u,j in rows:
        g=L[k];h=set(seed)&g
        assert u in G[g] and j in G[g] and all(A[v][u]==A[v][j] for v in h)
        b={v for v in outer if A[v][u]!=A[v][j]}
        assert m==sum(1<<outer.index(v) for v in b)
        # Verify necessity directly on every sufficient completion of this fibre.
        n=0
        for t in itertools.combinations(g-inside,4-len(h)):
            if len({bytes(A[v][r] for v in h|set(t)) for r in G[g]})==16:
                n+=1
                assert len(set(t)&b)==1
        assert (len(h),len(b),n) in [(3,8,8),(2,4,16)]
        tests.append('singleton (panel &&& 0x%016x)'%m)
    S+=f'def survives{i} (panel : BitVec 64) : Bool :=\n  '+' &&\n  '.join(tests)+'\n'
    S+=f'theorem impossible{i} (panel : BitVec 64) : survives{i} panel = false := by\n  unfold survives{i} singleton\n  bv_decide\n#print axioms impossible{i}\n\n'
Path(os.environ['OUT'],'Terminal.lean').write_text(S+'end Obelisk37\n')
