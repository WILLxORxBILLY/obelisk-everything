"""One request, one transactional decision. No implicit communication."""
import os,json,subprocess,sys,sqlite3,contextlib,secrets,shutil,re
from pathlib import Path
from .kernel import D,stable,digest,require,run,PIN,sha,synth
ROOT=D.parents[2]/'house-29203-live'
LEGACY='242264aef8b126b0f1e759055ecf85e0b8f643182f9ee44a1cc3df168557ce80'
PAIRS=('AB','BC','BD','CD')
def wiring():
 names=list('ABCD');ports=['A=[1,0]','B=[0,1]','C=[1,1]','D=[1,-1]']
 p=['model Junctions {',' port ['+','.join(ports)+']',' compare([[A,B],[C,D]])','}']
 for x in names:
  for y in names:
   if x!=y:p.append(f'line e{x}{y} = line({x},{y})')
 for i,a in enumerate(PAIRS):
  for j,b in enumerate(PAIRS):
   common=set(a)&set(b)
   if len(common)!=1:continue
   m=next(iter(common));u=a.replace(m,'');v=b.replace(m,'')
   p.append(f'prove compose(e{u}{m},e{m}{v})')
 return '\n'.join(p)+'\n'
from functools import lru_cache
@lru_cache(maxsize=2)
def junctions(code):
 require(code==wiring(),'Junctions changed')
 values,receipt=run(code)
 slots={frozenset(values['e'+x]['port_ids']):i for i,x in enumerate(PAIRS)}
 pairs={}
 for line in code.splitlines():
  match=re.fullmatch(r'prove compose\((e[A-D]{2}),(e[A-D]{2})\)',line)
  if match:
   left,right=(slots[frozenset(values[v]['port_ids'])]for v in match.groups())
   pairs[left,right]=line
 return pairs,receipt
def config():
 code=(D/'Admission.obl').read_text()
 v,r=run(code); _,links=junctions((D/'Junctions.obl').read_text())
 contract=digest([PIN,r,links,PAIRS,*[sha((D/i).read_bytes())for i in ('kernel.py','worker.py','runtime.py','expression.py','Local.swift')],sha((D/'.build/local').read_bytes()) if (D/'.build/local').exists()else None])
 return v['commit'],contract
def token():return secrets.token_hex(16)
def connect(root):
 root.mkdir(mode=0o700,exist_ok=True)
 db=sqlite3.connect(root/'public.sqlite',isolation_level=None,timeout=100)
 db.execute('pragma synchronous=FULL')
 db.executescript('''create table if not exists room(id text primary key,contract text);
 create table if not exists tx(room text,seq integer,nonce text,req text,body text,pointers text,hash text,primary key(room,seq),unique(room,nonce));''')
 return db
def history(db,room,contract):
 require(db.execute('select contract from room where id=?',(room,)).fetchone()==(contract,),'Unknown room or changed contract')
 h=digest([room,contract]);heads={};events=[]
 for seq,req,b,p,q in db.execute('select seq,req,body,pointers,hash from tx where room=? order by seq',(room,)):
  require(seq==len(events)+1 and q==digest([h,seq,req,b,p]),'Broken receipt chain')
  h=q;heads=json.loads(p);events.append(dict(json.loads(b),receipt=h))
 return h,heads,events
def private(path,owner,head,op,key=0,bit=None,tx=None,outgoing=None):
 path.mkdir(mode=0o700,parents=True,exist_ok=True)
 msg=dict(owner=owner,prior=head[0] if head else None,seal=head[1]if head else None,op=op,key=key,bit=bit,next=tx,outgoing=outgoing)
 try:
  result=subprocess.run([sys.executable,'-IB',str(D/'launch.py')],input=stable(msg),cwd=path,capture_output=True,env={'PATH':'/usr/bin:/bin','HOME':str(Path.home()),'TMPDIR':str(path)},timeout=100)
  require(result.returncode==0,'Worker did not validate its state')
  return json.loads(result.stdout)
 except subprocess.TimeoutExpired:raise ValueError('Worker timed out. State unchanged.')
def call(a,root=ROOT,fail=False):
 os.umask(0o077)
 gates,contract=config()
 op=a.get('op');room=a.get('room','')
 require(op in ('new','status','observe','exchange','publish','proposal','probe','share','audit'),'Unknown operation')
 with contextlib.closing(connect(root)) as db:
  if op=='new':
   room=token();db.execute('insert into room values(?,?)',(room,contract))
  require(isinstance(room,str) and re.fullmatch('[a-f0-9]{32}',room),'Missing room capability')
  db.execute('begin immediate')
  binding=db.execute('select contract from room where id=?',(room,)).fetchone()
  require(binding in [(LEGACY,),(contract,)],'Unknown room or changed contract')
  last,heads,events=history(db,room,binding[0])
  require(all(e.get('engine',binding[0]) in (LEGACY,contract) for e in events),'Changed expression engine')
  def result():
   return {'room':room,'version':len(events),'contract':contract,'last':events[-1]['receipt']if events else last,'events':events,'owners':[digest([room,p])[:16]for p in PAIRS],'ports':PAIRS}
  if op in ('new','status','audit'):
   if op=='audit':
    for k,head in heads.items():
     actual=private(root/room/k,k,head,'emit')
     index=str([digest([room,p])[:16]for p in PAIRS].index(k))
     expected=next((e['expressions'][index]for e in reversed(events) if index in e.get('expressions',{})),None)
     if expected:require(actual['receipt']==expected,'Saved expression disagrees with receipt')
   return result()
  allowed={'room','op','nonce','version','i','key'}|({'j','reply'} if op=='exchange' else {'j'}if op=='share' else {'bit'}if op=='observe' else set())
  require(set(a)==allowed,'Wrong message shape')
  nonce=a['nonce'];require(type(nonce)==str and re.fullmatch('[a-zA-Z0-9-]{1,80}',nonce),'Missing request ID')
  old=db.execute('select req from tx where room=? and nonce=?',(room,nonce)).fetchone()
  if old:
   require(old[0]==digest(a),'Request ID reused with different input')
   return result()
  require(type(a['version'])==int and a['version']==len(events),'Stale version')
  for k in ('i','key','j','reply','bit'):
   if k in a:require(type(a[k])==int and 0<=a[k]<(2 if k=='bit' else 4),'Invalid port value')
  i=a['i'];j=a.get('j');key=a['key'];tx=token();pending={};sent=[];out={};receipts={};attempts={}
  def ask(i,what,key,bit=None,outgoing=None):
   who=digest([room,PAIRS[i]])[:16]
   if what!='emit':pending[who]=None
   r=private(root/room/who,who,heads.get(who),what,key,bit,tx,outgoing)
   if what=='emit':return r['answer']
   if r.get('refused'):
    if 'trial' in r:attempts[str(i)]=r['trial']
    return None
   receipts[str(i)]=r['receipt']
   pending[who]=[tx,r['seal']]
   return r['reply']
  try:
   ok=False
   if op in ('share','exchange'):
    # No participant is consulted until the requested meeting exists.
    pairs,reference=junctions((D/'Junctions.obl').read_text())
    contact=dict(junction=pairs.get((i,j)),source=reference,admission=1)
    if (i,j) in pairs:
     contact['admission']=3
     directed=[(i,j,key)]+([(j,i,a['reply'])] if op=='exchange' else [])
     # All reads use the pre-event state, even for reciprocal exchange.
     offers=[ask(x,'emit',k) for x,y,k in directed]
     if all(b is not None for b in offers):
      outgoing={x:k for x,y,k in directed}
      accepted=[ask(y,'receive',k,b,outgoing.get(y)) is not None for (x,y,k),b in zip(directed,offers)]
      contact['admission']=7+8*int(all(accepted))
      ok=bool(gates[contact['admission']])
      if ok:
       if op=='share':
        require(ask(i,'offer',key)['value']==offers[0],'Offer changed')
       sent=[[x,y,k,b]for (x,y,k),b in zip(directed,offers)]
   else:
    reply=ask(i,op,key,a.get('bit'));ok=reply is not None
    if ok:out=reply
   if fail:raise RuntimeError('Interrupted before commit')
   if op in ('share','exchange'):require(ok==bool(gates[contact['admission']]),'Admission mismatch')
   if ok:heads.update(pending)
   event=dict(seq=len(events)+1,op=op,i=i,key=key,status='committed' if ok else 'refused')
   if j is not None:event.update(j=j,contact=contact)
   event['engine']=contract
   if ok:event.update(out,transfers=sent,expressions=receipts)
   elif attempts:event['attempts']=attempts
   if op=='observe':event['bit']=a['bit']
   if op=='exchange':event['reply']=a['reply']
   body=stable(event).decode();ptr=stable(heads).decode()
   h=digest([last,event['seq'],digest(a),body,ptr])
   db.execute('insert into tx values(?,?,?,?,?,?,?)',(room,event['seq'],nonce,digest(a),body,ptr,h))
   db.commit()
   events.append(dict(event,receipt=h))
   return result()
  finally:
   if db.in_transaction:db.rollback()
   # No newly prepared snapshot is visible without a committed pointer.
   for who in pending:
    if not any(json.loads(row[0]).get(who,[None])[0]==tx for row in db.execute('select pointers from tx where room=? and nonce=?',(room,nonce))):
     shutil.rmtree(root/room/who/tx,ignore_errors=True)

