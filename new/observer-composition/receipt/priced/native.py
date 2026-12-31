"""Generate named specimens and replay physically addressed branch traces."""
from prices import *
import os,subprocess,hashlib

def model(actors,start,words,fixed,omit):
    # q=1, a=2. Include two additional diagnostic axes. These are for external inspection.
    names={'q':1,'a':2,'b':actors[1],'c':actors[2],'p':4,'r':8}
    names.update({f'x{x}':x for x in start})
    g=[[hit(x,y) for y in names.values()] for x in names.values()]
    code=['model Charged {',' port ['+','.join(names)+']',' compare = '+str(g),'}']
    def run(typ,W):
        states=[f'x{x}' for x in start]
        for i in range(max(len(w) for w in W)):
            for j,w in enumerate(W):
                if i<len(w):
                    dest=f'z{typ}i{i}j{j}'
                    code.append(f'{dest} = turn({w[i]},{states[j]})')
                    states[j]=dest
            code.append('case '+typ+str(i+1)+' = ['+','.join(states)+']')
            code.append('read t'+typ+str(i+1)+' = compare(q,'+typ+str(i+1)+')')
        return typ+str(max(len(w) for w in W))
    code+=['case initial = ['+','.join('x'+str(x) for x in start)+']',
           'read t0 = compare(q,initial)','read z = other(t0,t0)']
    fw=run('F',[fixed]*len(start));live=run('A',words)
    for post in (fw,live):
        for axis in 'qapr':
            code.append(f'prove force(z,0,other(compare({axis},{post}),compare({axis},initial)),0)')
    read='[t0,'+','.join('tF'+str(i) for i in omit)+']'
    short='[t0,'+','.join('tF'+str(i) for i in omit[:-1])+']'
    dest='['+','.join('compare('+i+',initial)' for i in 'qapr')+']'
    code+=['prove covers('+read+','+dest+')','refute covers('+short+','+dest+')',
           'refute force(z,0,other(compare(q,F1),t0),0)']
    return '\n'.join(code)+'\n'
def run(path):
    data=json.loads(subprocess.check_output([os.environ['B'],'run',str(path)]))['payload']
    assert data['input']['source_sha256']==hashlib.sha256(path.read_bytes()).hexdigest()
    return data['result']['values']
def choose(kind,get):
    if kind=='path':
        p=get('')
        u=get('a')^p
        v=get('aba')^p
        z=['abacba','abaabcba','abacba','ababcba'][2*u+v]
        t=get(z)^p
        return z+[['','abc'],['c','ab'],['b','ac'],['c','ba']][2*u+v][t]
    if get('b'):return 'bbc'+('c' if get('bbc') else '')
    return 'ba'+('a' if get('ba') else '')
def main():
    d=json.loads(Path('results.json').read_text())
    for kind,name in [('path','PathReturn.obl'),('sparse','SparseReturn.obl')]:
        a=d[kind]
        rows=a['rows']
        src=model(a['actors'],[r['x'] for r in rows],[r['word'] for r in rows],a['fixedWord'],[1,3,6] if kind=='path' else [1,2,3])
        write(name,src)
        vals=run(Path(name))
        for k in ('A','F'):
            ws=rows if k=='A' else a['fixedRows']
            for j in range(max(len(t['word']) for t in ws)):
                assert vals[f't{k}{j+1}']==[u['readings'][min(j+1,len(u['word']))] for u in ws]
        # The CLI has no branch primitive. This additionally verifies external choices from
        # the observed bits in the previous native single-run trace, without access to masks.
        for j,r in enumerate(rows):
            steps=[]
            def get(w):
                assert r['word'].startswith(w)
                steps.append(len(w))
                return vals['tA'+str(len(w)) if w else 't0'][j]
            assert choose(kind,get)==r['word'] and steps==r['samples']
        print(name,len(rows),'actual specimen lanes, every native display, external issue choices and restoration checked.')
if __name__=='__main__':main()

def six():
    from pathn import hit as compare
    d=json.loads(Path('six.json').read_text())[-1]
    rows=d['rows']
    names=dict(zip('qabcde',[1]+d['actors']))
    names.update({f'x{i}':i for i in range(64) if i not in names.values()})
    name={x:k for k,x in names.items()}
    matrix=[[compare(x,y,6) for x in names.values()] for y in names.values()]
    code=['model Six {',' port ['+','.join(names)+']',' compare = '+str(matrix),'}']
    results=[];bits=[[] for _ in range(6)]
    for r in rows:
        i=r['x'];t=name[i];seq=[t]
        for k,a in enumerate(r['word']):
            u=f'v{i}s{k}'
            code.append(f'{u} = turn({a},{t})')
            t=u;seq.append(t)
        for k,h in enumerate(r['samples']):bits[k].append(seq[h])
        results.append(t)
    for k,states in enumerate(bits):
        code+=['case rows'+str(k)+' = ['+','.join(states)+']',f'read bit{k} = compare(q,rows{k})']
    code+=['case finish = ['+','.join(results)+']','read z = other(bit0,bit0)']
    for j in 'qabcde':
        code.append(f'prove force(z,0,other(compare({j},finish),compare({j},rows0)),0)')
    wanted='['+','.join('compare('+j+',rows0)' for j in 'qabcde')+']'
    code+=['prove covers([bit0,bit1,bit2,bit3,bit4,bit5],'+wanted+')',
           'refute covers([bit0,bit1,bit2,bit3,bit4],'+wanted+')']
    path='SixReturn.obl'
    write(path,'\n'.join(code)+'\n')
    vals=run(Path(path))
    for r in rows:
        assert ''.join(str(vals['bit'+str(k)][r['x']]) for k in range(6))==r['receipt']
    print('Six-site path, 64 actual trajectories. Restoration and all sampled outputs agree.')
if __name__=='__main__':six()
