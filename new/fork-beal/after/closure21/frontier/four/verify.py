"""Replay the four-case native, finite and Lean controls from this folder."""
import csv
from decimal import Decimal, localcontext
from hashlib import sha256
from io import StringIO
import json
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory

write = '--write' in sys.argv
root = Path(__file__).resolve().parent
exe = Path(sys.argv[1]).resolve()
assert sha256(exe.read_bytes()).hexdigest() == 'b22ccb27b1bec7737ba31a36884b184b3ae9c62c18ac21b091aa79e704750606'
print('native', sha256(exe.read_bytes()).hexdigest())

def save(name, value):
    path = root / name
    if write:
        path.write_text(value)
    assert path.read_text() == value, name
    print(name, sha256(path.read_bytes()).hexdigest())

V = range(4)
X = [i >> 1 for i in V]
Y = [i & 1 for i in V]
T = [x*y for x, y in zip(X, Y)]
records = {
    'none': ('constant', [0]*4),
    'p': ('p', X),
    'q': ('q', Y),
    'xor': ('parity', [x ^ y for x, y in zip(X, Y)]),
    'pair': ('[p,q]', [2*x+y for x,y in zip(X,Y)]),
    'and': ('answer', T),
}
body = '''model Cases { case 4 }
read p = [0,0,1,1]
read q = [0,1,0,1]
read one = [1,1,1,1]
read constant = other(p,p)
read parity = other(p,q)
read answer = change(p,q)
read only00 = other(one,other(parity,answer))
read only01 = other(q,answer)
read only10 = other(p,answer)
read live0 = other(one,answer)
read live100 = other(one,only00)
'''
goals = []
def judge(name, kind, term, evidence=None, mode='prove'):
    goals.append(dict(name=name,kind=kind,source=mode+' '+term,expected=evidence))

def force(name, kind, expr, k, question, labels, col):
    rows = [i for i in V if labels[i] == k]
    yes = [i for i in rows if col[i]]
    no = [i for i in rows if not col[i]]
    if yes and no:
        expected = dict(status='free',least_true=min(yes),least_false=min(no))
        b = '"free"'
    elif rows:
        expected = dict(status='forced',least_witness=min(rows),value=bool(yes))
        b = str(int(bool(yes)))
    else:
        expected = dict(status='infeasible')
        b = '"infeasible"'
    judge(name,kind,f'force({expr},{k},{question},{b})',expected)

def indices(groups):
    names = list(dict.fromkeys(groups))
    return [names.index(g) for g in groups]

for name, (expr, R) in records.items():
    hidden = [i for i in range(3) if R[i] == R[3]]
    if hidden:
        j = hidden[0]
        judge(name,'covers',f'covers({expr},answer)',
              dict(status='collision',collision=[j,3],shared_record=R[j],
                   answers=[0,1],supplement_labels=2),'refute')
        reads = expr if name == 'pair' else '[' + expr + ']'
        judge(name,'derive',f'derive({reads},answer)',
              dict(status='collision',least_twin=[j,3]),'refute')
    else:
        judge(name,'covers',f'covers({expr},answer)',
              dict(status='determined',attained_classes=len(set(R)),
                   decoder=[[k,T[R.index(k)]] for k in sorted(set(R))]))
        reads = expr if name == 'pair' else '[' + expr + ']'
        judge(name,'derive',f'derive({reads},answer)')
    for k in sorted(set(R)):
        force(name,'attained',expr,k,'answer',R,T)
    force(name,'absent',expr,1+max(R),'answer',R,T)
    for j in range(3):
        force(name,'opposite',expr,R[3],f'only{j:02b}',R,[int(i==j) for i in V])
    # The live flag is used only to name the positive subset for endpoint checks.
    for u, absent in [(0,3),(100,0)]:
        live = [int(i != absent) for i in V]
        combined = indices(list(zip(live,R)))
        joined = '[live'+str(u)+','+expr.strip('[]')+']'
        for k in sorted(set(combined)):
            if live[combined.index(k)]:
                force(name,f'support{u}',joined,k,'answer',combined,T)
for w,k,j,ok in [(1,0,None,False),(2,0,0,True),(1,1,1,True)]:
    evidence = dict(status='encoded',panel_width=w,j_w=j) if ok else dict(
        budget=k,reason='panel_budget_below_jw',width=w)
    judge('budget','encode',f'encode([p,q],answer,{w},{k})',evidence,'prove' if ok else 'refute')

src = body + ''.join(g['source']+'\n' for g in goals)
save('Four.obl',src)
def reverse(goal):
    mode,rest = goal.split(' ',1)
    return ('prove' if mode=='refute' else 'refute') + ' ' + rest

with TemporaryDirectory() as work:
    path = Path(work)/'Four.obl'
    def execute(program, method='run', rc=0):
        path.write_text(program)
        run = subprocess.run([exe,method,path],capture_output=True)
        assert run.returncode==rc, (run.returncode,run.stderr[:250],run.stdout[:150])
        output = json.loads(run.stdout)['payload']
        assert output['input']['source_sha256']==sha256(program.encode()).hexdigest()
        return output['result']
    cost = execute(src,'check')['paid_change_costs']
    assert sum(cost.values()) == cost['answer'] == 1
    result = execute(src)
    assert result['all_satisfied'] and len(result['judgments'])==len(goals)
    for name,(expr,col) in records.items():
        if name!='pair':
            assert result['values'][expr]==col
    for g,j in zip(goals,result['judgments']):
        if g['expected'] is None:
            assert j['evidence']['status']=='derived'
        else:
            assert g['expected']==j['evidence'], (g,j)
        g.pop('expected')
        g.update(j)
    twin = body + ''.join(reverse(g['source'])+'\n' for g in goals)
    negative = execute(twin,rc=2)
    assert not negative['all_satisfied'] and negative['values']==result['values']
    assert len(negative['judgments'])==len(goals)
    for j,g in zip(negative['judgments'],goals):
        assert g['satisfied'] and not j['satisfied'] and j['evidence']==g['evidence']
        assert j['goal']==g['goal'] and j['mode']!=g['mode']
save('native.json',json.dumps(dict(values=result['values'],cost=cost,judgments=goals),
                                indent=1,sort_keys=True)+'\n')
print(len(goals),'native verdicts and equally many rejected reversals with matching evidence')
print('full Force',sum(g['kind']=='attained' for g in goals),'absent',sum(g['kind']=='absent' for g in goals),
      'pairs',sum(g['kind']=='opposite' for g in goals),'endpoint Force',sum(g['kind'].startswith('support') for g in goals))

# Independent accounting. Work directly with the two counts in each fibre.
def term(x):
    return Decimal(x)*Decimal(x).ln() if x else Decimal(0)
def summary(R,u):
    weights=[100-u,50,50,u]
    assert sum(weights)==200 and all(x>=0 for x in weights)
    cells=[(sum(weights[i] for i in V if R[i]==k and T[i]==0),
            sum(weights[i] for i in V if R[i]==k and T[i]==1)) for k in sorted(set(R))]
    ent=sum(term(a+b)-term(a)-term(b) for a,b in cells) / (200*Decimal(2).ln())
    mixed=any(a*b>0 for a,b in cells)
    if not mixed:
        assert abs(ent) < Decimal("1e-56")
        ent=Decimal(0)
    if all(a==b for a,b in cells):
        assert abs(1-ent) < Decimal("1e-56")
        ent=Decimal(1)
    assert 0<=ent<=1 and (ent>0)==mixed
    a,b=cells[R[3]]
    return weights, a, b, int(not mixed), ent

sweep=StringIO()
data=csv.writer(sweep,lineterminator='\n')
data.writerow(['record','u_pct','w00','w01','w10','w11','zero_credits_in_11_cell',
               'one_credits_in_11_cell','hidden_pairs','recover_all','recover_positive',
               'worst_fair_bits','conditional_bits_rounded_9dp'])
with localcontext() as ctx:
    ctx.prec=60
    for name,(_,R) in records.items():
        h=sum(R[i]==R[3] for i in range(3))
        for u in range(101):
            W,a,b,positive,value=summary(R,u)
            assert positive==(name in ('and','pair') or u==0 or (name=='xor' and u==100))
            data.writerow([name,u,*W,a,b,h,int(not h),positive,int(h>0),f'{value:.9f}'])
            if name=='xor' and u==49:
                print('XOR 49%',W,'selected cell',a,b,'conditional bits rounded',f'{value:.9f}')
save('sweep.csv',sweep.getvalue())
print('606 settings with conserved 200 credits, full and positive-support coverage, 0 to 1 bit')
version=subprocess.check_output(['lean','--version'],text=True).strip()
assert '611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9' in version
print(version)
proof=subprocess.check_output(['lean','-DwarningAsError=true','Four.lean'],cwd=root,text=True)
assert len(proof.strip().splitlines())==10 and 'sorry' not in proof
print(proof,end='')
print('PASS')
