"""Import and invert the 425-proposal monitor, cross-check rollback, break provenance."""
from trials import *
from compile24 import *
from controller import table
import csv
def peer(exe,write):
    assert table(N)==(P/'controller.tsv').read_text()
    with (P/'pins.tsv').open() as f:
        for i,row in enumerate(csv.DictReader(f,delimiter='\t'),1):
            b=(P/row['file']).read_bytes()
            assert digest(b)==row['sha256']
            assert hashlib.sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest()==row['blob']
    assert i==41
    print(i,'Git blobs and SHA256 digests verified')
    js=(P/'pins/UNLABELLED-ROLLBACK-20270101.md').read_text().split('```js\n')[1].split('```')[0]
    print(sp.check_output(['node'],input=js.encode()).decode().strip())
    src=(P/'pins/Monitor.obl').read_bytes()
    r,log=trial(exe,src,'Entropy40')
    assert len(log['flips'])==25
    v=r['values']
    def read(key,k,i):return sum(v[key+str(j)][i]<<j for j in range(k))
    def encode(q):return q['g']+256*q['local']
    for i in range(425):
        q,a=divmod(i,5)
        assert read('old',12,i)==encode(S[q]) and read('act',3,i)==a
        j=S[q]['next'].get(str(a),q)
        assert read('want',13,i)==2*encode(S[j])+int(j!=q)
    assert all(v['err'+str(i)]==[0]*425 for i in range(25))
    print('Entropy 40 unchanged. 425 old/actor/new tuples, 25 judgment reversals.')
    return log
def edit(src,**entries):
    for key,rhs in entries.items():
        src,n=re.subn('^'+key+' = [^\\n]+',key+' = '+rhs,src,flags=re.M)
        assert n==1
    return src
def main():
    p=argparse.ArgumentParser()
    p.add_argument('exe');p.add_argument('--write',action='store_true')
    opt=p.parse_args()
    logs=[peer(opt.exe,opt.write)]
    def test(n,s,bad=()):
        src=s.encode();r,log=trial(opt.exe,src,n,bad)
        if n!='Original':record('native/'+n+'.obl',src,opt.write)
        logs.append(log)
        return r['values']
    src=complete('E','ABCDEDABC')
    ref=test('Original',src)
    # Move the controller without issuing the intended comparison.
    for name,f in [
        ('Fabricated',dict(f4hit=cmp('p0','p0'),f4cross='[f3after,f4actor]')),
        ('Split',dict(f4hit=cmp('f4actor','f3after'),f4cross='[read(braid([role6i4,f3after],0),0),f4actor]')),
        ('Repeat',dict(f4cross='braid([f4actor,read(braid([f4actor,f3after],0),0)],0)')),
        ('Copy',dict(f4hit=cmp('other(role2i3,other(p1,p1))','f3after')))]:
        got=test(name,edit(src,**f))
        assert got==ref,name
        print(name,'identical complete value map',digest(dump(got))[:16])
    # Witness damage before the protected sampling cut poisons both tests.
    v=test('BeforeSample',edit(src,witnessWord='enact(incoming,live6i4,minus)'),(0,2))
    assert v['targetError']==1 and v['childError']==0 and not v['signedRoots']
    print('Early W corruption breaks deferred sample. Returned target is wrong, root audit fails.')
    g=test('ForceCut','''model Decision {
 port [a,b]
 compare = [2,1]
}
read bare = [0,0,0,0]
read genuine = [1,0,0,0]
read committed = [1,0,0,0]
read sameProfile = [1,1,0,0]
refute covers(bare,genuine)
refute covers(sameProfile,genuine)
prove covers(committed,genuine)
prove force(committed,1,genuine,1)
refute force(bare,0,genuine,1)
refute force(bare,0,genuine,0)
''')
    assert g['genuine']==[1,0,0,0]
    print('Bare event is Undetermined. The separately protected record separates one genuine class.')
    record('evidence/controls.jsonl',b''.join(dump(l)+b'\n' for l in logs),opt.write)
    print(len(logs),'programs and',sum(len(l['flips']) for l in logs),'individual opposite judgments')
if __name__=='__main__':main()
