def lin(ns,vs):
    hs=[1/n for n in ns]; k=len(hs); mh=sum(hs)/k; mv=sum(vs)/k
    b=sum((h-mh)*(v-mv) for h,v in zip(hs,vs))/sum((h-mh)**2 for h in hs)
    return mv-b*mh
def rich(n1,v1,n2,v2,p=1):
    r=(n2/n1)**p; return (r*v2-v1)/(r-1)
sets={
 'acr fitted':{6:559.34,12:629.16,24:651.99,36:663.42,48:669.84},
 'acr written':{6:16.213,12:149.68,24:378.31,48:525.14},
 'bal24 fitted':{6:2.1872,12:0.72224,24:0.57654,48:0.58094},
 'bal24 written':{6:0.19833,12:0.2767,24:0.36945,48:0.46052},
 'bal6 fitted':{6:0.25736,12:0.29048,24:0.31426,48:0.32862},
 'bal6 written':{6:0.18497,12:0.23546,24:0.27843,48:0.30775},
}
import itertools
for k,d in sets.items():
    ns=sorted(d)
    print(k)
    for m in range(2,len(ns)+1):
        for c in itertools.combinations(ns,m):
            print('  lin fit',c, round(lin(c,[d[n] for n in c]),4))
