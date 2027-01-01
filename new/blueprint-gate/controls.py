"""Run concrete boundary controls through the original native interpreter."""
import sys,tempfile,subprocess as sp,json
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from gate import *
from verify import trial,rank,record,dump
def faults(exe,write):
    p=next(p for p in plans() if p['label']=='tenE096ABC')
    base=Gate(p).run()
    assert base==(BASE/'native/tenE096ABC.obl').read_bytes()
    def edit(*edits):
        v=base.decode()
        for a,b in edits:
            assert v.count(a)==1,(a,v.count(a))
            v=v.replace(a,b)
        return v.encode()
    g='G10 = turn(p2,p7,G9)'
    d='w7v12 = enact(w7v11,read([unit,w6v5],h12))'
    ed=(d,d.replace('unit,w6v5','unit,enact(w6v5,minus)'))
    d1='w7v6 = enact(w7,read([unit,w6v5],h6))'
    cases=[
        ('Original',base,()),
        ('Omit',edit((g,'G10 = G9')),()),
        ('Duplicate',edit((g,'G10 = turn(p2,p7,turn(p2,p7,G9))')),()),
        ('WrongActor',edit((g,'G10 = turn(p3,p7,G9)')),()),
        ('BrokenGraph',edit(('G11 = turn(p0,p7,G10)','G11 = G10')),()),
        ('RenewA',edit(ed),(4,5,6)),
        ('BothA',edit(ed,(d1,d1.replace('unit,w6v5','unit,enact(w6v5,minus)'))),()),
        ('MissingRepair',edit(('corrected = enact(w7v14,read([unit,minus],observed))','corrected = w7v14')),(6,)),
        ('StaleB',edit(('h7 = compare([p8],[p7v6])','h7 = compare([p8],[p7])')),(3,4,5,6)),
        ('WrongChart',edit(('compare = '+arr(rows(p['initial'])),'compare = '+arr(rows(initial('E',67))))),(0,1,3,4,6))]
    rec=[]
    for label,raw,denied in cases:
        result,job=trial(exe,raw,label,denied)
        v=result['values']
        if label=='Original':truth=v
        else:record('native/'+label+'.obl',raw,write)
        gs=all(v[f'G{i}']==truth[f'G{i}'] for i in range(1,20))
        if label in ['Omit','Duplicate','WrongActor']:assert truth==v
        if label=='BrokenGraph':assert v['G19']!=truth['G19'] and v['packet']==truth['packet']
        if label=='RenewA':assert gs and v['observed']==0 and v['predicted']==1 and v['sections']==1
        if label=='BothA':assert gs and v['packet']==truth['packet'] and v['w7v6']!=truth['w7v6']
        if label=='StaleB':assert gs and v['h7']==0 and not v['countsOK']
        if label=='WrongChart':assert not v['gram']
        if label=='MissingRepair':assert gs and not v['clean'] and not v['sections']
        assert v['accepted']==int(not denied)
        print(label,'same Graph path',int(gs),'same declared values',int(v==truth),'packet',''.join(map(str,v['packet'])),'failed',list(denied))
        job.update(packet=v['packet'],sameGraphs=gs,sameValues=v==truth)
        rec.append(job)
    return rec
def refusals(exe,write):
    pre='model Guard { port [a,b,c] compare = [6,1,1] }\ng = turn(a,b,compare)\nx = turn(a,b)\n'
    for name,line,part in [('GraphRead','h = compare(g,a)','expects Port/Profile'),('Recast','y = turn(x,b,g)','cannot implicitly cast Profile'),('ProfileWord','s = word(x)','expects string or Word')]:
        src=(pre+line+'\nprove covers([0,0],[0,0])\n').encode()
        record('native/'+name+'.obl',src,write)
        with tempfile.TemporaryDirectory() as w:
            path=Path(w)/(name+'.obl');path.write_bytes(src)
            p=sp.run([exe,'run',path],capture_output=True)
            assert p.returncode and part.encode() in p.stderr+p.stdout,(name,p.stdout,p.stderr)
            print(name,'denied',p.returncode,part)
def shifted(exe,p,r,write):
    label=p['label'][:-3]+f"z{r['z']:03d}"
    v=[a^(r['z'] if a in H else 0) for a in p['opened']]
    assert rank(v)==8
    a,b,c,d,e=p['slots']
    panel=[(a,1),(a,4),(a,7),(b,3),(d,2)]
    lines=['model Shift { port '+arr(f'p{i}' for i in range(9))+' compare = '+arr(rows(v))+' }']
    lines.extend(f'u{k} = compare(p{i},p{j})' for k,(i,j) in enumerate(panel))
    lines+=['last = branch(u0,u3,u4)','member = covers([0,0,0,0],[1,u1,u2,other(1,last)])']
    x='p7';g='compare'
    # Full closed program: attempt the whole prefix even after an earlier miss,
    # recording the first rejection separately. Then replay all attempts backwards.
    for k,i in enumerate(p['slots']+p['slots'][::-1],1):
        lines+=[f'h{k} = compare([p{i}],[{x}])',f'G{k} = turn(p{i},p7,{g})',f'x{k} = turn(p{i},{x})']
        g=f'G{k}';x=f'x{k}'
    lines+=['prefix = '+match(['h1','h2','h3','h4','h5'],[1,1,1,1,0]),
            'returned = '+match([cmp('x10',f'p{j}') for j in range(9)],[B(v[7],y) for y in v]),
            ('prove' if not r['z'] else 'refute')+' covers([0,0],[1,member])',
            ('prove' if not r['read'] else 'refute')+' covers([0,0],[1,prefix])',
            'prove covers([0,0],[1,returned])']
    raw=('\n'.join(lines)+'\n').encode()
    if p['tag']=='E' and p['seed']==96:record('native/'+label+'.obl',raw,write)
    res,job=trial(exe,raw,label)
    w=res['values']
    assert res['space']['rank']==8 and w['G10']['adjacency']==rows(v)
    x=v[:]
    for n,i in enumerate(p['slots']+p['slots'][::-1],1):
        h=w[f'h{n}']
        assert h==B(x[i],x[7])
        if h:x[7]^=x[i]
        assert w[f'G{n}']['adjacency']==rows(x) and rank(rows(x))==8
    assert [w[f'h{k+1}'] for k in range(len(r['detect']))]==r['detect']
    assert w['member']==(r['z']==0) and w['prefix']==1-r['read']
    job.update(member=w['member'],prefix=w['prefix'],panel=[w[f'u{i}'] for i in range(5)])
    return job

if __name__=='__main__':
    write='--write' in sys.argv
    rec=faults(sys.argv[1],write)
    refusals(sys.argv[1],write)
    cases=json.loads((PINS/'nine-role-gate-results-20270101.json').read_bytes())['ten']['shifts']
    with ThreadPoolExecutor(3) as pool:
        a=list(pool.map(lambda pr:shifted(sys.argv[1],*pr,write),((p,r) for p in plans() if p['kind']=='ten' and not p['mode'] for r in cases)))
    assert len(a)==160 and sum(j['member'] for j in a)==10 and sum(j['prefix'] for j in a)==80
    print('160 post-install shift controls. 80 pass prefix. 10 pass fixed five-read panel. 160 restored.')
    print('Fault and shift flips',sum(len(x['flips']) for x in rec+a))
    record('evidence/controls.jsonl',b''.join(dump(j)+b'\n' for j in rec+a),write)
