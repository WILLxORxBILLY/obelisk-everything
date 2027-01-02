from tools25 import *

def native_controls(data,u):
    axes,plans,orbit,rows,phase,hit=data
    a=model('E')
    names=[r['h'] for r in rows];G=[r['g'] for r in rows];Q=[r['q'] for r in rows]
    bit=[int(r['next'][0]>=0) for r in rows]
    cols=[[B(g,p) for g in G] for p in axes[:4]]
    number=list(range(len(rows)))
    n=len(rows)
    # Occurrence, deliberation and completion are different target functions.
    v=lang('Stopped','\n'.join(a+[
      'read now = [0,0,0]','read progress = [0,1,1]','read choseA = [0,1,0]',
      'read choseC = [0,0,1]','read next = [0,1,2]',
      'read single = [0,0]','read performed = [0,1]','read onlyE = [1,1]',
      'read admitted = [1,1]','read denial = [0,0]',
      'refute covers(now,progress)','refute covers(progress,next)',
      'refute derive([now],choseA)','refute perp([progress])','prove perp([choseA,choseC])',
      'prove force(now,0,progress,"free")','prove force(progress,1,choseA,"free")',
      'prove force(progress,1,choseC,"free")','prove force(single,0,onlyE,1)',
      'prove force(single,0,performed,"free")','prove force(single,1,performed,"infeasible")',
      'prove force(single,0,denial,0)','prove covers(performed,performed)']))
    gkey=[];qkey=[];answers=[]
    for row in rows:
        for i,t in enumerate(row['next']):
            gkey.append(row['g']*5+i);qkey.append(row['q']*5+i);answers.append(int(t>=0))
    bank=a+['read gkey = '+arr(gkey),'read qkey = '+arr(qkey),'read legal = '+arr(answers)]
    for name,keys in [('g',gkey),('q',qkey)]:
        bank.extend(f'{name}{v} = force({name}key,{v},legal)' for v in sorted(set(keys)))
    v=lang('JointForce','\n'.join(bank+['refute covers(gkey,legal)','prove covers(qkey,legal)','prove force(qkey,9999,legal,"infeasible")']))
    for name,keys in [('g',gkey),('q',qkey)]:
        z=Counter()
        for k in sorted(set(keys)):
            flags={b for x,b in zip(keys,answers) if x==k};res=v[name+str(k)]
            assert (len(flags)==2)==(res['status']=='free')
            for b in flags:
                i=next(j for j,(x,y) in enumerate(zip(keys,answers)) if x==k and y==b)
                if len(flags)==1:assert res['least_witness']==i and res['value']==b
                else:assert res['least_true' if b else 'least_false']==i
            z[res['status']+str(res.get('value',''))]+=1
        print('Joint permission fibres',name,dict(sorted(z.items())))
    save('evidence/force.json',v)
    v=lang('Blind','\n'.join(a+[
       'read bare = '+arr(G),'read wantA = '+arr(bit),'read prefixCode = '+arr(number),
       'read future = '+arr(Q),'read permitted = '+arr(u),'read exchange = '+arr(phase),
       'read key = '+arr([l*2+p for l,p in zip(u,phase)]),
       'read withRank = '+arr([r['g']*64+r['c'] for r in rows]),
       'twins = perp('+arr(arr(c) for c in cols)+')',
       'refute covers(bare,wantA)','refute derive('+arr(arr(c) for c in cols)+',wantA)',
       'refute covers(permitted,future)','prove covers(key,future)','prove covers(future,key)',
       'refute covers(future,prefixCode)','prove covers(withRank,prefixCode)','prove force(bare,128,wantA,"free")']))
    twins=[[i,j] for i,j in combinations(number,2) if G[i]==G[j]]
    assert twins==v['twins']
    blind=[(i,j) for i,j in twins if bit[i]!=bit[j]]
    print('Grade twins',len(twins),'A conflicts',len(blind),'first',blind[0])
    # User-declared legal relation cannot be supplied as a raw transition literal.
    lang('RejectRaw','\n'.join(a+['case panel = [p0,p1]','read view = compare(p0,panel)',
       'invalid = compile(panel,view,[[1,0]])','prove covers(view,view)']),'transform')
    lang('RejectIDs','\n'.join(a+['case wrong = [0,1]','prove covers([0,0],[0,0])']),'active Obelisk')
    # Genuine E is a state change. A grade-only totalization would reuse its old menu.
    i=names.index('ABCD');j=names.index('ABCDE')
    assert rows[i]['next'][4]==j and rows[j]['next'][4]<0
    assert G[i]==G[j] and Q[i]!=Q[j]
    lang('Stationary','\n'.join(a+[
      f'ball = {expr("E",G[i])}',f'actor = {expr("E",axes[4])}',
      'after = turn(actor,ball)','read old = '+arr([G[i],G[j]]),
      'read eligibility = [1,0]','read successor = '+arr([Q[i],Q[j]]),
      'refute covers(old,eligibility)','prove covers(successor,eligibility)',
      'refute derive([[0,0]],eligibility)','prove force(eligibility,1,eligibility,1)',
      'prove covers([0,0],[0,compare([actor],[ball])])',
      'prove covers([0,0],[0,compare([after],[ball])])']))
    # Witness that factoring through a common prefix alone discards compositional information.
    left='A'
    w,y=next((w,z) for w,z in combinations(abc,2) if w not in names and z not in names and left+w in names and left+z in names and rows[names.index(left+w)]['q']!=rows[names.index(left+z)]['q'])
    t=next(a for a in sorted({s[:k] for s in [h[2:] for h in names] for k in range(len(s)+1)},key=lambda x:(len(x),x)) if (left+w+a in names)!=(left+y+a in names))
    print('Root-denied fragments',w,y,'separated by',left,'_',t)
    lang('LeftSplit','\n'.join(a+['read alone = [0,0]','read symbol = [0,1]',
      'read shifted = '+arr(int(left+c+t in names) for c in [w,y]),'refute covers(alone,shifted)',
      'prove derive([symbol],shifted)','prove force(alone,0,shifted,"free")']))

    return {k:v['value'] for k,v in json.loads((out/'evidence/force.json').read_text()).items() if k.startswith('q') and k[1:].isdigit()}

def late():
    # Before diagnosis on a full late channel, after every other ordinary commit.
    # Compare actual signed banks, not just their grade vectors.
    groups=defaultdict(dict)
    bycase={}
    for line in (out/'evidence/tableFree.jsonl').read_text().splitlines():
        (layout,mask,t,w,h),(p,rho,tau,bank,f,rv,returned)=json.loads(line)
        u=mask>>7
        for j in range(len(h)+1):
            live=[v[:] for v in bank]
            if j:live[7]=f[j-1][8:10]
            code=f[j-1][10] if j else 0
            if j==len(h):
                live[7][1]^=t;live[9][1]^=w
                code|=u<<6
            key=(layout,tuple(map(tuple,live)))
            demand=h[:j],u
            assert groups[key].setdefault(demand,code)==code
            assert bycase.setdefault((layout,demand),code)==code
    assert all(len(set(v.values()))==len(v) for v in groups.values())
    results=[]
    for tag in 'EU':
        g=max((k for k in groups if k[0]==tag),key=lambda k:len(groups[k]))
        rows=sorted(groups[g].items());n=len(rows)
        print('One signed bank',tag,'proper',sum(len(h)<9 for (h,u),code in rows),'all demands',n)
        results.append([g,rows])
    save('evidence/joint.json',results)
    assert results[0][1]==results[1][1]
    cols=list(map(list,zip(*(bits(c,7) for d,c in rows))))
    item=core('jointCollision',records=[0]*n,targets=list(range(n)),probes=cols)
    rep=item['repair']
    assert rep['minimum']==(n-1).bit_length() and rep['optimal_count']==1
    assert runprog('jointDecoder',rep['decoder'],rep['record_ids'])==list(range(n))
    lang('JointPrice','\n'.join(model('E')+['read bits'+str(i)+' = '+arr(row) for i,row in enumerate(cols)]+[
      'read same = '+arr([0]*n),'read demands = '+arr(range(n)),'read repaired = '+arr(c for d,c in rows),
      'refute covers(same,demands)','prove covers(repaired,demands)','prove perp('+arr('bits'+str(j) for j in range(7))+')']+
      ['refute perp('+arr('bits'+str(j) for j in range(7) if j!=i)+')' for i in range(7)]))

