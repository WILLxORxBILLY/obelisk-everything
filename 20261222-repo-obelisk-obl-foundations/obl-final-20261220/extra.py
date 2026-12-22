from policies import *
import ast
def generate():
 yield translate(G/'Encounter.obl',None)
 for row in get(G/'bond.json'):
  p=Path(row['path']);assert sha(p.read_bytes())==row['source']
  if p.stem!='Seam':
   yield translate(p,row['receipt']);continue
  env={};reads={};out=[]
  for line in p.read_text().splitlines():
   if line.startswith(('word ','rawSign','trueSign')):
    left,rhs=line.split(' = ');name=left.split()[-1]
    call=ast.parse(rhs,mode='eval').body
    if call.func.id=='word':
     env[name]=[k.value for k in call.args]
    elif left.startswith('word '):
     assert call.func.id=='enact'
     env[name]=sum((env[k.id]for k in call.args),[])
    else:
     assert call.func.id=='enact' and call.args[1].value=='sign'
     words=env[call.args[0].id]
     # Apply right factor first to all 64 basis inputs, counting powers of i.
     phase=[]
     for z in range(64):
      v=z;t=0
      for w in reversed(words):
       assert len(w)==6 and set(w)<=set('IXYZ')
       for j,c in enumerate(w):
        if c in 'YZ':t+=2*((v>>j)&1)
        if c=='Y':t+=1
        if c in 'XY':v^=1<<j
      assert v==z
      phase.append(t%4)
     assert all(u==(phase[0]+2*((z&1)^(z>>5)))%4 for z,u in enumerate(phase))
     reads[name]=int(phase[0]>=2)
    out.append('# '+line)
   elif line.startswith('read signbits'):
    assert line=='read signbits = [trueSign,rawSign]' and reads=={'trueSign':0,'rawSign':1}
    out.append('read signbits = [0,1]')
   else:out.append(line)
  (D/'SeamProjection.txt').write_text('\n'.join(out)+'\n')
  yield translate(D/'SeamProjection.txt',None)
batch('Additional',generate())
