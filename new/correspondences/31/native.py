"""Generate the 3-bit controller transition law plus the bounded palette receiver."""
import runpy,sys,os,subprocess as sp,tempfile,json
from pathlib import Path
d=runpy.run_path('protocol.py')
F,T,pol,move=(d[k]for k in ['frames','T','pol','move'])
live=d['invariant']()
cert=' &&\n'.join(f"  cert {list(f)} {[i for i,h in enumerate(live) if j in h]+[5+t]} {t}"for j,(f,t)in enumerate(zip(F,T)))
assert Path('Fair.lean').read_text().split('theorem checked : (\n')[1].split(') = true')[0]==cert
src=['model Source { port [x,y,z,a,b,c] compare = [8,16,32,1,2,4] }']
def expr(name,args):
    a,*rest=args
    for b in rest:a=f'{name}({a},{b})'
    return a
def arr(data):return '['+','.join(map(str,data))+']'
def col(k,s):src.append(f'read {k} = {s}')
def check(k,s):
    col('err'+k,s)
    src.append(f'prove force(one,1,err{k},0)')
for i in range(1,64):src.append(f'q{i} = '+expr('other',[x for k,x in enumerate('xyzabc') if i>>k&1]))
col('one',arr([1]*28))
col('zero','other(one,one)')
def probe(k,a,b,slot):
    src.append(f'case z{k} = '+arr(f'turn(q{f[slot]},q{a})'for f in F))
    col('hit'+k,f'compare(q{a},z{k})')
    col('g'+k,f'other(compare(q{b},z{k}),compare(q{b},ref{a}))')
    col('miss'+k,f'other(one,hit{k})')
    col('low'+k,f'other(hit{k},g{k})')
for a in sorted(set([51]+[a for a,b,r in pol])):
    src.append(f'case ref{a} = '+arr([f'q{a}']*28))
for s,(a,b,target)in enumerate(pol):
    for i in range(3):
        key=f'{s}slot{i}'
        probe(key,a,b,i)
        for k in range(3):
            tr=[name+key for name,v in zip(['low','g','miss'],target)if v>>k&1]
            x=expr('other',tr)if tr else 'zero'
            col(f'goal{key}bit{k}',arr(move(s,f[i])>>k&1 for f in F))
            check(f'{key}b{k}',f'other({x},goal{key}bit{k})')
for i in range(3):probe('p'+str(i),51,13,i)
for name in ['low','g','miss']:
    col('seen'+name,'other(one,'+expr('change',[f'other(one,{name}p{i})'for i in range(3)])+')')
col('literal',expr('change',['seenlow','seeng','seenmiss']))
col('label',arr(T))
check('palette','other(literal,label)')
src.append('refute covers([hitp0,gp0],label)')
text='\n'.join(src)+'\n'
if '--write'in sys.argv:Path('Visits.obl').write_text(text)
else:assert Path('Visits.obl').read_text()==text
print('Lean rows aligned. Native cases contain 420 successor bits and 28 palette decisions.')
if '--run'in sys.argv:
    def native(f,code):
        x=sp.run([os.environ['OBELISK'],'run',str(f)],capture_output=True)
        assert x.returncode==code,x.stderr[:400]
        return json.loads(x.stdout)['payload']['result']
    v=native('Visits.obl',0)
    assert v['all_satisfied'] and len(v['judgments'])==47
    print('native judgments',len(v['judgments']))
    with tempfile.TemporaryDirectory()as td:
        for x,y in [('turn(q9,q54)','turn(q9,q5)'),('compare(q13,zp','compare(q51,zp')]:
            f=Path(td,'bad.obl');f.write_text(text.replace(x,y))
            bad=native(f,2)
            print('mutation rejected at',[j['index']for j in bad['judgments'] if not j['satisfied']])
