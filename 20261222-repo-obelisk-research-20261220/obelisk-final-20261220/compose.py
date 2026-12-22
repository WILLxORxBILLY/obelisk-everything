from pathlib import Path as P
import csv,re,collections,json,html
S=P('../frontier-second-pass-20261220')
def read(n,b=S): return list(csv.DictReader((b/(n+'.csv')).open(encoding='utf-8-sig')))
def write(n,x):
 with open(n+'.csv','w',encoding='utf-8-sig') as f:
    w=csv.DictWriter(f,list(x[0]));w.writeheader();w.writerows(x)
m={x['code']:x for x in read('Matrix')}
keys='Novelty Hardness Domain Obelisk Scoop Supersession Wait'.split()
def update(k,action=None,**kwargs):
 if action:m[k]['action']=action
 m[k].update(kwargs)
def scores(k,v,s):
 assert len(s.split('~'))==7
 for name,num,reason in zip(keys,v,s.split('~')):
    m[k][name]=str(num);m[k][name+' reason']=reason
update('B03a','Publish the separation with the two hypotheses disclosed · Quantum / IEEE TIT',title='Permutation CNOTs with near-linear distance and a sharp ordinary HGP frontier',readiness='Ready')
scores('B03a',[9,9,9,7,9,4,-5],"Answers attainability in Problem 6.2 and separates ordinary products at matched weight. The bare exponent already existed internally~The sparse fixing, phase-free logical lift, and reconstruction from intrinsic checks require separate nontrivial arguments~The logical gate set is universal for binary linear transformations with no in-block entangling gates~Validates sparse operator transport while leaving Obelisk selection and semantics private~Koh, He and Mao–Sun–Zhang make the target explicit in 2026. Recent weight reduction shortens the route~A better inner code can remove logarithms. The ordinary-product converse is robust to this~The unrestricted converse is independent of the complete attainability result. Holding both for it is expensive")
update('B03b','Publish with the per-k arithmetic condition · Quantum / IEEE TIT',readiness='Ready')
m['B03b']['Wait reason']='The mixed-Pauli reduction has now had a separate read. Removing the prime test is a distinct upgrade'
m['B03b']['Supersession reason']='Removing the nonmonotone arithmetic test could extend the regime while preserving both eventual costs'
update('B03c','Publish the orbit certificate with B03b · Quantum')
update('S10','Submit the covariance remainder and orbit classification · Quantum / JMP',readiness='Ready')
m['S10']['Novelty reason']='The normal form overlaps Gigena et al. The global lower bound, remainder and orbit conclusion remain distinct'
m['S10']['Wait reason']='The 78-term identity is available, and delaying for another mode hands others a direct finite target'
update('11','Lead the foundational paper with the dynamic memory law · Quantum / IEEE TIT, ITCS stretch',title='Exact reversible memory for sharp quantum tests and constrained releases',verdict='HIGH-VALUE JOIN')
scores('11',[8,7,8,10,5,4,2],"The sharp-future multiplicities and the deletion-number formula join known static compression with finite reversible growth. Priority needs a dedicated check~The hard points are overlapping Kraus ranges and extending one stationary intertwiner. The graph proof is shorter~Exact simulator dimension, zero-error coding and reversible automata have compatible testable benchmarks here~This measures the physical cost of an authorized observable under reusable commands and exposes the core interface~Static compression and automata are established. The constrained release objective had less direct overlap in the targeted search~A general dilation theorem could subsume the recurrence. The finite sharp example and palette optimum give independent tests~Take one short external proof and priority review and unify the results before exposing the central mechanism")
update('D10','Fold into 11 as the commuting proof · same submission',readiness='Ready')
m['D10']['Supersession reason']='The all-total-command argument and a sharp quantum extension already subsume a finite reset-only presentation'
m['D10']['Supersession']='10';m['D10']['Wait']='3';m['D10']['Wait reason']='A separate finite paper would duplicate the general statement in 11'
update('04','Release dimension-free transition, attach audited finite appendix · SIMAX')
m['04']['Wait reason']='The full 59-member archive was recovered. Its finite claim need not delay the uniform result'
m['16']['Wait reason']='The independent endpoints survive. Exclude the nine-mode entropy certificate with 240 failed lists'
update('03','Use inside sensing unless constrained optimality is proved · appendix',wave='A')
update('S14','Archive existence. Reopen only at improved matched distance and length · coding theory',wave='A')
update('16t','Keep only the verified finite example · appendix',wave='A')
update('16c','Hold the upper bound for a matching obstruction or uniform family · Boolean complexity',readiness='Upper/Lower Gap')
order='B03a S1 01 S10 B03b S2 B03c 11 16 04'.split()
order += [k for k in m if k not in order]
extra={r[0]:r[1:] for r in (x.split('|') for x in P('abstracts.txt').read_text().splitlines())}
old=(S/'Audit.md').read_text()
from refs import reference_sets
comparisons=reference_sets()
entries=[];cards=[];rows=[]
for i,k in enumerate(order,1):
 x=m[k];x['rank']=i
 f,crit,proof=extra.get(k,('','',''))
 if k=='10':f=f.replace('Under the fibre richness conditions in the detailed proof','On a component strictly larger than each of its circuits, with an open product domain,')
 ev=x['evidence'].split()
 links=[f'[{e}]({S}/index.html#e{e})' for e in ev]
 source=f'[{k} source pointers]({S}/index.html#p{k})'
 for p in proof.split():assert P(p).is_file(),p
 pl=' · '.join(f'[{P(p).name}]({p})' for p in proof.split())
 x.update({'formulation':f,'referee finding':crit,'comparisons':' · '.join(comparisons.get(k,[])),'proof links':proof,'dossier':f'{S}/index.html#p{k}'})
 entries.append(x)
 def val(name):
    v=x[name]
    return ('+' if name=='Wait' and int(v)>0 else '')+v
 ws='Archive' if x['wave']=='A' else 'W'+x['wave']
 rows.append('| '+' | '.join([str(i),f'[{k} · {x["title"]}](#p{k})',x['verdict']]+[val(n) for n in keys]+[x['readiness'],ws+' · '+x['action']])+' |')
 card=[f'<a id="p{k}"></a>\n\n### {i} · {k} · {x["title"]}',f'**{x["verdict"]}** · {x["readiness"]} · {ws} · {x["action"]}']
 if f:card.extend([f,crit])
 if k in comparisons:card.append('**Direct comparisons**  '+' · '.join(comparisons[k]))
 if pl:card.append(pl)
 card.append('**Statement, prior art and proofs**  '+ ' · '.join(links+[source]))
 card.append('\n'.join('- **'+n+' '+val(n)+'** — '+x[n+' reason'].rstrip('.')+'.' for n in keys))
 card.append('[Matrix](#matrix) · [Sequence](#roadmap)');cards.append('\n\n'.join(card))
write('Matrix',entries)
register=read('Decisions');expanded=read('Expanded')
for rr in [register,expanded]:
 for x in rr:
    key=x['route'].split(' ·')[0]
    x['final bucket']='A' if key in {'S14','03'} else x['bucket']
    x['current action']=m[key]['action'] if key in {'S14','03'} else x.get('decision',x['route'])
    if key=='16b' and 'nine' in x['title'].lower() and 'entropy' in x['title'].lower():
        x['final bucket']='A';x['current action']='Withdraw the saved nine-mode entropy certificate. Both corrections fail in 240/283 cases'
    if 'nine-mode' in x['title'].lower() and 'entropy' in x['title'].lower() or x['id']=='X01':
        x['final bucket']='A';x['current action']='Withdraw this certificate. Both corrections fail in 240/283 cases'
write('Selections',register);write('Library',expanded)
P('lookup.json').write_text(json.dumps([register,expanded],ensure_ascii=False))
def counts(rr,key):return ', '.join(f'{k} = {sum(r[key]==k for r in rr)}' for k in ['1','2','3','A'])
print('families',counts(entries,'wave'),'selection',counts(register,'final bucket'),'library',counts(expanded,'final bucket'))
template=P('framework.md').read_text()
for n,s in [('TABLE','\n'.join(rows)),('CARDS','\n\n'.join(cards)),('SELECT',counts(register,'final bucket')),('LIB',counts(expanded,'final bucket'))]+[(f'W{n}',', '.join('['+k+'](#p'+k+')' for k in order if m[k]['wave']==n)) for n in '123A']:
 template=template.replace('@@'+n+'@@',s)
P('Report.md').write_text(template.replace('@@LOOKUP@@','<div id="explorer"></div>'))
