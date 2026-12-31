"""Index the particular closed SSA words for a separate in-browser numerical check."""
from hashlib import sha256
from pathlib import Path
import re,json
root=Path(__file__).resolve().parent.parent

def encode(lines,names):
    # Simulate only the used head of each braid. Validate every read before projection.
    t={n:i for i,n in enumerate(names)}
    t['0']=len(names)
    cmds=[]
    for line in lines:
        target,z=line.split(' = ')
        field=target.split()[-1]
        assert field not in t
        if z=='[line(a0,a1),line(a0,a2),line(a2,a3),line(p0,p1)]':
            cmd=['lanes']
        elif z.startswith('['):
            cmd=['list',field,*[t[y] for y in z[1:-1].split(',')]]
        elif z in t:cmd=['copy',t[z]]
        elif z.startswith('read(['):
            a,b,c=re.fullmatch(r'read\(\[(\w+),(\w+)\],(\w+)\)',z).groups()
            cmd=['mux',t[a],t[b],t[c]]
        elif z.startswith('covers('):
            a=re.fullmatch(r'covers\(\[0,0,0,0\],(\w+)\)',z)[1]
            cmd=['constant',t[a]]
        else:
            op,args=z[:-1].split('(')
            assert op in ('branch','compare','read','braid','other','change')
            if op=='read':assert args.endswith(',0')
            cmd=[op,*[t[n.strip('[]')] for n in args.split(',')]]
        t[field]=len(t)
        cmds.append(cmd)
    return cmds,t.get('accepted'),t.get('advance')

def replay():
    rows=[json.loads(line) for line in (root/'evidence/feedback.jsonl').read_text().splitlines()]
    rows+=[json.loads(line) for line in (root/'evidence/minimal.jsonl').read_text().splitlines()]
    common={};fixtures={};words={}
    for row in rows:
        name=row['name']
        b=(root/'native'/(name+'.obl')).read_bytes()
        assert sha256(b).hexdigest()==row['source']
        ls=b.decode().splitlines()
        names=ls[1].split('[')[1][:-1].split(',')
        mini=name.startswith('Min')
        assert len(names)==(9 if mini else 35)
        body=ls[4:-1]
        assert sha256('\n'.join(body[:-1]).encode()).hexdigest()==row['body']
        key='min'+str(len(name)-4) if mini else 'short' if name=='Stop' else 'long'
        if key not in words:
            commands,ok,go=encode(body,names)
            words[key]={'cmd':commands,'ok':ok,'go':go,'steps':row['steps']}
            common[key]=body
        assert common[key]==body
        expected=json.loads(re.search(r'other\(observed,(\[[0-9,]+\])\)',ls[-1])[1])
        # Cube geometry. Obtain all profiles by solving against the eight anchors.
        G=json.loads(ls[2].split(' = ')[1]);A=G[:8]
        true=lambda i,j: (i^j) in (1,2,4)
        C=[sum(1<<j for j in range(8) if true(i,j)) for i in range(8)]
        def gram(x,y):return sum((C[i]&y).bit_count() for i in range(8) if x>>i&1)%2
        base=([1,2,4,8] if A[0][4] else [14,13,11,7])+[16,32,64,128]
        lut={tuple(gram(x,y) for x in base):y for y in range(256)}
        assert len(lut)==256
        inp=[lut[tuple(v[:8])] for v in G]
        assert [[gram(x,y) for y in inp] for x in inp]==G
        fixtures[name]={'kind':key,'inp':inp,'expected':expected,'hits':row.get('hits'),'go':row.get('go'),'packet':row.get('packet')}
    assert len(fixtures)==36
    assert common['short'][:1758]==common['long'][:1758]
    return json.dumps((words,fixtures),separators=(',',':'))
