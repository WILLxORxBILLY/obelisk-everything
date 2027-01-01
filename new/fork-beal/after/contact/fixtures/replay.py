"""Pinned historical inputs -> generated D7 battery -> exact replay and polarity controls."""
from collections import Counter
from functools import reduce
from fractions import Fraction
from hashlib import sha256
from itertools import product, combinations_with_replacement
from operator import xor
from pathlib import Path
import json, sys, subprocess, tempfile

assert __debug__
HERE = Path(__file__).resolve().parent
REPO, BIN = [str(Path(x).resolve()) for x in sys.argv[1:3]]
WRITE = sys.argv[3:] == ['--write']
ORIGIN = '2b239121e8c720454ac3caf33610ecc093173ab5'
PAPER = '560c721dd4dfafa05f01aecf28b5fd124dedafd0'
pins, runs = {}, {}

def source(rev, suffix):
    directory = 'relational-origin' if rev == ORIGIN else 'paper-frontier'
    key = rev + ':new/' + directory + '/' + suffix
    raw = subprocess.check_output(['git', '-C', REPO, 'show', key])
    pins[key] = sha256(raw).hexdigest()
    return raw.decode()

def check_file(name, body):
    file = HERE / name
    if WRITE:
        file.write_bytes(body.encode())
    assert file.read_bytes() == body.encode(), name

def execute(name, text):
    with tempfile.TemporaryDirectory() as temp:
        file = Path(temp) / name
        def invoke(op, code, expected):
            file.write_text(code)
            run = subprocess.run([BIN, op, file], capture_output=True)
            assert run.returncode == expected, (name, run.stderr[:400], run.stdout[:400])
            out = json.loads(run.stdout)['payload']
            assert out['input']['source_sha256'] == sha256(code.encode()).hexdigest()
            return out['result']
        info = invoke('check', text, 0)
        res = invoke('run', text, 0)
        assert res['all_satisfied']
        control = []
        for line in text.splitlines():
            control.append(line)
            if line.startswith(('prove ', 'refute ')):
                mode, claim = line.split(' ', 1)
                control.append(('prove ' if mode == 'refute' else 'refute ') + claim)
        rev = invoke('run', '\n'.join(control) + '\n', 2)
        size = len(res['judgments'])
        assert size and rev['values'] == res['values']
        assert [q['satisfied'] for q in rev['judgments']] == [True,False]*size
        counts = dict(sha256=sha256(text.encode()).hexdigest(), proofs=size, reversals=size,
                      maxExpandedPaid=max(info['paid_change_costs'].values()),
                      **{k:text.count(k+'(') for k in ('turn','other','compare','change')})
        runs[name] = counts
        print(name, json.dumps(counts, sort_keys=True))
        return res['values'], info['paid_change_costs']

pool = json.loads(source(PAPER, '12/source.json'))['banks']
walk = json.loads(source(PAPER, '07-walk/six.json'))
for path in ['10/core.py','08/orders.py','07-walk/pairfold.py','12/Joint.md','12/Source.md','12/Plant.md']:
    source(PAPER,path)
for path in ['REPORT-59.md','REPORT-61.md','next/live.py']:
    source(ORIGIN,path)

def span(xs):
    s = {0}
    for v in xs:
        s |= {u^v for u in s}
    return s

def gram(row, u, v):
    return sum((g & v).bit_count() for i,g in enumerate(row) if u>>i&1) % 2

G = {}
ports = {}
for n in (6,8):
    key = f'Actual{n}.obl'
    text = source(ORIGIN, 'next/'+key)
    execute(key,text)
    header = text.splitlines()
    names = header[1].split('[')[1].split(']')[0].split(',')
    matrix = json.loads(header[2].split('=')[1])
    G[n] = [sum(b<<j for j,b in enumerate(row[3:3+n])) for row in matrix[3:3+n]]
    assert len(span(G[n])) == 1<<n
    E = [1<<i for i in range(n)]
    roster = [7,3,1] + E + [14,13,11,7] + E[4:] + E
    assert matrix == [[gram(G[n],u,v) for u in roster] for v in roster]
    for name, point in zip(names,roster,strict=True):
        # Only use the actual installed ports needed below. The v_i test axes are omitted.
        if name[0] in 'eu' or name == 'left' or (name=='aux' and n==8):
            ports[f'g{n}'+name] = (n,point)

def vec(xs):
    return '[' + ','.join(map(str,xs)) + ']'

M = [[gram(G[n],a,b) if n==k else 0 for k,b in ports.values()] for n,a in ports.values()]
lines = ['model Twin {', ' port '+vec(ports), ' compare = '+vec(map(vec,M)), '}']
profiles, scalars, reads = dict(ports), {}, {}
def put(expr, name=None, read=False):
    dest = name or f'w{len(lines)}'
    lines.append(('read ' if read else '')+dest+' = '+expr)
    return dest

def op(kind,left,right,name=None):
    n,u = profiles[left]
    k,v = profiles[right]
    assert n==k
    p = put(f'{kind}({left},{right})',name)
    if kind=='compare':
        scalars[p] = gram(G[n],u,v)
    else:
        assert kind in ['other','turn']
        profiles[p] = n,v^(u if kind=='other' or gram(G[n],u,v) else 0)
    return p

def plus(*xs):
    return reduce(lambda x,y: op('other',x,y),xs)

def diff(v,y):
    return plus(op('turn',v,y),y)

def bit(v,y):
    return op('compare',v,y)

def col(name,refs):
    reads[name] = [scalars[z] for z in refs]
    return put(vec(refs),name,True)

def force(key, antecedent, target, answer):
    lines.append(f'prove force({key},{antecedent},{target},{answer})')

def marks(n,x,y,t,h):
    B = lambda u,v: gram(G[n],u,v)
    def mat(c,d):
        return ''.join(str(B(u,v)) for u in [x,y] for v in [c,d])
    a,b = x^y,x^y^h
    def table(points):
        examples, keep = {}, {}
        for c,d in product(sorted(points),repeat=2):
            if not B(c,d) or len(span([x,y,c,d]))!=16:
                continue
            s = mat(c,d)
            examples.setdefault(s,[x,y,c,d])
            if c^d==b:
                keep.setdefault(s,[]).append([c,d])
        return examples,keep
    local, fixed = table(span([x,y,h,t]))
    arbitrary, allfixed = table(range(1<<n))
    assert len(arbitrary)==16 and len(local)==10
    assert set(fixed)=={'0101','1010'} and len(allfixed)==4
    assert all((s in local)==(int(s[0])*int(s[3])==int(s[1])*int(s[2])) for s in arbitrary)
    assert mat(y,y^b)=='1001'
    return dict(local=local,ambient=arbitrary,localFixed=fixed,
                ambientFixedCount={k:len(v) for k,v in allfixed.items()})

banks, votes = {}, {}
for n in (6,8):
    bank = banks[str(n)] = {'gram':G[n]}
    votes[n] = []
    for i,F in enumerate('eu'):
        prefix = 'g'+str(n)
        tag = prefix+F
        lines.append(f'# Rank {n} resident {F.upper()}')
        V = [prefix+F+str(j) for j in range(n)]
        X = prefix+'left'
        Y = op('turn',V[5],X,tag+'Y')
        def aggregate(p):
            return plus(*(diff(v,p) for v in V))
        def value(p):
            return profiles[p][1]
        held = op('turn',V[5],prefix+'aux',tag+'Held') if n==8 else None
        def step(x,y):
            a = plus(x,y)
            t = held or aggregate(aggregate(aggregate(a)))
            u = plus(t,diff(x,diff(a,t))) if held else t
            D = [diff(v,x) for v in V]
            C = [diff(d,y) for d in D]
            fired = [diff(c,u) for c in C]
            assert sum(value(v)!=0 for v in fired)==1
            return plus(y,*fired),t,D,C
        x,y = X,Y
        cycle = [value(x),value(y)]
        for stepIndex in range(4):
            z,t,D,C = step(x,y)
            if stepIndex==2:
                # Third-step per-lane outputs are already present. Retain their sum.
                SZ = plus(*D)
            if stepIndex==0:
                Z,T = z,t
                S = plus(*D)
                vote = bit(S,plus(*C))
                votes[n].append(vote)
                check = dict(d=list(map(value,D)), c=list(map(value,C)), S=value(S), C=reduce(xor,map(value,C)),bit=scalars[vote])
                assert check==pool[str(n)]['geometry']['pools'][i]
                bank.setdefault('votes',[]).append(check)
            cycle.append(value(z))
            assert value(op('turn',plus(y,z),z))==value(y)
            x,y = y,z
        assert cycle==([7,39,55,23,7,39] if n==6 else [7,39,103,71,7,39])
        a,b = plus(X,Y),plus(Y,Z)
        h = plus(a,b)
        r = plus(T,diff(X,diff(Y,T)),diff(Y,diff(X,T)))
        f = plus(r,a)
        silent, full = [X,Y,r,h], [X,Y,f,b]
        assert value(plus(r,h))==value(plus(f,b))
        assert len(span(map(value,silent)))==16 and len(span(map(value,full)))==16
        labels = dict(cycle=cycle,t=value(T),r=value(r),h=value(h),silent=list(map(value,silent)),all=list(map(value,full)))
        if i==0:
            bank.update(labels)
            bank['patterns']=marks(n,7,39,labels['t'],labels['h'])
        else:
            assert labels.items()<=bank.items()
        def cert(row,pairs,expect):
            refs = [bit(u,v) for u,v in pairs]
            assert [scalars[v] for v in refs]==expect
            on = col(tag+row+'Yes',[refs[0]]*len(pairs))
            got = col(tag+row,refs)
            want = put(vec(expect),tag+row+'Truth',True)
            reads[want] = expect
            mismatch = put(f'other({got},{want})',tag+row+'Fault',True)
            force(on,1,mismatch,0)
        cert('Guard',[(X,Y),(Y,Z),(a,b),(X,h),(Y,h),(Z,h),(T,h),(a,Y),(X,b)], [1,1,0,0,0,0,1,1,1])
        def witness(code,L,pattern=None):
            p,q,c,d = L
            actor = plus(c,d)
            send = op('turn',actor,c)
            back = op('turn',actor,send)
            assert value(send)==value(d) and value(back)==value(c)
            cert('Contact'+code,[(p,q),(c,d),(p,c),(p,d),(q,c),(q,d),(c,send),(d,back)],
                 [1,1,*map(int,pattern or code),1,1])
        witness('0000',silent)
        witness('1111',full)
        lines.append('# Reuse the earlier vote operand S. No further resident calls for cross labels.')
        def project_away(v,p,q):
            return plus(v,diff(p,diff(q,v)),diff(q,diff(p,v)))
        K = project_away(project_away(S,X,Y),r,h)
        W5 = silent+[K]
        assert len(span(map(value,W5)))==32
        assert all(gram(G[n],value(K),value(p))==0 for p in W5)
        labels['k'],labels['S'] = value(K),value(S)
        patterns = {'reused':{},'reusedFixed':{}}
        def register(code,c,d,group='reused'):
            L = [X,Y,c,d]
            witness(code+('' if group=='reused' else 'Fixed'),L,code)
            assert len(span(map(value,L)))==16
            patterns[group][code]=list(map(value,L))
        for code in sorted(bank['patterns']['ambient']):
            if code in ('0000','1111'):
                patterns['reused'][code]=labels['silent' if code=='0000' else 'all']
                continue
            m,u,j,v = map(int,code)
            def attach(c,w,z):
                return plus(c,*([X] if z else []),*([Y] if w else []))
            register(code,attach(r,m,j),attach(K if (m*v)^(u*j) else h,u,v))
        for head in (r,plus(Y,K)):
            tail = plus(head,b)
            for c,d in [(head,tail),(tail,head)]:
                code = ''.join(str(gram(G[n],value(p),value(q))) for p in (X,Y) for q in (c,d))
                register(code,c,d,'reusedFixed')
        assert len(patterns['reusedFixed'])==4
        lines.append('# Expose the radical from the third-step lane sums, with no new resident turns.')
        J = plus(S,SZ)
        labels['J'] = value(J)
        labels['SZ'] = value(SZ)
        dual = project_away(project_away(J,X,Y),r,h)
        labels['dual'] = value(dual)
        for key,v in zip(['P','Q','R','H','K','Dual'],silent+[K,dual],strict=True):
            op('other',v,plus(X,X),tag+'Chart'+key)
        cert('Radical',[(K,J)]+[(K,p) for p in W5],[1,0,0,0,0,0])
        assert len(span(map(value,W5+[J])))==64
        B = lambda u,v: gram(G[n],u,v)
        E = [1<<j for j in range(n)]
        LV = [reduce(xor,(e*B(e,p) for e in E)) for p in labels['silent']]
        assert len(span(labels['silent']+LV))==1<<n and LV[3]==labels['J']
        labels['images'] = LV
        if i==0:
            bank.update(labels)
            bank['patterns'].update(patterns)
        else:
            assert labels.items()<=bank.items() and patterns.items()<=bank['patterns'].items()
    print('rank',n,json.dumps(labels,sort_keys=True))
    # A receipts-only extension of the native test, measured in whole aggregate calls.
    frame_data = {}
    for roster in [E,[14,13,11,7]+E[4:]]:
        D = [[v*B(v,x) for v in roster] for x in cycle[:4]]
        sums = [reduce(xor,row) for row in D]
        assert [reduce(xor,[v*B(v,p) for v in roster]) for p in labels['silent']]==LV
        linear = span(labels['silent']+sums)
        raw = span(labels['silent']+sum(D,[]))
        radical = sorted(p for p in linear if all(B(p,u)==0 for u in linear))
        assert len(linear)==(64 if n==6 else 128)
        assert radical==([0] if n==6 else [0,134])
        assert len(span(labels['silent']+sums+[LV[2]]))==1<<n
        name = 'E' if roster==E else 'U'
        if n==8:
            assert linear=={u for u in range(256) if not (u&8)}
            assert len(raw)==(128 if name=='E' else 256)
            assert (bank['votes'][int(name=='U')]['C'] in linear)==(name=='E')
        frame_data[name]=dict(lanes=D,sums=sums,radical=radical,rawRank=len(raw).bit_length()-1,
                              sumRank=len(linear).bit_length()-1)
    bank['receiptSpaces'] = frame_data

# Same returned profile for an executed-and-undone turn, a skipped turn,
# and an exact replay on an aliased installed role. History fields are external.
for n in (6,8):
    p = f'g{n}'
    x,y = p+'left',p+'eY'
    z = op('turn',p+('e4' if n==6 else 'e6'),y)
    actor = plus(y,z)
    undo = op('turn',actor,z)
    alternate = op('turn',p+('u4' if n==6 else 'u6'),p+'uY')
    back = op('turn',actor,alternate)
    assert value(undo)==value(y)==value(back) and value(z)==value(alternate)
    observed = col(p+'Observed',[bit(x,v) for v in [z,y,alternate]])
    returned = col(p+'Returned',[bit(x,v) for v in [undo,y,back]])
    assert reads[observed]==[0,1,0] and reads[returned]==[1,1,1]
    lines.extend([f'read {p}Issued = [1,0,1]',f'read {p}Original = [1,0,0]',
                  f'prove covers({observed},{p}Issued)', f'refute covers({observed},{p}Original)',
                  f'refute covers({returned},{p}Issued)'])
    force(observed,0,p+'Original','"free"')
    force(returned,1,p+'Issued','"free"')

# Directed attempted moves. Store integer path counts, leaving 4^t implicit.
def evolve(table):
    out = []
    total = sum(table.values())
    for tick in range(5):
        assert sum(table.values())==total*4**tick
        out.append([sum(w for (i,j),w in table.items() if j<=k) for k in range(5)])
        next_table = Counter()
        for (i,j),w in table.items():
            assert 0<=i<=j<6
            for u,v in ((i-1,j),(i+1,j),(i,j-1),(i,j+1)):
                p = tuple(sorted((u,v))) if 0<=u<6 and 0<=v<6 else (i,j)
                next_table[p] += w
        table = next_table
    return out

schedule = walk['row_ti']
for control in walk['six_bin_controls']:
    a,b = control['a'],control['b']
    assert control['n']==6
    for name,t in [('aligned',0),('crossed',1)]:
        raw = evolve(Counter([(a,b+t),(a+1,b+1-t)]))
        assert [[Fraction(x,2*4**i) for x in row] for i,row in enumerate(raw)] == [
            list(map(Fraction,row)) for row in control[name]]
    assert [Fraction(control['gap'][t][i]) for t,i in schedule]==list(map(Fraction,control['installed']))
assert len(walk['six_bin_controls'])==10
trades = [[(3,1,1),(2,0,1),(2,1,-1),(3,0,-1)],
          [(a,b,w) for w,seq in [(1,[0,2,0,1]),(-1,[1,0,2,0])] for a,b in enumerate(seq,1)]]
# Each term carries its original writer label, even when two units hit the same cell.
worlds = list(product([0,1], repeat=2))
terms = [(j,(s+1)//2,(5-i,5-k)) for j,trade in enumerate(trades) for i,k,s in trade]
initial = [[p for j,b,p in terms if world[j]==b] for world in worlds]
assert all(len(row)==6 for row in initial)
history = [evolve(Counter(row)) for row in initial]
taps = schedule+[[2,2]]
numbers = [[row[t][i] for row in history] for t,i in taps]
assert numbers[-1]==[3,3,4,4] and numbers[7]==[21,18,21,18]
assert all(len(set(row))<=2 for row in numbers)
assert all(row[0]==row[1] and row[2]==row[3] if t%2==0 else
           row[0]==row[2] and row[1]==row[3] for (t,i),row in zip(taps,numbers))

lines.append('# Crossed formal runs EE EU UE UU. Only each respective frame comparison leaves its bank.')
sixE = col('sixE',[votes[6][a] for a,b in worlds])
eightE = col('eightE',[votes[8][b] for a,b in worlds])
one = col('unity',[bit('g6left','g6eY')]*4)
zero = put('other(unity,unity)','blank',True)
six = put('other(unity,sixE)','sixU',True)
eight = put('other(unity,eightE)','eightU',True)
writer = [[sixE,six],[eightE,eight]]
assert reads[sixE]==[1,1,0,0] and reads[eightE]==[1,0,1,0]
# Compute every tap by summing the unit propagators of the enabled preparation cells.
# Integer addition with carry majority(a,b,c) = a xor ((a xor b) and (a xor c)).
unit = {p:evolve(Counter([p])) for p in combinations_with_replacement(range(6),2)}
memo = {}
def logic(g,a,b):
    if a==zero or b==zero:
        return (b if a==zero else a) if g=='other' else zero
    if a==b:
        return zero if g=='other' else a
    if g=='change' and one in (a,b):
        return b if a==one else a
    signature = g,*sorted([a,b])
    if signature not in memo:
        memo[signature] = put(f'{g}({a},{b})',read=True)
    return memo[signature]

def add_pair(x,y):
    out = []
    c = zero
    for a,b in zip(x,y,strict=True):
        v = logic('other',a,b)
        out.append(logic('other',v,c))
        c = logic('other',a,logic('change',v,logic('other',a,c)))
    return out

paths = []
for (t,k),row in zip(taps,numbers):
    lines.append(f'# Positive path count at time {t}, cumulative right endpoint <= {k}')
    width = (6*4**t).bit_length()
    words = [[writer[j][b] if unit[p][t][k]>>i&1 else zero for i in range(width)] for j,b,p in terms]
    while len(words)>1:
        words = [add_pair(*words[j:j+2]) if j+1<len(words) else words[j] for j in range(0,len(words),2)]
    paths.append(words[0])
    for i,v in enumerate(words[0]):
        reads[v] = [(x>>i)&1 for x in row]
even, odd = paths[-1][2],paths[7][2]
lines += [f'prove covers({even},{six})',f'prove covers({odd},{eight})',
          f'refute covers({even},{eight})',f'refute covers({odd},{six})']
for b in [0,1]:
    force(even,b,six,b)
    force(odd,b,eight,1-b)
    force(even,b,eight,'"free"')
    force(odd,b,six,'"free"')
body = '\n'.join(lines)+'\n'
check_file('Bridge.obl',body)
values, paid = execute('Bridge.obl',body)
for key,(n,v) in profiles.items():
    if key not in ports:
        assert values[key]['answers']==[gram(G[n],v,p) if n==m else 0 for m,p in ports.values()], key
for key,expected in {**scalars,**reads}.items():
    assert values[key]==expected,key
for word,expected in zip(paths,numbers,strict=True):
    assert [sum(values[v][k]<<i for i,v in enumerate(word)) for k in range(4)]==expected
pairfold = dict(worlds=worlds, terms=terms, initial=initial, taps=taps, counts=numbers,
                wires=paths, expandedPaid=[[paid[v] for v in row] for row in paths],
                even=[even,paid[even]], odd=[odd,paid[odd]])
print('PairFold',len(schedule),'installed and age-two extra tap',numbers[-1],numbers[7], pairfold['even'],pairfold['odd'])
check_file('data.json',json.dumps(dict(banks=banks,pairfold=pairfold,native=runs,sources=pins),sort_keys=True,indent=2)+'\n')
print('all checks passed')
