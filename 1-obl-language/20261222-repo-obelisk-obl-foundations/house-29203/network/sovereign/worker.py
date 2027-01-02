"""One private owner. Continue an executable .obl prefix and seal it with any external model transcript."""
import os,sys,subprocess,json
from pathlib import Path
from kernel import stable,sha,require,digest,D
from expression import initial,extend,Expression,restore_legacy
os.umask(0o077)
def atomic(p,b):
 with p.open('xb') as f:f.write(b);f.flush();os.fsync(f.fileno())
def seal(owner,source,transcript):
 return digest([owner,sha(source.encode()),transcript])
def main(w):
 root=Path.cwd()
 parent=w['prior']
 old=root/parent if parent else None
 transcript=None
 if old:
  if (old/'transcript').exists():transcript=sha((old/'transcript').read_bytes())
  if (old/'memory.obl').exists():
   code=(old/'memory.obl').read_bytes().decode()
   require(seal(w['owner'],code,transcript)==w['seal'],'Invalid expression seal')
   base=Expression(code,root)
  else:
   blob=(old/'context').read_bytes()
   require(sha(blob)==w['seal'],'Invalid legacy seal')
   legacy=json.loads(blob)
   require(legacy['owner']==w['owner'] and legacy['transcript']==transcript,'Legacy owner mismatch')
   base=restore_legacy(legacy,root)
 else:base=Expression(initial(),root)
 require(not base.empty,'Empty prior')
 op=w['op'];k=w['key'];b=w.get('bit')
 if op=='emit':return dict(answer=base.at(k),receipt=base.receipt)
 dest=root/w['next']
 dest.mkdir(mode=0o700)
 if transcript:os.link(old/'transcript',dest/'transcript')
 if op=='proposal':
  text=' '.join(format(i,'02b')+' gives '+str(base.at(i))+'.' for i in range(4) if base.at(i)!=None)
  prompt=f'Observations of a Boolean rule. {text} Predict the output for {k:02b}. One bit only.'
  result=subprocess.run([D/'.build/local',dest],input=prompt+'\n',text=True,capture_output=True,timeout=90)
  if result.returncode or result.stdout.strip() not in ('0','1'):return {'refused':True}
  b=int(result.stdout.strip())
  (dest/'proposal').replace(dest/'transcript')
  transcript=sha((dest/'transcript').read_bytes())
 code=base.source
 if op=='receive' and w.get('outgoing') is not None:
  code=extend(code,'offer',w['outgoing'])
 after=Expression(extend(code,op,k,b),root)
 if after.empty:return {'refused':True,'trial':after.receipt}
 if op in ('observe','receive'):
  require(after.at(k)==b,'Observation did not force its own answer')
  reply={'accepted':True}
 elif op in ('probe','offer'):
  v=after.readings[k]
  reply=dict(force=v['status'],value=after.at(k))
 elif op=='publish':
  result=after.publication(root)
  if result is None:return {'refused':True,'trial':after.receipt}
  derived,compact=result
  reply=dict(program=compact,derived=derived)
  atomic(dest/'derived.obl',derived['source'].encode())
  atomic(dest/'compact.obl',compact['source'].encode())
 elif op=='proposal':
  v=after.values['check'+str(after.n)]
  reply=dict(candidate=b,test='undetermined' if v['status']=='free' else 'confirmed' if v['value'] else 'contradicted')
 else:raise ValueError('Unknown operation')
 atomic(dest/'memory.obl',after.source.encode())
 if transcript:
  with (dest/'transcript').open('rb')as f:os.fsync(f.fileno())
 for path in (dest,root):
  fd=os.open(path,os.O_RDONLY)
  try:os.fsync(fd)
  finally:os.close(fd)
 return dict(reply=reply,seal=seal(w['owner'],after.source,transcript),receipt=after.receipt)
if __name__=='__main__':
 print(json.dumps(main(json.loads(sys.stdin.readline()))))
