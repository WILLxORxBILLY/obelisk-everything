"""Native computation of a promised sign associator. No physical overlap detector."""
import hashlib
from itertools import product
import json, os, subprocess, tempfile
from pathlib import Path

def word(x,y,z):
    return 't%d%d%d'%(x,y,z)

def coeff(x,y):
    return 'a%d%d'%(x,y) if x and y else 'nilp'

def actual(x,y,z):
    def beta(a,b):
        return int(0<a<4 and 0<b<4 and a!=b)
    return beta(x,y)^beta(x^y,z)^beta(y,z)^beta(x,y^z)

def table(a):
    return '['+','.join(map(str,a))+']'

def trial(label,on):
    basis=list(product(range(1,8),repeat=2))
    names=['p','q']+[coeff(a,b) for a,b in basis]
    coded=[1,2]+[on*int(a<4 and b<4 and a!=b) for a,b in basis]
    matrix=[[int({u,v}=={1,2}) for u in coded] for v in coded]
    lines=['model Phase {',' port '+table(names),' compare = '+json.dumps(matrix),' }','nilp = other(p,p)']
    triples=list(product(range(8),repeat=3))
    small=[(x,y,z) for x,y,z in triples if 0 in (x,y,z) or len({x,y,z})<3 or x^y==z]
    for x,y,z in triples:
        a,b,c,d=coeff(x,y),coeff(x^y,z),coeff(y,z),coeff(x,y^z)
        lines.append(f'{word(x,y,z)} = other(other({a},{b}),other({c},{d}))')
    for stem,rows in [('planes',small),('whole',triples)]:
        lines.extend(['case '+stem+' = '+table(word(*u) for u in rows),
                      'read '+stem+'Values = compare(q,'+stem+')',
                      'read '+stem+'Zero = '+table([0]*len(rows))])
    lines.extend(['prove force(planesZero,0,planesValues,0)',
        ('refute' if on else 'prove')+' force(wholeZero,0,wholeValues,0)'])
    def src(body):
        return ('\n'.join(body)+'\n').encode()
    Path(label+'.obl').write_bytes(src(lines))
    with tempfile.TemporaryDirectory() as td:
        f=Path(td)/'Check.obl'
        for j in (-1,0,1):
            body=lines[:]
            if j>=0:
                body[j-2]=('refute ' if body[j-2].startswith('prove') else 'prove ')+body[j-2].split(' ',1)[1]
            f.write_bytes(src(body))
            p=subprocess.run([os.environ['B'],'run',str(f)],capture_output=True)
            assert p.returncode==(2 if j>=0 else 0),(p.stderr[:300],p.stdout[:300])
            obj=json.loads(p.stdout)['payload']
            assert obj['input']['source_sha256']==hashlib.sha256(src(body)).hexdigest()
            result=obj['result']
            assert [k['index'] for k in result['judgments'] if not k['satisfied']]==([] if j<0 else [j])
            claims=result['values']
            assert claims['planesValues']==[0]*len(small)
            assert claims['wholeValues']==[on*actual(*u) for u in triples]
    print(label,len(small),'local triples correct, all 512 checked,',
        sum(claims['wholeValues']),'global conflicts, two reversals.')

trial('Flat',0)
trial('Hidden',1)
