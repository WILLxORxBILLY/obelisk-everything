"""A paid first hit and directed tests, including aliases of already contacted leaves."""
from partition import *
def star(tag,n):
    p=previous['Word'](tag)
    assignments=list(partitions(n))
    rows=[];rest=[]
    for block in assignments:
        q=['p0']*(1+max(block))
        q[0]=p.turn('pivot',q[0])
        row=[]
        for j in block[1:]:
            row.append(f'compare({q[0]},{q[j]})')
            q[j]=p.turn(q[0],q[j])
        rows.append(row)
        for j in reversed(block[1:]):q[j]=p.turn(q[0],q[j])
        q[0]=p.turn('pivot',q[0])
        rest.extend(q[j] for j in block)
    p.read('rest',rest,'p0');p.read('second',rest,'p1')
    for i,col in enumerate(zip(*rows)):
        p.s.append(f'read h{i} = '+arr(col))
        if i==0:p.s+=['read d0 = h0']
        else:p.s+=[f'read d{i} = other(other(d{i-1},h{i}),change(d{i-1},h{i}))']
    p.s+=['read split = '+arr(int(max(q)>0) for q in assignments),'read idle = '+arr('compare(p0,p0)' for q in assignments),
          'prove covers(d4,split)','prove force(d4,0,split,0)','prove force(d4,1,split,1)',
          'refute covers(idle,split)','refute covers([h0,h1,h2,h3],split)','prove derive([h0,h1,h2,h3,h4],split)']
    v=p.run('Star'+tag)
    h=[v[f'h{j}'] for j in range(n-1)]
    assert list(zip(*h))==[tuple(int(i!=0) for i in q[1:]) for q in assignments]
    assert v['d4']==v['split'] and not any(v['rest']) and all(v['second'])
    plan=a.core(tag+'star',records=v['idle'],targets=v['split'],probes=h)
    assert 'collision' in plan['current']
    r=plan['repair']
    assert r['minimum']==n-1
    assert a.runprog(tag+'decode',r['decoder'],r['record_ids'])==v['split']
    print(tag,'partitions',len(rows),'root masks',len(set(zip(*h))),'minimum reads',r['minimum'],'back',len(rest))
if __name__=='__main__':
    for tag in 'EU':star(tag,6)
    a.save('evidence/star-core.json',a.corelog);a.save('evidence/star-native.json',a.native)
    print('Core',len(a.corelog),'programs',len(a.native),'mutants',sum(len(x['flips']) for x in a.native.values()))
