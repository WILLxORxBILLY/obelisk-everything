"""Verify the independent case bank. No publisher or network access is needed."""
import argparse,hashlib,lzma,os,subprocess as sp,struct,tempfile
from pathlib import Path

here=Path(__file__).resolve().parent
def digest(data):return hashlib.sha256(data).hexdigest()
def check_data(rows,counts,events):
    # Derive the mask menu and sample positions independently of the Rust traversal.
    import itertools
    from collections import Counter
    proper=sorted((sum((j!=0)<<i for i,j in enumerate(states)),sum((j==2)<<i for i,j in enumerate(states)))
                  for states in itertools.product(range(3),repeat=8) if 0 in states)
    assert len(proper)==6305
    vectors=list(struct.iter_unpack('<256Q',counts))
    assert len(vectors)==1597 and len(events)==452954*14
    seen=set()
    for j,row in enumerate(rows.decode().splitlines()[1:]):
        k,path,s,total,e,o=row.split('\t')
        assert int(k)==j and path.split()[0]==path.split()[-1]=='0000' and len(path.split())<=12
        b=vectors[j];support=bytes(u>0 for u in b)
        seen.add(support)
        assert (sum(support),sum(b),sum(1 for x in b if x and x%2==0),sum(x%2 for x in b))==tuple(map(int,(s,total,e,o)))
    assert len(seen)==1597
    j=0;n=0;last=-1;r=0;out=Counter()
    for idx,m,v,a,b,c in struct.iter_unpack('<HBBBBQ',events):
        if idx!=last:
            assert idx==last+1 and (last<0 or r==256)
            last=idx;r=0
        if m==255:
            assert v==r;r+=1
            expected=vectors[idx][v]
        else:
            i,l=divmod((j*1597*6305)//44122,6305)
            assert idx==i and (m,v)==proper[l]
            j+=1
            expected=sum(u for x,u in enumerate(vectors[idx]) if x&m==v)
        assert (expected,int(expected>0),expected%2)==(c,a,b)
        out[a,b]+=1;n+=1
    assert (n,j,last,r)==(452954,44122,1596,256) and out=={(0,0):252193,(1,0):153936,(1,1):46825}
    print('Independent Python audit verified 1597 unique supports and every ordered event and multiplicity')
    vals=Counter(a^b^c for a,b,c in itertools.product((0,2,6),repeat=3))
    assert [vals[k] for k in range(8)]==[7,0,7,0,6,0,7,0]
    assert (2+1)%2==1 and (2+0)%2==0
    print('Reconstructed offset control 7,0,7,0,6,0,7,0, with two support origins and one parity origin')
def main():
    if not __debug__:raise ValueError('Use assertions')
    parser=argparse.ArgumentParser()
    parser.add_argument('--all',action='store_true')
    parser.add_argument('--record',action='store_true')
    parser.add_argument('--published-only',action='store_true')
    a=parser.parse_args()
    if a.record:assert a.all and not a.published_only
    with tempfile.TemporaryDirectory() as w:
        d=Path(w)
        if not a.published_only:
            sp.run(['rustc','--edition','2021','-O','-C','overflow-checks=yes',here/'Check.rs','-o',d/'check'],check=True)
            args=[d/'check',d]+(['--all'] if a.all else [])
            raw=sp.check_output(args)
            if a.record:(here/'all.log').write_bytes(raw)
            reference=(here/'all.log').read_bytes().splitlines()
            if not a.all:reference=[x for x in reference if not x.startswith(b'All 10477917')]
            assert raw.splitlines()==reference
            print(raw.decode(),end='')
        manifest='';bank=[]
        for file in ['routes.tsv','counts.u64le','events.bin']:
            h=here/(file+('.xz' if file!='routes.tsv' else ''))
            if a.record:
                content=(d/file).read_bytes()
                h.write_bytes(content if file=='routes.tsv' else lzma.compress(content,preset=5))
            data=h.read_bytes()
            if file!='routes.tsv':data=lzma.decompress(data)
            if not a.published_only:assert (d/file).read_bytes()==data
            manifest+=digest(data)+'  '+file+'\n';bank.append(data)
        if a.record:(here/'raw.sha256').write_text(manifest)
        assert (here/'raw.sha256').read_text()==manifest
        check_data(*bank)
if __name__=='__main__':main()
