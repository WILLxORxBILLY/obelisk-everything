"""Explicit translations for nine pinned Core Concordance files. Never edit the originals."""
from pathlib import Path
import json, re, sys, tempfile
sys.path.insert(0,str(Path(__file__).resolve().parent))
from replay import WORK, CORE, require, run, result

def controlled(path):
    base=result(path)['judgments']
    changed,n=re.subn(r'(?m)^(prove|refute) ',lambda m:'prove ' if m[1]=='refute' else 'refute ',path.read_text())
    path.write_text(changed)
    test=run(path)
    require(test.returncode==2 and 'did not match computed verdict' in test.stderr,'negative control')
    rows=json.loads(test.stdout)['payload']['result']['judgments']
    require(len(rows)==n==len(base) and all(a['verdict']==b['verdict'] and
        a['evidence']==b['evidence'] and not b['satisfied'] for a,b in zip(base,rows)),path)
    return n

def lower(line):
    # These fixtures have simple name or unary inverse arguments.
    if line.startswith('word ') and ' = enact(' in line:
        left,expr=line.split(' = enact(')
        args=re.split(r',(?=(?:[^()]*\([^()]*\))*[^()]*$)',expr[:-1])
        if len(args)>3:
            require(all(re.fullmatch(r'\w+|enact\(\w+,"inv"\)',x) for x in args),line)
            value=args[0]
            for arg in args[1:]:
                value=f'enact({value},{arg})'
            return left+' = '+value
    return line.replace('perp(lp)','perp([lp])').replace('derive(lp,lq)','derive([lp],lq)')

def split_parity(src,path):
    n=int(re.search(r'case (\d+)',src)[1])
    require(n in (70,120,136,256),n)
    lines=src.splitlines()
    questions=[]
    remaining=[]
    for line in lines:
        m=re.fullmatch(r'(prove|refute) cancel\(\[([\w,]+)\],all_?indices\)',line)
        if m:
            questions.append((m[1],m[2].split(',')))
        elif line.startswith(('prove ','refute ')):
            remaining.append(line)
    names=sorted(set(name for _,xs in questions for name in xs))
    parity=dict.fromkeys(names,0)
    def restrict(indices):
        out=[]
        for line in lines:
            if line.startswith(('prove ','refute ')):
                continue
            if line.startswith('model '):
                out.append(line.replace('case '+str(n),'case '+str(len(indices))))
                continue
            m=re.fullmatch(r'read (\w+) = (\[.*\])',line)
            if m:
                v=json.loads(m[2])
                require(len(v)==n,line[:30])
                if m[1] in ('all_indices','allindices'):
                    require(v==list(range(n)),'unsupported subset')
                    continue
                line='read '+m[1]+' = '+str([v[i] for i in indices])
            out.append(line)
        return '\n'.join(out)+'\n'
    for start in range(0,n,64):
        indices=list(range(start,min(n,start+64)))
        require(len(indices)%2==0,'even blocks only')
        path.write_text(restrict(indices)+'read local = '+str(list(range(len(indices))))+'\n'+
                        ''.join(f'prove cancel([{x}],local)\n' for x in names))
        r=run(path)
        require(r.returncode==0 or 'did not match computed verdict' in r.stderr,r.stderr)
        data=json.loads(r.stdout)['payload']['result']
        require(len(data['judgments'])==len(names),'count')
        for x,j in zip(names,data['judgments']):
            require(j['head']=='cancel' and j['mode']=='prove','unexpected judgment')
            parity[x]^=int(not j['satisfied'])
    # Each two-row column has exactly the parity of its original column.
    path.write_text('model Parity { case 2 }\nread idx = [0,1]\n'+
        ''.join(f'read {x} = [0,{v}]\n' for x,v in parity.items())+
        ''.join(f'{mode} cancel([{",".join(xs)}],idx)\n' for mode,xs in questions))
    checks=controlled(path)
    if remaining:
        # Evaluate every non-cancel question on all original 70 rows.
        path.write_text(restrict(list(range(n)))+'\n'.join(remaining)+'\n')
        checks+=controlled(path)
    return checks

def main():
    total=0
    with tempfile.TemporaryDirectory(dir=WORK) as tmp:
        path=Path(tmp)/'Lowered.obl'
        for name in ['SplitBridge','SimultaneousControl','MatchingContinuum','PhaseControl',
                     'Concordance','ConeCorrespondence','StaticCharged','StaticEntire','StaticSingular']:
            src=(CORE/(name+'.obl')).read_text()
            count=0
            for model in re.split('(?m)(?=^model )',src)[1:]:
                model='\n'.join(map(lower,model.splitlines()))+'\n'
                if name.startswith('Static') or model.startswith('model Weighted '):
                    count+=split_parity(model,path)
                else:
                    path.write_text(model)
                    count+=controlled(path)
            require(count==len(re.findall('(?m)^(prove|refute) ',src)),name)
            total+=count
            print(name,count)
        print('Translated or isolated judgments',total)
if __name__=='__main__':
    main()
