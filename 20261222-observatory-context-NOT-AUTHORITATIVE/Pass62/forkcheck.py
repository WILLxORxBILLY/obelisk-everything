from read import *
from trace import ids
from check import run,kernel
import csv
digests={(r['session'],int(r['segment']),int(r['line'])):r['sha256']for r in csv.DictReader(open('occurrences.tsv'),delimiter='\t')}
def body(k,row):return digests[k,row[2],row[3]]
manifest=[]
for n,r in enumerate(L,1):
 if 'parent' not in r:continue
 u=r['inherited'];old=rows(r['parent']);new=rows(r['id'])
 if u>=len(old) or not u or not new:continue
 a=old[u];b=new[0]

 manifest.append(dict(n=n,parent=r['parent'],old=u,prior=old[u-1][2:4],A=a[2:4],B=b[2:4],same=body(r['parent'],a)==body(r['id'],b),sameRole=a[1]==b[1]))
d=len(manifest)
s=['model Branches { case ['+','.join('s'+str(g['n'])+a for g in manifest for a in ['Parent','Fork'])+'] }']
key=ids((g['parent'],g['old']) for g in manifest for a in range(2))
s+=[kernel.col('retainedPrefix',key),kernel.col('branchPair',[i for i in range(d) for a in range(2)]),kernel.col('tookFork',[0,1]*d)]
nexts=[t for g in manifest for t in [rows(g['parent'])[g['old']],rows(L[g['n']-1]['id'])[0]]]
keys=[body(k,t)for g in manifest for k,t in [(g['parent'],rows(g['parent'])[g['old']]),(L[g['n']-1]['id'],rows(L[g['n']-1]['id'])[0])]]
s+=[kernel.col('nextBody',ids(keys)),kernel.col('nextSpeaker',ids(t[1]for t in nexts))]
s+=['refute covers(retainedPrefix,nextBody)','refute covers([branchPair,nextSpeaker],nextBody)','prove covers([branchPair,tookFork],nextBody)','prove covers([branchPair,tookFork],nextSpeaker)']
labels={}
code=[labels.setdefault(k,{}).setdefault(z,len(labels[k])) for k,z in zip(key,ids(keys))]
s += [kernel.col('choiceLow',[j%2 for j in code]),kernel.col('choiceHigh',[j//2 for j in code]),'refute covers([retainedPrefix,tookFork],nextBody)','refute covers([retainedPrefix,choiceLow],nextBody)','refute covers([retainedPrefix,choiceHigh],nextBody)','prove covers([retainedPrefix,choiceLow,choiceHigh],nextBody)']
p=Path('composed/Forks.obl');p.write_text('\n'.join(s)+'\n')
print(d,run(p))
Path('composed/forks.json').write_text(json.dumps(manifest,indent=1))
