import importlib.util
sp=importlib.util.spec_from_file_location('d6','d6.py'); d6=importlib.util.module_from_spec(sp); sp.loader.exec_module(d6)
for st in ([1,2,4,8,16],[1,1,2,2,4,8]):
    W=d6.World(st,d6.split); live=[w for w in W.S if any(d6.split(u,w) for u in W.S)]
    for N0 in (300,1000,3000,10000,30000,100000):
        while len(W.items)<N0: W.oldest()
        print(st,N0,[W.x[w] for w in live],'least unused/N',round(min(W.unused(w) for w in live)/N0,3))
