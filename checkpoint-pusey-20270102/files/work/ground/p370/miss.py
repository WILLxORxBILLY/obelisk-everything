import sys; sys.dont_write_bytecode=True; import StrongScan as T, numpy as np, inspect
src=inspect.getsource(T.one)
for h in ('2e-2','2e-3','6e-4','2e-4','6e-5'):
    s=src.replace("h=2e-3; I=np.eye(10)*h",f"h={h}; I=np.eye(10)*h").replace("bool(np.linalg.norm(N@y-c)<1e-4*np.linalg.norm(c))","float(np.linalg.norm(N@y-c)/np.linalg.norm(c))").replace("S=metric(V,L,law[:n]/np.linalg.norm(law[:n]))","S=g").replace("if rest.shape[1] and name.startswith('four, skewed')","if False"); ns=dict(T.__dict__); exec(s,ns); print('step',h,ns['one'](('four, skewed',4,T.SK))[-1][-1],flush=True)
