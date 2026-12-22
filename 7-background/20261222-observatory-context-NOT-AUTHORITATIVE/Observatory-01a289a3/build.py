from pathlib import Path as P
from urllib.parse import unquote
import json,re,os,hashlib
L=json.load(open('lineage.json'));chapters={};H='../house-29203/';N=H+'network/';R='../observatory-20261219/reconstruction/'
def add(group,key,title,path=None):
 p=P(path or (key+'.md'))
 if not p.exists():print('missing',p);return
 s=p.read_text().replace('\x0barphi',r'\varphi').replace('\x08mod',r'\bmod').replace('\x07lpha',r'\alpha').replace('strict_two_copy_npt}',r'strict\_two\_copy\_npt}')
 chapters[key]=dict(group=group,title=title,file=str(p),s=s)
for k,t in [('Main','The grand synthesis'),('Origins','Earlier formulations and corrections'),('PLAN','What PLAN changed'),('Recovery','Recovering the calculus'),('Frontier','From comparison to growth'),('Sharing','The two-owner experiment'),('Integration','Composition and its price'),('Physical','Physical tests'),('Discovery','The discovery test'),('Blueprint','The implementation boundary'),('Work','The continuing Grand Plan'),('Scope','Provenance and verification')]:add('01   Synthesis',k,t)
for k,t in zip('OJPXBC',['Otherness','Joint records','Prior art','COPY','ONE BIT','CLOCK']):add('02   Six continuations',k,t)
for k,t,p in [('Grand','Grand Plan • full text',H+'Grand-Plan.md'),('Brief','Original mandate',N+'mandate/Brief.md'),('Earlier','Earlier directions',N+'mandate/Earlier.md'),('Story','Why the Observatory exists',N+'atlas/Story.md'),('Latest','Next permitted act',N+'Latest.md'),('Causal','Causal nets',N+'atlas/Causality.md'),('Sovereign','Continuing owner',N+'sovereign/Runtime.md'),('Collected','Antigravity and Hermes',H+'continuation/concord/Collected.md'),('Converge','Convergence',H+'continuation/convergence/Derivation.md'),('concord','RECOVERY concordance','../concordance-full-29078/Read.md'),('Spec','Language blueprint • source','../obl-blueprint-20261220/Blueprint.md'),('Guide','Publication register','../obelisk-results-20261220/Guide.md')]:add('03   Source editions',k,t,p)
for p in sorted(P(N+'meaning').glob('*/Read*.md'))+sorted(P(N+'meaning').glob('*/README.md')):
 add('04   Executable studies','m'+p.parent.name,p.parent.name.capitalize(),p)
for k in ['readme','origins','lineage','november','corrections','measurement','measurement-revised','measurement-v3','polarity','connectivity','collision','smooth','december','checkpoint']:
 p=P(R+k+'.md');add('05   Reconstruction','r'+k,k.capitalize(),p)
add('03   Source editions','pinned','Pinned evidence register','../obl-blueprint-20261220/pinned/EVIDENCE.md')
add('03   Source editions','audit1','One bit and computation','../audit-observation-29159/README.md')
add('03   Source editions','Results','Selected findings','../obelisk-results-20261220/Results.md')
from library import books
direct={}
for i,r in enumerate(json.load(open(H+'blueprint.json')),1):
 k='Plan'+str(i);chapters[k]=dict(group='06   Nine planning chapters',title=r['title'],file=H+'blueprint.json',s='# '+r['title']+'\n\n'+r['md']);direct['#plan/'+str(i)]=k
for i,(title,f) in enumerate(books):
 k=next((k for k,v in chapters.items() if P(v['file']).resolve()==f.resolve()),None)
 if k is None:
  k='Book'+str(i);add('07   Observatory shelf',k,title,f)
 direct['#books/'+str(i)]=k
direct.update({'#map/story':'Story','#map/latest':'Latest','#map/foundation':'Brief','#map/machine':'Frontier','#map/node.b0':'Book110','#map/node.mandate.receiver':'Main','#map/meaning.148':'mlattice','#inquiry/quartet':'Work','#inquiry/report':'Work','#inquiry/other':'O','#inquiry/turn':'O'})
for i in [404,405,406]:
 direct['#map/meaning.'+str(i)]='programs'
src={}
for k in ['01a29203','01a29078']:
 f=next(P('sessions').glob(k+'*.js'))
 src[k]=json.loads(f.read_text()[5:-1])

lookup={os.path.realpath(c['file']):k for k,c in chapters.items()}
broken=[]
for k,c in chapters.items():
 def sub(m):
  t=m[1].strip('<>')
  shortcut={'#map/runtime':'Sovereign','#map/atlas':'Story','#map/causal':'Causal','#map/meaning':'mwords','#map/ground':'Blueprint','#map/seed':'mseed','#books/120':'mangles','#books/121':'mlight','#books/122':'msymmetry','#books/123':'mstochastic','#books/129':'mlattice','#books/130':'mmaxwords','#plan/0':'Grand'}
  if t=='1+z+z^{-1}':return m[0]
  if t.endswith('5859f8b359a7b673.lean'):return '](../Five-01a289a3/Proofs/recovered/5859f8b359a7b673.lean)'
  if t in direct:return '](#programs)' if direct[t]=='programs' else '](#read/'+direct[t]+')'
  if t.startswith('#map/node.m.plan.0:') and t.split(':')[-1].isdigit():
   pos=int(t.split(':')[-1]);j=min(range(len(src['01a29203'])),key=lambda j:abs(src['01a29203'][j][3]-pos))
   return '](#session/01a29203/'+str(j)+')'
  if t.startswith('#map/node.mandate.'):return '](#read/Work)'
  if t in shortcut:return '](#read/'+shortcut[t]+')'
  if t.startswith('#map/node.mandate.program'):return '](#read/Work)'
  if t.startswith('#') and '/' in t and not t.startswith(('#read/','#session/','#programs','#library')):return '](http://127.0.0.1:8764/'+t+')'
  if t.startswith(('#','http','codex:','mailto:','file:')):return m[0]
  path,_,frag=unquote(re.sub(r'(\.\w+):(\d+)$',r'\1#L\2',t)).partition('#');p=(P(c['file']).parent/path).resolve()
  if str(p) in lookup:return '](#read/'+lookup[str(p)]+')'
  if p.parent==P('sessions').resolve() and p.suffix=='.js':return '](#session/'+p.stem+')'
  if not p.exists() and (P(H)/path).exists():p=(P(H)/path).resolve()
  if not p.exists():
   broken.append([k,t]);return '](link-gaps.json) 〈unresolved〉'
  return '](<'+os.path.relpath(p)+('#'+frag if frag else '')+'>)'
 c['s']=re.sub(r'\]\((<[^>]+>|[^()\n]+)\)',sub,c['s'])
for x in L['records']:
 x['n']=sum(x['counts'].values());x['path']='sessions/'+x['id']+'.js'
x=json.load(open('replay.json'))
a=json.dumps([L,chapters,x],ensure_ascii=False).replace('<','\\u003c')
P('index.html').write_text(P('layout.html').read_text().replace('/*DATA*/',a))
P('link-gaps.json').write_text(json.dumps(broken,indent=1))
print(len(chapters),len(broken),[z for z in broken if chapters[z[0]]['group'][:2] in ['01','02']][:10])
