"""Build native tests from E grades. Repeat p alone as the bypass."""
from pathlib import Path
import os,sys,subprocess as sp,runpy,tempfile,json
b=runpy.run_path('bank.py')
src=['model Meter { port [p0,p1,p2,p3,p4,p5,p6,p7] compare = [22,41,73,134,97,146,148,104] }']
for i in range(1,256):
    j=i.bit_length()-1
    src.append(f'v{i} = '+(f'other(v{i-2**j},p{j})'if i!=2**j else f'p{j}'))
def arr(x):return '['+','.join(map(str,x))+']'
def wrap(x,w):
    for a in w:x=f'turn(v{a},{x})'
    return x
src+=['read yes = '+arr([1]*28),'read no = other(yes,yes)']
for i in range(28):
    F,q,A=b['model'](i)
    p=F[0]
    s=f'v{q}'
    for j in range(1,6):
        src.append(f'z{i}u{j} = '+wrap(s,A+[p]))
        s=f'z{i}u{j}'
    src.append(f'z{i}u7 = '+wrap(f'z{i}u1',[p,p]))
for n in [1,3,5,7]:src.append(f'case z{n} = '+arr(f'z{i}u{n}'for i in range(28)))
def test(name,expr,t):
    src.append(f'read {name} = other({expr},{t})')
    src.append(f'prove force(yes,1,{name},0)')
for j in [1,3,5,7]:test(f'bit{j}',f'compare(v255,z{j})','yes' if j==3 else 'no')
for k in range(8):
    for j in (3,5,7):
        test(f'd{k}u{j}',f'other(compare(v{1<<k},z1),compare(v{1<<k},z{j}))',
             'yes'if j==3 and b['B'](1<<k,151)else 'no')
for k in range(2):
    src.append('read flag'+str(k)+' = '+arr(i>>k&1 for i in range(28)))
src.append('read truth = '+arr(int(i%4!=0)for i in range(28)))
test('overflow','other(other(flag0,flag1),change(flag0,flag1))','truth')
# Explicit competing histories. 'goal' is never in the received tuple.
for tag,ids in [('open',[1,3,5,7]),('bounded',[1,3])]:
    src.append('case '+tag+' = '+arr('z0u'+str(ids[i%len(ids)]) for i in range(28)))
    src.append('read goal'+tag+' = '+arr(int(i%len(ids)==0) for i in range(28)))
    for i in range(8):src.append(f'read {tag}e{i} = compare(v{1<<i},{tag})')
    src.append('read mark'+tag+' = compare(v255,'+tag+')')
    src.append(('refute' if tag=='open' else 'prove')+' covers('+arr(tag+'e'+str(i)for i in range(8))+',goal'+tag+')')
src+=['refute force(markopen,0,goalopen,1)','refute force(markopen,0,goalopen,0)',
      'prove force(markbounded,0,goalbounded,1)','prove force(markbounded,1,goalbounded,0)']
text='\n'.join(src)+'\n'
if '--write' in sys.argv:Path('Meter.obl').write_text(text)
else:assert Path('Meter.obl').read_text()==text
print('28 E frames, first actor, one / three / five packets and raw bypass')
if '--run'in sys.argv:
    def runfile(f,code):
        t=sp.run([os.environ['OBELISK'],'run',str(f)],capture_output=True)
        assert t.returncode==code,(t.returncode,t.stdout[:320],t.stderr[:320])
        return json.loads(t.stdout)['payload']['result']
    v=runfile('Meter.obl',0)
    assert v['all_satisfied']and len(v['judgments'])==35
    print('PASS',len(v['judgments']),'judgments')
    with tempfile.TemporaryDirectory()as t:
        for x,y in [('compare(v255,z3),yes','compare(v255,z3),no'),('turn(v39,turn(v39,z0u1))','turn(v39,z0u1)')]:
            f=Path(t,'broken.obl')
            assert x in text
            f.write_text(text.replace(x,y,1))
            u=runfile(f,2)
            indices=[i['index']for i in u['judgments']if not i['satisfied']]
            assert indices
            print('rejected mutation at',indices)
