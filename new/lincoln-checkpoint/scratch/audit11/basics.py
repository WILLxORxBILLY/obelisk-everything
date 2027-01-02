from lib import *
rng=np.random.default_rng(1)
for k,F in FAMS.items():
    e=np.linalg.eigvalsh(F.adj.astype(float)); vals=sorted({round(float(x),6) for x in e}); d=F.adj.sum(1)
    print(k,'members',F.n,'degree',set(d.tolist()),'eigenvalues of the table of otherness',vals)
    # K(y)z=K(z)y
    y,z=rng.random(F.n),rng.random(F.n); assert abs(F.K(y)@z-F.K(z)@y).max()<1e-12
F=FAMS['full3']
for x0 in ([1,1,0],[1,1,1],[3,1,1],[5,2,1],[1000,1,0],[1000,1,1],[1000,1000,1]):
    z,A,v=F.solve(x0); a=np.arccos(2*A)*180/np.pi; print(x0,'z_c',z,'v',v.round(5),'v/v0',(v/v[0]).round(5),'angles',a.round(3),'tan',np.tan(a*np.pi/180).round(4),'sum of angles',a.sum().round(8))
