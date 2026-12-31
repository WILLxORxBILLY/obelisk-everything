"""Logical storage for the acquisition cuts, excluding later audit outputs."""
import json,re
from collections import Counter
from pathlib import Path
from hashlib import sha256
root=Path(__file__).resolve().parent
def items(s):
    k=0;i=0
    for j,c in enumerate(s):
        if c in '([':k+=1
        elif c in ')]':k-=1
        elif c==',' and not k:yield s[i:j];i=j+1
    yield s[i:]
def cost(row,cut):
    ns=row['ports'];p=(ns-1).bit_length()
    n=row['cuts'][cut][0]
    src=(root/'native'/(row['name']+'.obl')).read_text().splitlines()
    names=src[1].split('[')[1][:-1].split(',')
    typ={x:('port',p) for x in names}
    def signature(z):
        if z in typ:return typ[z]
        if z in ('0','1'):return 'bit',1
        if z.startswith('['):
            a=[signature(v) for v in items(z[1:-1])]
            return ('lines' if a[0][0]=='line' else 'list'),sum(v for _,v in a)
        f,s=z[:-1].split('(',1);args=list(items(s))
        if f=='line':return 'line',2*p
        if f=='read':
            if args[0].startswith('['):
                q=[signature(v) for v in items(args[0][1:-1])]
                # Dynamic profiles and ports are selected in disjoint tables.
                assert len(set(q))==1,q
                return q[0]
            assert signature(args[0])==('tuple',16) and args[1]=='0'
            return 'profile',8
        if f=='braid':return 'tuple',16
        if f=='compare':
            if signature(args[1])[0]=='lines':return 'reading',4
            return 'bit',1
        if f=='other':
            k=signature(args[0])
            if k[0] in ('port','profile'):return 'profile',8
            assert k==signature(args[1])
            return k
        assert f in ['branch','covers','change']
        return 'bit',1
    lines=src[4:4+n]
    last={};assign=[];total=0
    for i,line in enumerate(lines):
        l,z=line.split(' = ');key=l.split()[-1]
        for arg in re.findall(r'\b\w+\b',z):
            if arg in typ:last[arg]=i
        assert key not in typ
        typ[key]=signature(z);total+=typ[key][1]
        assign.append(key)
    saved=['sealed'] if row['name'].startswith(('Min','Wire')) else ['packet','changed','advance','accepted']
    # Include installed inputs separately. No extra snapshots after a release.
    for s in saved:last[s]=n
    drops=Counter()
    high=live=0
    for i,v in enumerate(assign):
        live+=typ[v][1];high=max(high,live)
        drops[last.get(v,i)]+=typ[v][1]
        live-=drops[i]
    assert live==sum(typ[v][1] for v in saved)
    print(row['name'],cut,'binding count',n,'sum of result bits',total,'peak bits',high,'kept',live,'model bits',ns*ns,'assignment bytes',len('\n'.join(lines))+1)
def main():
    allrows={}
    for ix in ['minimal','native','feedback','controls','rack','ordered']:
        for s in (root/'evidence'/(ix+'.jsonl')).read_text().splitlines():
            row=json.loads(s);key=row['name']
            assert key not in allrows
            file=root/('peers' if key=='Aggregate' else 'native')/(key+'.obl')
            raw=file.read_bytes()
            assert len(raw)==row['bytes'] and sha256(raw).hexdigest()==row['source']
            assert len(re.findall(rb'^(prove|refute) ',raw,re.M))==row['flips']
            allrows[key]=row
    assert set(allrows)-{'Aggregate'}=={p.stem for p in (root/'native').glob('*.obl')}
    for k in (1,2,3):
        for prefix in ('','Min'):
            section=[r for a,r in allrows.items() if re.fullmatch(prefix+'[EU][1234]{'+str(k)+'}',a)]
            assert len({r['body'] for r in section})==1
        cost(allrows['MinE'+'123'[:k]],'delivered')
    for k in [2,3]:
        wires=[r for a,r in allrows.items() if re.fullmatch('Wire[EU][1234]{'+str(k)+'}',a)]
        assert len({r['body'] for r in wires})==1
        cost(wires[0],'delivered')
    assert {v['body'] for a,v in allrows.items() if a.startswith('Pad')}=={allrows['MinE12']['body']}
    assert len({allrows[key]['body'] for key in ['Go','Quiet','Reply','OtherFrame','Opposite','Refused','Far']})==1
    assert allrows['Halt']['body']==allrows['Stop']['cuts']['return'][2]==allrows['Go']['cuts']['return'][2]
    for cut in ['delivered','discharge']:cost(allrows['Go'],cut)
    print('Verified primary records',len(allrows),'audit bits',sum(x['fields'] for x in allrows.values()),'judgment flips',sum(x['flips'] for x in allrows.values()))
if __name__=='__main__':main()
