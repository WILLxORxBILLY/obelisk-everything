import sys, math, numpy as np, io, contextlib; sys.path.insert(0,'/tmp/claude-0/s/503938981348/scratchpad/work/ground/p362'); sys.dont_write_bytecode=True
with contextlib.redirect_stdout(io.StringIO()): import newton as N
# a straight pull along other links: d through the corners of the net. All waves with k . d = 0. Expected for the same law in every direction: change of the link times k^2 = - |d|^2 / 2
rng=np.random.default_rng(1)
for d in ((0,0,0,1),(1,0,0,0),(0,1,0,0),(1,0,0,1),(0,1,1,0),(1,1,0,1),(0,1,1,1),(1,1,1,1)):
    o=[]
    for _ in range(4): k=rng.normal(size=4); dd=np.array(d,float); k-=dd*(k@dd)/(dd@dd); k*=.05/np.linalg.norm(k); tau=np.zeros(15,complex); tau[N.E[d]]=1; l,err,z,_=N.answer(k,tau); o.append((l[N.E[d]].real*.05**2/(dd@dd),err))
    print('pull along',d,': change of the link, per length squared, times k^2, four waves by lot',[round(x,4) for x,_ in o],'; error %.0e'%max(e for _,e in o))
# news that is not balanced: one time link alone (not the whole line)
k=np.array([.03,.02,.01,.04]); tau=np.zeros(15,complex); tau[N.T]=1; l,err,z,_=N.answer(k,tau); print('one time link alone, unbalanced: part that no lengths answer %.3f'%err)
