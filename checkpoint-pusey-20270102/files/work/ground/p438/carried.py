# Finster's demand: each question about a place (each way the place's things can answer that is no silence) is carried by one made thing of that place. Counted in every linked start, not only where each two are other.
import sys; sys.dont_write_bytecode=True; sys.path.insert(0,'/tmp/claude-0/s/503938981348/scratchpad/work/ground/keep426')
import AskingSides as S
def look(adj):
    n=len(adj); A=[sum(1<<u for u in l) for l in adj]; im=[0]*(1<<n)
    for x in range(1,1<<n): b=x&-x; im[x]=im[x^b]^A[b.bit_length()-1]
    om=lambda a,b: bin(im[a]&b).count('1')&1
    made={1<<i for i in range(n)}; new=set(made)
    while new:
        add={x^y for x in new for y in made if om(x,y)}-made; made|=add; new=add
    q=len(set(im))-1; return len(made),q,len({im[x] for x in made}-{0})==q
full=lambda m:[[j for j in range(m) if j!=i] for i in range(m)]
print('each two other, m: made, questions, all carried',{m:look(full(m)) for m in range(2,10)})
L=[a for n in range(2,7) for a in S.linked(n)]
for n in range(2,7):
    X=[(a,look(a)) for a in L if len(a)==n]; ok=[a for a,r in X if r[2]]; rec=[S.ellis(a) for a in ok]
    print(n,'things: linked starts',len(X),'; all questions carried in',len(ok),'; of these with a record (three sides)',sum(rec))
for n in (7,8):
    T=S.trees(n); ok=[a for a in T if look(a)[2]]; print(n,'things, trees',len(T),'; all carried in',len(ok),'; with a record',sum(S.ellis(a) for a in ok),'; shapes (how many each joins)',[sorted((len(l) for l in a),reverse=True) for a in ok][:6],[look(a)[:2] for a in ok][:6])
