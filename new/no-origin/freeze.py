from acquire import *
import os,subprocess,json
def main():
 run=subprocess.run([os.environ.get('FROZEN','./frozen')],input=(' '.join(map(str,g+h))+'\n').encode(),capture_output=True,check=True)
 (data/'frozen.txt').write_bytes(run.stdout)
 print(run.stdout.decode().strip())
 # A proper two-colouring impossibility over all placements of the three vertices.
 lines=['model Tri { case 8 }']+['read '+f'x{k} = '+vec(i>>k&1 for i in range(8))for k in range(3)]
 lines+=['read a = other(x0,x1)','read b = other(x1,x2)','read c = other(x2,x0)',
 'read both = change(a,b)','read zero = [0,0,0,0,0,0,0,0]']
 checks('Triangle',lines,[(True,'force(both,1,c,0)'),(False,'force(both,1,c,1)'),
  (True,'derive([a,b],c)'),(False,'covers([a],c)'),(False,'covers([b],c)')])
 terms=[f'p{i}'for i in range(8)]
 lines=['model Static { port '+vec(terms)+' compare = '+vec(g)+' }','line valid = line(p0,p7)','read zero = '+vec([0]*8)]
 tests=[]
 for j,rows in enumerate([g,h]):
  if j:terms[0]='other(p0,p7)'
  lines.append(f'case chart{j} = '+vec(terms))
  for k,u in enumerate(terms):
   lines.append(f'read y{j}_{k} = '+vec(rows[k]>>i&1 for i in range(8)))
   tests.append((True,f'force(zero,0,other(compare({u},chart{j}),y{j}_{k}),0)'))
 checks('Static',lines,tests)
 assert 'turn(' not in (data/'Static.obl').read_text()
 # Core repair of missing actual common-domain information: projected collision.
 req=dict(op='finite',input=dict(records=[0,0],targets=[0,1],probes=[[0,0],[0,1]]))
 out=json.loads(subprocess.check_output([os.environ['FINITE']],input=json.dumps(req).encode()+b'\n'))
 assert out['repair']['minimum']==1
 save('core',dict(request=req,reply=out))
if __name__=='__main__':main()
