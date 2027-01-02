"""Force first. Reissue the bank, then search for which event a correlated meter can select."""
from pathlib import Path
exec(Path('../../reset/native.py').read_text().replace('../descent','../../descent').split("pin8=")[0])
from collections import Counter
from functools import reduce
def col(n,x):return 'read '+n+' = '+line(map(int,x))+'\n'
def allof(z):return reduce(lambda x,y:'change('+x+','+y+')',z)
def par(z):return reduce(lambda x,y:'other('+x+','+y+')',z)
by={}
for k in 'EU':
    # All 256 cases. The actor closure, comparison and w5 are reissued.
    src=Path('../../selection/data/Cells'+k+'.obl').read_text().replace("refute ","prove ")
    src+=col('ones',[1]*256)
    src+='read hit = '+allof('other(ones,w5r'+str(i)+')' for i in range(3))+'\n'
    src+='prove covers(q,hit)\nprove covers([w5r0,w5r1,w5r2],hit)\n'
    v,js=panel('Fibre'+k,src)
    assert [j['satisfied'] for j in js[-2:]]==[False,True]
    cells=Counter(zip(v['q'],v['hit']))
    assert [cells[b,h] for h in (0,1) for b in (0,1)]==[119,105,17,15]
    by[k]=[v['q'],v['hit']]
    print(k,'q alone collision',js[-2]['evidence']['collision'],'q by retained hit',sorted(cells.items()))
# Compress the 256 rows to their 4 actually occupied types, tensor a fresh
# full Bell address z. Keep all multiplicities when going back to the source.
pairs=sorted(cells)
u=[(q,h,z) for q,h in pairs for z in range(256)]
n=len(u)
src='model PairFlag { case '+str(n)+' }\n'+col('one',[1]*n)
for i,a in enumerate('qh'):src+=col(a,(x[i] for x in u))
for i in range(8):src+=col('z'+str(i),(z>>i&1 for q,h,z in u))
for x in (0,1):
    src+='read at'+str(x)+' = '+allof('z0' if x and i==0 else f'other(one,z{i})' for i in range(8))+'\n'
src+='read select = change(at0,h)\n'
for i,(q,h) in enumerate(pairs):
    src+='read c'+str(i)+' = '+allof([a if b else 'other(one,'+a+')' for a,b in [('q',q),('h',h)]])+'\n'
for m in range(16):
    src+='read f'+str(m)+' = '+par(['other(one,one)']+[f'c{i}' for i in range(4) if m>>i&1])+'\n'
    src+=f'read error{m} = other(change(at0,f{m}),change(at1,other(one,f{m})))\n'
    src+=f'read seen{m} = other(q,error{m})\n'
    for target in ['q','h','select']:
        src+=f'prove covers([at0,at1,seen{m}],{target})\n'
v,js=panel('PairFlag',src)
ids=[[m for m in range(16) if js[3*m+j]['satisfied']] for j in range(3)]
assert ids==[[0,15],[],[6,9]]
m=next(m for m in ids[2] if all(v[f'seen{m}'][i]==h for i,(_,h,z) in enumerate(u) if z==0))
assert m==6
for mask in range(16):
    x=v[f'error{mask}']
    assert all(sum(x[i:i+256])==1 for i in range(0,n,256))
for k,(Q,H) in by.items():
    t=np.asarray(v['seen'+str(m)]).reshape(4,256)[2*np.array(Q)+np.array(H)]
    assert np.array_equal(t[:,0],H)
    assert np.all(np.sum(t!=np.array(Q)[:,None],axis=1)==1)
    assert t[:,0].sum()==32
    assert sorted(Counter((q,h) for q,h in zip(Q,H)).values())==[15,17,105,119]
print('16 schedules q / h / gated h forced',ids)
print('first direct hit rule',m,'missed h twin',js[3*m+1]['evidence']['collision'],'per chart 65536 equally weighted pairs, 32 accepts')
save('receipts',receipts)
