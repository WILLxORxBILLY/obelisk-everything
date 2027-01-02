"""Typed adaptations for specific archival requests. Use only the pinned input objects."""
from pathlib import Path
import json, re, subprocess as sp, tempfile
from intake import git
from banks import BIN,WORK
from compat import lower
from replay import require

def categorical(oid,s):
    # An injective binary code preserves equality of records and covers.
    fields={}
    values={}
    converted=[]
    for line in s.splitlines():
        m=re.match(r'^read (\w+) = (\[[\d ,]+\])',line)
        if m and max(v:=json.loads(m[2]))>1:
            key=m[1]
            values[key]=v
            fields[key]=[f'{key}b{i}' for i in range(max(v).bit_length())]
            for i,n in enumerate(fields[key]):
                converted.append(f'read {n} = '+str([(x>>i)&1 for x in v]))
        elif line.startswith(('prove ','refute ')):
            if 'force(' in line:
                if oid=='cf02e4a1e' and 'means3,' in line:
                    line=line.replace('means3, 48','is48, 1')
                if oid=='9ebb6cb4b' and ', cls,' in line:
                    line=line.replace(', cls, 2',', is2, 1').replace(', cls, "free"',', is2, "free"')
                if oid=='a4e60f7c4' and ' lit,' in line:
                    line=line.replace(', lit, 0',', is0, 1').replace(', lit, "free"',', is0, "free"')
            for key,bits in fields.items():
                xs=','.join(bits)
                line=line.replace('('+key+',','(['+xs+'],').replace(', '+key+')',', ['+xs+'])')
                line=re.sub(r'\b'+key+r'\b',xs,line)
            converted.append(line)
        else:
            converted.append(line)
    key,num={'9ebb6cb4b':('cls',2),'a4e60f7c4':('lit',0),'cf02e4a1e':('means3',48)}[oid]
    insert=next(i for i,x in enumerate(converted) if x.startswith(('prove ','refute ')))
    converted.insert(insert,f'read is{num} = '+str([int(x==num) for x in values[key]]))
    # For cls and lit the freely varying Boolean image implies a freely
    # varying original target. Both the forced and free cases are tested.
    return '\n'.join(converted)+'\n'

def adapt(oid,s):
    if oid in ('cf02e4a1e','9ebb6cb4b','a4e60f7c4'):
        return [categorical(oid,s)]
    if oid in ('7f65e8721','db68fcb58'):
        return ['\n'.join(map(lower,part.splitlines()))+'\n' for part in re.split('(?m)(?=^model )',s)[1:]]
    for key,name in [('d401b66b9','cancel'),('ab9a54f09','witness'),('f24f1e4a7','keep')]:
        if key==oid:
            s=re.sub(r'\b'+name+r'\b','archived_'+name,s)
    if oid=='92bd8c2ef':
        for j in range(8):
            name='e'+str(j)
            vector=','.join(str(int(i==j)) for i in range(8))
            term=name+' = ['+vector+']'
            require(term in s,name)
            s=s.replace(term,name)
    if oid=='06529c7f2':
        s='\n'.join(re.sub(r'\bt\d+_[ef]\d_\d+',lambda m:'probe_'+m[0],line)
                if line.startswith(('read ','prove ','refute ')) else line for line in s.splitlines())
    if oid in ('60bedd553','f102d8c9e'):
        s=re.sub(r'(?m)^read (\w+) = compare\((\w+),(\[.*?\])\)$',
            r'case group_\1 = \3\nread \1 = compare(\2,group_\1)',s)
    if oid in ('c48856a91','da47be344'):
        n=len(json.loads(re.search(r'read r0 = (\[.*\])',s)[1]))
        s='model Center { case '+str(n)+' }\n'+s
    return [s]

def test(path,s):
    both=[]
    for flip in (False,True):
        flipped,n=re.subn(r'(?m)^(prove|refute) ',lambda m:'prove ' if m[1]=='refute' else 'refute ',s)
        path.write_text(flipped if flip else s)
        p=sp.run(['prlimit','--as=1610612736','--cpu=35','--core=0','--',BIN,'run',path],
                 capture_output=True,timeout=120)
        require(p.returncode==(2 if flip else 0) and p.stdout,p.stderr[:110])
        rows=json.loads(p.stdout)['payload']['result']['judgments']
        require(len(rows)==n>0 and all(j['satisfied']!=flip for j in rows),'verdict')
        both.append([(j['verdict'],j['evidence']) for j in rows])
    require(both[0]==both[1],'evidence')
    return n

if __name__=='__main__':
    expected={'7f65e8721':2353,'db68fcb58':73,'d401b66b9':14,'ab9a54f09':3,
              'f24f1e4a7':15,'92bd8c2ef':12,'06529c7f2':149,'60bedd553':14,
              'f102d8c9e':15,'9ebb6cb4b':14,'a4e60f7c4':10,'cf02e4a1e':9}
    with tempfile.TemporaryDirectory(dir=WORK) as folder:
        path=Path(folder)/'model.obl'
        for key,count in expected.items():
            data=git('cat-file','blob',key).decode()
            require(sum(test(path,src) for src in adapt(key,data))==count,key)
            print(key,count,flush=True)
    print('PASS',sum(expected.values()),'adapted requests with joint controls')
