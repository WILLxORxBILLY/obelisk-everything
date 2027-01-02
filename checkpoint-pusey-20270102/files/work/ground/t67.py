import itertools,sys
sys.path.insert(0,'/tmp/claude-0/s/503938981348/scratchpad/work/helpers')
src=open('/tmp/claude-0/s/503938981348/scratchpad/work/helpers/stage/HelperScan.py').read(); exec(src[:src.index("def main():")])
M={'I':((1,0),(0,1)),'X':((0,1),(1,0)),'Y':((0,-1j),(1j,0)),'Z':((1,0),(0,-1))}
def kron(a,b): return tuple(tuple(a[i][j]*b[k][l] for j in range(len(a)) for l in range(len(b))) for i in range(len(a)) for k in range(len(b)))
def form(t,u):
    r=0
    for w,c in t.items():
        m=M[w[0]]
        for ch in w[1:]: m=kron(m,M[ch])
        r+=c*sum(u[i].conjugate()*m[i][j]*u[j] for i in range(len(u)) for j in range(len(u)))
    return r
one={'I':1,'X':1,'Y':1,'Z':1}
two={'II':2,**{w:1 for w in('XI','YI','ZI','IX','IY','IZ')},**{w:2 for w in('XX','YZ','ZY')}}
for n,t,U in((1,one,None),(2,two,(-2-1j,-1+1j,-1+1j,3-2j))):
    A=answers(n); print(n,'cell(s): joint answers',len(A),'least value',min(sum(s*t.get(w,0) for w,s in st.items()) for st in A))
    if U is None: U=min(((complex(a,b),complex(c,d)) for a,b,c,d in itertools.product(range(-2,3),repeat=4)),key=lambda u:form(one,u).real)
    print('  form at u =',U,':',form(t,U))
