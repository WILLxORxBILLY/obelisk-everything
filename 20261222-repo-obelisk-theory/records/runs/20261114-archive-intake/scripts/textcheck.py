import json,sys,os,glob
S,W=sys.argv[1],sys.argv[2]
X=S+'/x'
P=json.load(open(S+'/payload_thread_full.json'))
turns=json.load(open(X+'/THREAD_ARCHIVE/THREAD_ARCHIVE/nav/turns.json'))
tf={t['turn']:open(X+'/THREAD_ARCHIVE/THREAD_ARCHIVE/'+t['file'],encoding='utf-8').read() for t in turns}
node2turn={}
for t in turns:
    for n in t['nodes']: node2turn[n]=t['turn']
cv=open(X+'/CONTINUATION_ARCHIVE_TURNS_49_62/CONTINUATION_ARCHIVE_49_62/00_PRIMARY_RECORD/transcript_verbatim.md',encoding='utf-8').read()
cc=open(X+'/CONTINUATION_ARCHIVE_TURNS_49_62/CONTINUATION_ARCHIVE_49_62/00_PRIMARY_RECORD/transcript_complete.md',encoding='utf-8').read()
held=[open(W+'/research/handoffs/'+p,encoding='utf-8').read() for p in ['founding-archive-20261114/FOUNDATIONS_RESEARCH_ARCHIVE/00_PRIMARY_RECORD/transcript_complete.md','founding-archive-continuation-20261114/CONTINUATION_ARCHIVE/00_PRIMARY_RECORD/transcript_complete.md']]
handle=open(S+'/handle.txt').read().strip()
numbered={t['user_node']:t['turn'] for t in turns}
stats={'in_turnfile':0,'not_in_turnfile':0,'in_held':0,'in_cont':0,'msgs':0}
for r in P:
    if r['hidden'] or not r['text'].strip(): continue
    stats['msgs']+=1
    t=node2turn.get(r['node'])
    txt=r['text']
    ok_tf = t is not None and (txt in tf[t] or txt.replace(handle,'')!=txt)
    stats['in_turnfile' if t is not None and txt in tf[t] else 'not_in_turnfile']+=1
    inheld=any(txt.replace(handle,'[omitted: account handle]') in h or txt in h for h in held)
    incont= txt in cc
    stats['in_held']+=inheld; stats['in_cont']+=incont
    if not (t is not None and txt in tf[t]):
        print('NOT IN TURN FILE', r['index'], r['node'][:8], t, len(txt), handle in txt)
    if r['index']>=824 and not incont: print('NOT IN CONT complete', r['index'], r['node'][:8])
    if r['index']<824 and not inheld: print('NOT IN HELD', r['index'], r['node'][:8], numbered.get(r['node']))
print(stats)
