"""Read-only restoration rehearsal. Run explicitly to compare with the frozen receipt."""
from source import *
sys.path.insert(0,"../house-29203")
D=P("../house-29203/network/mandate").resolve()
def require(b,msg):assert b,msg
from pathlib import Path
import json,sqlite3,tempfile,subprocess
import evidence
def verify(root,entry):
 p=root/entry['file']
 if not p.is_file():return 'missing'
 if sha(p.read_bytes())!=entry['hash']:return 'changed'
 return 'match'
def rehearsal():
 items=[]
 with tempfile.TemporaryDirectory(dir='.')as t:
  dst=Path(t)
  def test(label,src,data,digest,ref):
   row=dict(file=label,source=src,hash=digest,bytes=len(data),ref=ref)
   p=dst/label
   require(verify(dst,row)=='missing','missing negative')
   p.write_bytes(data)
   require(verify(dst,row)=='match','recovery mismatch')
   p.write_bytes(data+b' ')
   require(verify(dst,row)=='changed','substitution negative')
   p.write_bytes(data)
   items.append(row)
  with evidence._connect()as db:
   for label,i in [('temporary',445),('working-copy',246655),('certificate',264840)]:
    path,size,h=db.execute("select path,size,sha from evidence where state='saved' and id=?",(i,)).fetchone()
    data=evidence._read_vault(h,size)
    require(len(data)==size,'truncated')
    if label=='working-copy':require(data==(D/'Earlier.md').read_bytes(),'wrong prior edition')
    test(label,path,data,h,'vault '+str(i))
  with sqlite3.connect((D.parent/'capture.db').as_uri()+'?mode=ro',uri=True)as db:
   sid,signature=db.execute("select sid,signature from cached where sid like '01a20bd4-dc61%'").fetchone()
   p=Path(json.loads(signature)[0][1][0])
   require(p.name.endswith('.jsonl.zst'),'missing continuation')
   data=p.read_bytes()
   test('continuation',str(p),data,sha(data),sid+' segment 1')
   lines=subprocess.check_output(['zstd','-dc',str(dst/'continuation')]).splitlines()
   require(len(lines)>=11 and json.loads(lines[10])['payload']['role']=='user','continuation anchor')
   for line in lines:json.loads(line)
   items[-1]['lines']=len(lines)
  require(all(verify(dst,row)=='match'for row in items),'failed restore')
 return dict(matched=items,missing=['independent manual note'],controls=['missing','changed'])
if __name__=='__main__':
 a=rehearsal()
 assert a==json.load(open(D/'recovery.json'))
 with evidence._connect()as db:a['manual_rows']=db.execute('select count(*) from notes').fetchone()[0]
 from source import D as histories
 key,role,s=whole('1')[-1]
 e=histories['1']['rows'][-1]
 assert key=='1.1.14767' and role=='U' and sha(s)==e[3]
 with tempfile.TemporaryDirectory(dir='.')as d:
  p=Path(d)/'correction';m=dict(file='correction',hash=e[3],source=key)
  assert verify(p.parent,m)=='missing'
  p.write_bytes(s.encode());assert verify(p.parent,m)=='match'
  p.write_bytes(s.encode()+b' ');assert verify(p.parent,m)=='changed'
  a['separate_user_correction']=m
 Path('restoration.json').write_text(json.dumps(a,indent=1))
 print(len(a['matched']),a['manual_rows'],key)
