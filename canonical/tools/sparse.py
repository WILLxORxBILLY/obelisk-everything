"""Compile row-consistent Boolean tables to native DAGs with zero on absent keys."""
from pathlib import Path
import json, re, sys, tempfile
from intake import git
from replay import require, WORK

def compile_rows(columns,targets):
    n=len(next(iter(targets.values())))
    require(n and all(len(v)==n and set(v)<={0,1} for v in [*columns.values(),*targets.values()]),'binary domain')
    cache={}
    gates=['read constant0 = '+str([0]*n),'read constant1 = '+str([1]*n)]
    names=list(columns)
    visits=0
    def synth(rows,i,goal):
        nonlocal visits
        if not rows:
            return 'constant0'
        if i==len(names):
            if any(goal[k]!=goal[rows[0]] for k in rows):
                raise ValueError('collision')
            return 'constant'+str(goal[rows[0]])
        visits+=1
        name=names[i]
        yes=synth([k for k in rows if columns[name][k]],i+1,goal)
        no=synth([k for k in rows if not columns[name][k]],i+1,goal)
        if yes==no:
            return yes
        if (yes,no)==('constant1','constant0'):
            return name
        key=name,yes,no
        if key not in cache:
            gate='join'+str(len(cache))
            gates.append(f'read {gate} = other({no},change({name},other({yes},{no})))')
            cache[key]=gate
        return cache[key]
    answers={k:synth(list(range(n)),0,v) for k,v in targets.items()}
    return gates,answers,visits

def center(s):
    f={}
    for key,v in re.findall(r'^read (\w+) = (\[.*\])$',s,re.M):
        f[key]=json.loads(v)
    cols={f'r{i}':f[f'r{i}'] for i in range(224)}
    ns=re.findall(r'^prove derive\(\[(.*?)\],(q\d+)\)$',s,re.M)
    require(len(ns)==4 and all(a.split(',')==list(cols) for a,k in ns),'unexpected reads')
    targets={k:f[k] for a,k in ns}
    gates,answers,visits=compile_rows(cols,targets)
    require(visits<=4*120*224,'prefix bound')
    print('nonempty internal visits',visits,'DAG gates',len(gates)-2,flush=True)
    lines=[line for line in s.splitlines() if not line.startswith('prove derive(')]
    lines.extend(gates)
    for k,a in answers.items():
        lines.append(f'prove force(constant0,0,other({a},{k}),0)')
    return '\n'.join(lines)+'\n'

def controls():
    from dialects import adapt,test
    try:
        compile_rows({'x':[0,0]},{'q':[0,1]})
    except ValueError:
        pass
    else:
        raise ValueError('collision missed')
    with tempfile.TemporaryDirectory(dir=WORK) as folder:
        for key in ('c48856a91','da47be344'):
            text=adapt(key,git('cat-file','blob',key).decode())[0]
            src=center(text)
            print(key,test(Path(folder)/'decoder.obl',src),flush=True)

if __name__=='__main__':
    controls()
