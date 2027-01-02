# Candidate rules f(share) for how likely an answer is, given a sharp record. Do the answers of a full set of silent questions add to one?
import numpy as np
rng=np.random.default_rng(8)
rules={'the share itself':lambda x:x,'step 41 cubic':lambda x:(1+(2*x-1)**3)/2,'share squared':lambda x:x**2,'smooth sine':lambda x:np.sin(np.pi*x/2)**2,
 'largest share wins':lambda x:(x>.5)*1.+(abs(x-.5)<1e-12)*.5,'always one half':lambda x:np.where(x<1e-12,0,np.where(x>1-1e-12,1,.5))}
def vec(d): v=rng.normal(size=d)+1j*rng.normal(size=d); return v/np.linalg.norm(v)
def basis(d): q,_=np.linalg.qr(rng.normal(size=(d,d))+1j*rng.normal(size=(d,d))); return [q[:,k] for k in range(d)]
sh=lambda p,q:abs(np.vdot(p,q))**2
def adds(f,sets): return int(all(abs(sum(f(np.array(x)) for x in s)-1)<1e-9 for s in sets))
one=[]; joint=[]; seq=[]; prodok=True
for _ in range(400):
    p=vec(2); one.append([sh(p,q) for q in basis(2)])
    P=vec(4); joint.append([sh(P,q) for q in basis(4)])
    # one question after another: ask the first thing; only if the answer is q2, ask the second thing
    r=vec(2); q1,q2=basis(2); s1,s2=basis(2); rec=np.kron(p,r)
    s=[sh(p,q1),sh(rec,np.kron(q2,s1)),sh(rec,np.kron(q2,s2))]; prodok&=abs(s[1]-sh(p,q2)*sh(r,s1))<1e-9; seq.append(s)
print('share of a joint answer = product of the shares:',prodok)
col={k:[] for k in ('one','joint','seq','sure')}
for n,f in rules.items():
    a=(adds(f,one),adds(f,joint),adds(f,seq),int(abs(f(np.array(0.))-0)<1e-9 and abs(f(np.array(1.))-1)<1e-9))
    for k,v in zip(col,a): col[k].append(v)
    print(f'{n:20s} one pair adds to one: {a[0]} | two pairs, any full set: {a[1]} | one question after another: {a[2]} | sure when it must be: {a[3]}')
o=['# Rules for how likely an answer is. Columns measured by chance.py on 400 random records and questions each. Force decides.',
 'model Rules {\n  case [share, cubic, squared, sine, largest, half]\n}',f'read sure = {col["sure"]}',f'read adds_one_pair = {col["one"]}',f'read adds_in_turn = {col["seq"]}','read is_share = [1, 0, 0, 0, 0, 0]',
 'read alone = change(sure, adds_one_pair)','prove force(alone, 1, is_share, "free")','read two = change(sure, adds_in_turn)','prove force(two, 1, is_share, 1)','prove force(two, 0, is_share, 0)','prove force(sure, 1, is_share, "free")']
open('chance_force.obl','w').write('\n'.join(o)+'\n')
# with no record at all: which additive reading does no motion change? Every nonzero meaning is the trace of an other pair, so it must read 0.
import itertools
for r in (1,2,3):
    G=[(x,z) for x in range(2**r) for z in range(2**r)]; pc=lambda v:bin(v).count('1')&1; B=lambda u,v:pc(u[0]&v[1])^pc(u[1]&v[0])
    made={(u[0]^v[0],u[1]^v[1]) for u in G for v in G if B(u,v)}
    print(f'{r} pair(s): meanings that are the trace of some other pair: {len(made)} of {4**r}; never made: {[m for m in G if m not in made]}')
