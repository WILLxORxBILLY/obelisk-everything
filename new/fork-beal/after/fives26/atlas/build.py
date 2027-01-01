"""Link native sources to an offline interactive matrix and three audits."""
import sys,hashlib,json,csv,io,re
from pathlib import Path
from collections import defaultdict
native=Path('../native')
sys.path.insert(0,str(native.resolve()))
from five import rows,C,R,slots,labels,out,gates,pack,reference,expected,evaluate,source,path26
from alias import control
from bank import words,cell

def load(name):return json.loads((native/name).read_text())
def sha(x):return hashlib.sha256(x).hexdigest()
def emit(name,text):
    b=text.encode();file=Path(name)
    if '--write'in sys.argv:file.write_bytes(b)
    assert file.read_bytes()==b
    print(name,len(b),sha(b))
def table(name,header,body):
    t=io.StringIO();writer=csv.writer(t,lineterminator='\n')
    writer.writerow(header)
    writer.writerows(body)
    emit(name,t.getvalue())

proof=load('certificate.json');sym=load('symbolic.json');alias=load('alias.json')
assert proof['C']==C and proof['R']==R and proof['slots']==slots and proof['labels']==labels
assert proof['rows']==rows and proof['path']==path26
assert (native/'TwoFives.obl').read_text()==source()
assert (native/'Alias.obl').read_text()==control()
for name,r in [('TwoFives.obl',proof),('Alias.obl',alias)]:
    assert sha((native/name).read_bytes())==r['native']['sha256']
assert sym['source']==proof['native']['sha256']
assert proof['native']['cost']['checker']==len(gates)==4454
assert alias['native']['cost']['checker']==4453
X=rows+[alias['cells']]
W,Y=evaluate()
# Re-evaluate the literal listing offline at the additional point.
Y2=expected(X[-1])
assert Y2[938]==1
assert all(len({(z[i],z[j])for z in rows})==256 for i in range(5)for j in range(5,10))
assert len(Y)==len(out)==4488
assert all(Y[j]==pack(expected_value)for j,expected_value in enumerate(zip(*map(expected,rows))))
assert sym['dimension']==4489 and sym['excess']==6 and proof['nativeRank']==251

def bits(z):
    a=reference(z[:5])[-1]
    b=reference(z[5:])[-1]
    return [a,b,a&b,z[1]&z[5]&1,z[0]&z[5]&1]

def mask_row(m):
    z=[sum(m>>t&1 for t,J in enumerate(slots)if i in J)%2 for i in range(10)]
    resid=[x^z[0]for x in z[1:5]]+[x^z[5]for x in z[6:]]
    return z,pack(resid)
masks=[mask_row(m)for m in range(256)]
groups=defaultdict(list)
for m,(_,k) in enumerate(masks):groups[k].append(m)
assert len(groups)==64 and all(len(v)==4 for v in groups.values()) and groups[0]==sym['relations']
assert all(sorted(m^n for n in groups[k])==groups[0]for m,(_,k) in enumerate(masks))

def stage(i,j):
    if i*j==0:
        s=max(i,j)
        if s==0:return 0
        if s==66:return 4
        return 1 if (s-1)%13<4 else 2
    if max(i,j)==66:return 5
    return 3
bill=[0,0,*proof['stages']]
entries=[(i,j,stage(i,j)) for i in range(67)for j in range(67)]
coords=[sum(s==k for i,j,s in entries)for k in range(6)]
assert coords==[1,40,90,4225,2,131] and sum(bill)==4454
names=['unit','tap','contrast','cross','class XOR','finish']
table('basis.csv',['A','B','stage','output','ones_on_256'],
    ((i,j,names[s],'unit'if s==0 else 'y'+str(i*67+j-1),256 if s==0 else Y[i*67+j-1].bit_count())for i,j,s in entries))
table('cases.csv',['index','source']+[g+str(i)for g in 'AB' for i in range(5)]+['Q_A','Q_B','joint','y938','alias_y938'],
    ((i,'calibration'if i<256 else 'held',*z,*bits(z))for i,z in enumerate(X)))
table('masks.csv',['mask','slot_numbers_1_based','A_site_parities','B_site_parities','residual_integer','equivalent_masks'],
    ((m,' '.join(str(j+1)for j in range(8)if m>>j&1),' '.join(map(str,z[:5])),' '.join(map(str,z[5:])),k,' '.join(map(str,groups[k])))for m,(z,k)in enumerate(masks)))
# Compact data for browser. Wire indices and operands are regenerated from
# the statement order in five.py, independently checked against full sources.
data=dict(rows=X,q=cell['signs'],representatives=[words[i]for i in cell['representatives']],
          slots=slots,tags=labels,stageCount=coords,bill=bill,local=proof['local'],basis=proof['basis'],
          corr=proof['correction'],omissions=proof['omissions'],sym=sym,path=path26,C=C,R=R,
          nativeRank=proof['nativeRank'],aliasFailures=alias['full_mismatch'],
          nativeHash=proof['native']['sha256'],aliasHash=alias['native']['sha256'])
embed=json.dumps(data,separators=(',',':'))
emit('data.json',embed+'\n')
emit('index.html',Path('page.html').read_text().replace('@EMBED@',embed))
print('PASS 4,489 coordinates, 257 exact cases, all 25 pair projections, 256 masks and 64 residues')
