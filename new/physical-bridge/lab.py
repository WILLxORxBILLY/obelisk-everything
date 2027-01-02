from echo import *
P=(W@flat[Z]).reshape(-1,16,16)+J[0]
ray=[]
for a in P:
 x=a[np.flatnonzero(a.diagonal())[0]]
 x=x//max(x)
 assert np.array_equal(16*np.outer(x,x),a*(x@x))
 ray.append(x.tolist())
def mat(k):
 return np.rint(1e10*np.asarray(k,float)).astype(np.int64).tolist()
a=json.loads((data/'echo.json').read_text())
a.update(ray=ray,grades=G,A=A.tolist(),J=J[G].tolist(),Ti=Ti.tolist(),Ri=Ri.tolist(),codes=code.tolist(),
         spice=json.loads((data/'spice.json').read_text()))
Path('Lab.html').write_text(Path('lab.template').read_text().replace('__DATA__',json.dumps(a,separators=(',',':'))))
