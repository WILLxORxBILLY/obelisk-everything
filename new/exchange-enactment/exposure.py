from acquire import *
import os,subprocess
spec=json.loads((data/'production.json').read_text())
G=spec['rows']; A={int(k):v for k,v in spec['terms'].items()}
def names_of_actors():
 return [l for l in (data/'Terms.obl').read_text().splitlines() if l.startswith('a') and ' = produce('in l]
def main():
 # Reconstitute one basis using only outputs of produce. No actual writes.
 h=head(G)+names_of_actors()+['case targets = '+vec(term(x)for x in range(256))]
 names=[f'h{i}'for i in I]
 h+=[f'read h{i} = compare(a{a},targets)' for i,a in enumerate(E)]
 h+=['read live = '+vec(int(x!=0) for x in range(256))]
 h+=[f'read edge{k} = compare(a{a},targets)' for k,a in enumerate(z for z,(d,*_)in A.items()if d==1)]
 qs=[(False,'covers('+vec(f'edge{i}' for i in range(12))+',live)'),
     (True,'derive('+vec(names)+',live)')]
 qs+=[(False,'covers('+vec(y for y in names if y!=x)+',live)') for x in names]
 checks('Expose',h,qs)
 h=head(G)+names_of_actors()
 tests=[]
 for x in X:
  a=next(a for a in E if cross(G,x,a))
  tests+= [(False,eq(f'turn(a{a},{term(x)})',term(x)))]
 tests+=[(True,eq(f'turn(a{a},{term(0)})',term(0))) for a in A]
 tests+=[(True,eq(f'turn(a{a},{term(255)})',term(255))) for a,(d,*_) in A.items()if d==1]
 checks('Moved',h,tests)
 req=dict(op='finite',input=dict(records=[0]*256,targets=[int(x!=0)for x in range(256)],probes=[[cross(G,x,a)for x in range(256)]for a in E]))
 reply=json.loads(subprocess.check_output([os.environ['FINITE']],input=json.dumps(req).encode()+b'\n'))
 assert reply['repair']['minimum']==8
 save('core',dict(request=req,reply=reply))
 print('Core and native stasis separation: 8 probes. All 255 nonzero profiles movable, zero fixed.')
if __name__=='__main__':main()
