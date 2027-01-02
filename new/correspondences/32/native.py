"""Check each latch by projecting the lane relations onto eight axes."""
import runpy,sys,subprocess as sp,os,tempfile,json
from pathlib import Path
d=runpy.run_path("lanes.py");L,pair=d["L"],d["pair"]
s=['model Latch { port [x,y,z,a,b,c,m,k] compare = [8,16,32,1,2,4,128,64] }']
def xor(xs):
    a,*xs=xs
    for b in xs:a=f'other({a},{b})'
    return a
for i in range(1,64):
    s.append(f'q{i} = '+xor([v for k,v in enumerate('xyzabc')if i>>k&1]))
def arr(v):return '['+','.join(map(str,v))+']'
def check(key,vs,goals):
    s.append(f'read got{key} = '+arr(vs))
    s.append(f'read goal{key} = '+arr(goals))
    s.append(f'read err{key} = other(got{key},goal{key})')
    s.append(f'prove force(allcases,1,err{key},0)')
s.append('read allcases = '+arr([1]*28))
for j in range(3):
    a=8<<j
    s.extend([f'start{j} = other(q{a},m)',f'off{j} = other(q{a},k)'])
    for p in L:
        x=f'start{j}'
        for t,g in enumerate([f'q{a}',f'q{a}',f'off{j}',f'off{j}']):
            n=f'w{j}p{p}t{t}'
            s.extend([f'{n}g = other(turn({g},{x}),{x})',f'{n}d = other(turn(q{p},{n}g),{n}g)',
                      f'{n} = turn(other(q{p},{n}d),{x})'])
            x=n
    for t in range(4):
        for i in range(8):
            v='xyzabcmk'[i]
            mask=[8,16,32,1,2,4,128,64][i]
            check(f'l{j}t{t}i{i}',[f'compare({v},w{j}p{p}t{t})'for p in L],
                  [int(bool(mask&((a|64)^(p if t<2 and pair(a,p)else 0))))for p in L])
    for i,b in enumerate([51,51^a,13,13^a]):
        check(f'r{j}i{i}',[f'compare(q{b},other(w{j}p{p}t0,start{j}))'for p in L],
              [pair(b,p)*pair(a,p)for p in L])
s.append('refute covers(gotl0t2i0,gotr0i0)')
body='\n'.join(s)+'\n'
if '--write'in sys.argv:Path('Capture.obl').write_text(body)
else:assert body==Path('Capture.obl').read_text()
print('84 source lanes, four gate stages, 2688 grade comparisons and 336 rail comparisons')
if '--run'in sys.argv:
    def native(f,code):
        r=sp.run([os.environ['OBELISK'],'run',str(f)],capture_output=True)
        assert r.returncode==code,(r.returncode,r.stderr[:350],r.stdout[:350])
        return json.loads(r.stdout)['payload']['result']
    v=native('Capture.obl',0)
    assert v['all_satisfied']and len(v['judgments'])==109
    print('PASS 109 judgments')
    with tempfile.TemporaryDirectory() as td:
        for x,y in [('turn(q8,w0p9t0)','turn(off0,w0p9t0)'),('other(w0p9t0,start0)','other(w0p41t0,start0)')]:
            path=Path(td,'broken.obl');path.write_text(body.replace(x,y))
            u=native(path,2)
            print('rejected',x,'at',[i['index']for i in u['judgments']if not i['satisfied']])
