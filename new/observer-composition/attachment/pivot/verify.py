"""Report 48. Standalone Python 3.10+ replay. No files, dependencies or sample input."""
from collections import Counter, defaultdict
from itertools import combinations, permutations, product

if not __debug__:
    raise RuntimeError('Assertions required')

ROWS = (22, 41, 73, 134, 97, 146, 148, 104)
LETTERS = dict(zip('ABCDXY', [(0,2),(1,2),(0,3),(1,3),(3,2),(2,3)]))
WORDS = {
    'H': ('XBAXADXAYABYBAYA', 'YADXYABXDYXCYXDYABXDAYCBXC'),
    'Z': ('ADYCXBYCXABXAYBXCYD', 'XAXAYDXDCXYBAYDXYXBYBAYDY'),
    'U': ('YBYBAYXDAXABXAYAY', 'DXBAYAXYXBCXYXDYABXDXAXAY')
}
WALK = 'XBDXAYB'
LOOPS = {
    ('A',0,0):'DCXACXD', ('A',0,1):'CXACX', ('A',0,2):'CXACX',
    ('X',0,0):'DYCYBXBACYAYBXBYCYD', ('X',2,2):'AYDYAXABDYBYAXAYDYA'
}

def bit(x,i):
    return (x >> i) & 1

def B(x,y):
    return sum(bit(x,i) * (r & y).bit_count() for i,r in enumerate(ROWS)) & 1

def roster(bank):
    return ((1,2,4,8) if bank == 'E' else (14,13,11,7)) + (16,32,64,128)

def turn(s,i,j):
    z = list(s)
    if B(s[i],s[j]):
        z[j] ^= s[i]
    return tuple(z)

def orbit(n):
    states = [roster(n)]
    for s in states:
        for a in LETTERS.values():
            q = turn(s,*a)
            if q not in states:
                states.append(q)
    assert len(states)==54
    return states

def matrix(s,t):
    return tuple(sum(B(x,y) << i for i,y in enumerate(t)) for x in s)

def color(s):
    return tuple(0 if not B(s[0],x) else 1 if not B(s[1],x) else 2 for x in s[2:4])

def alternating(M):
    return all(bit(row,j)==bit(M[j],i) and (i!=j or not bit(row,i))
               for i,row in enumerate(M) for j in range(len(M)))

def invertible(M):
    rows = {}
    for x in M:
        while x and x.bit_length() in rows:
            x ^= rows[x.bit_length()]
        if not x:
            return False
        rows[x.bit_length()] = x
    return True

def mix_and_post(M,i,j):
    # First update column j by column i only on hits. Then perform the row operation.
    if not bit(M[i],j):
        return M,M
    K = tuple(x ^ (bit(x,i) << j) for x in M)
    N = list(K)
    N[j] ^= K[i]
    return K,tuple(N)

def mixed_inverse(K):
    diag = [j for j,r in enumerate(K) if bit(r,j)]
    if not diag:
        assert alternating(K)
        return K,set()
    j, = diag
    M = tuple((r & ~(1<<j)) | ((i!=j and bit(K[j],i)) << j)
              for i,r in enumerate(K))
    assert alternating(M)
    u = sum(bit(x^y,j) << i for i,(x,y) in enumerate(zip(M,K)))
    return M,{(i,j) for i,v in enumerate(M) if v==u}

def recover(M,N):
    D = tuple(x^y for x,y in zip(M,N))
    support = sum((d!=0)<<k for k,d in enumerate(D))
    if support==0:
        return {(i,j) for i,j in permutations(range(len(M)),2)
                if not bit(M[i],j) or M[i]==1<<j}
    out = set()
    for j,d in enumerate(D):
        if d^(1<<j)==support and all(k==j or x in (0,1<<j) for k,x in enumerate(D)):
            out.update((i,j) for i,x in enumerate(M) if x==support)
    return out

def small():
    checked = actions = 0
    for n in range(2,6):
        edges = list(combinations(range(n),2))
        for z in range(1<<len(edges)):
            M = [0]*n
            for k,(i,j) in enumerate(edges):
                M[i] |= bit(z,k)<<j
                M[j] |= bit(z,k)<<i
            M = tuple(M)
            groups = defaultdict(set)
            for i,j in permutations(range(n),2):
                K,N = mix_and_post(M,i,j)
                m,sol = mixed_inverse(K)
                assert m==M and sol=={(a,j) for a,x in enumerate(M)
                                     if x==M[i] and bit(x,j)}
                groups[N].add((i,j))
                actions += 1
            assert all(recover(M,N)==rows for N,rows in groups.items())
            checked += 1
    assert checked==1098 and actions==21300
    print('Arbitrary alternating tables n=2..5',checked,'ordered attempts',actions)

def harmonious(M,labels):
    edges = set()
    for i,x in enumerate(labels):
        if x==0:
            return False
        for j in range(i):
            if bit(M[i],j):
                a,b = sorted((x,labels[j]))
                if a==b or (a,b) in edges:
                    return False
                edges.add((a,b))
    return True

def colors_min(M):
    # Canonical first-appearance order accounts for all permutations of code names.
    for m in range(1,9):
        if m*(m-1)<sum(x.bit_count() for x in M):
            continue
        def exists(labels):
            if len(labels)==len(M):
                return True
            for a in range(1,min(m,1+max(labels,default=0))+1):
                trial = labels+[a]
                if harmonious(M,trial) and exists(trial):
                    return True
            return False
        if exists([]):
            return m
    raise AssertionError('no coloring')

def confirm_masks(M):
    answers = set()
    for mask in range(256):
        codes = [x & mask for x in M]
        # Independent signed histogram difference, including idle.
        records = {None}
        directed = 0
        for i,r in enumerate(M):
            for j in range(8):
                if bit(r,j):
                    directed += 1
                    records.add((codes[j],codes[i]^codes[j]) if codes[i] else None)
        feasible = len(records)==directed+1
        assert feasible==harmonious(M,codes)
        if feasible:
            answers.add(mask)
    return answers

def test_bank(n,S):
    sizes = Counter()
    menu = Counter()
    h = Counter()
    widths = Counter()
    fixed = set(range(256))
    failures = Counter()
    for s in S:
        M = matrix(s,s)
        assert invertible(M) and alternating(M)
        h[colors_min(M)] += 1
        available = confirm_masks(M)
        widths[min(x.bit_count() for x in available)] += 1
        fixed &= available
        all_counts = {}
        groups = defaultdict(set)
        for i,j in permutations(range(8),2):
            t = turn(s,i,j)
            K,N = mix_and_post(M,i,j)
            assert K==matrix(s,t) and N==matrix(t,t)
            groups[N].add((i,j))
            assert mixed_inverse(K)==(M,{(i,j)} if t!=s else set())
            size = M[i].bit_count() if t!=s else 0
            sizes[size] += 1
            if (i,j) in LETTERS.values():
                menu[size] += 1
                if size:
                    assert size>=3
            C = tuple((x^y).bit_count() for x,y in zip(M,N))
            # Clipped local counts recover the entire difference graph.
            clip = tuple(min(2,z) for z in C)
            if any(clip):
                centers = [k for k,v in enumerate(clip) if v==2]
                edges = [(i,j) for i,j in combinations(range(8),2)
                         if clip[i] and clip[j] and
                         (not centers or i in centers or j in centers)]
                assert edges==[(i,j)for i,j in combinations(range(8),2) if bit(M[i]^N[i],j)]
            all_counts[i,j] = C
        assert all(recover(M,N)==pairs for N,pairs in groups.items())
        # Binary maps of the local change count, normalized so count zero gives 0.
        for mask in range(32):
            vals = (0,) + tuple(bit(mask,i) for i in range(5))
            views = {p:tuple(vals[x] for x in t)for p,t in all_counts.items()}
            mult = Counter(views.values())
            failures[mask] += sum(mult[views[p]]>1 for p in LETTERS.values() if any(all_counts[p]))
    assert sizes == ({0:1428,4:672,3:504,5:380,2:40} if n=='E' else
                    {0:1092,5:820,4:480,6:408,3:192,2:32})
    assert sum(menu.values())==324 and menu[0]==108
    assert failures[1]==min(failures.values())==(64 if n=='E' else 0)
    assert h==({7:30,8:24} if n=='E' else {8:54})
    assert widths==({4:52,6:2} if n=='E' else {4:44,5:8,6:2})
    assert min(x.bit_count() for x in confirm_masks(matrix(S[0],S[0])))==6
    uniform = sorted(''.join(str(i) for i in range(8) if bit(mask,i))
                     for mask in fixed if mask.bit_count()<=6)
    assert uniform==['012345','012346','012357','012367','014567']
    print(n,'degree histogram (0 misses), full',sorted(sizes.items()),'menu',sorted(menu.items()))
    print(n,'single-bit local count rule, best failures per 216 menu hits',failures[1])
    print(n,'harmonious minima',sorted(h.items()),'literal widths',sorted(widths.items()),'uniform',uniform)

def dynamic(S):
    return {a:bytes(S.index(turn(s,*pair)) for s in S).ljust(256)
            for a,pair in LETTERS.items()}

START = bytes(range(54))

def action(w):
    p = START
    for a in w:
        p = p.translate(T[a])
    return p

def positive(w,start):
    k = start
    for a in w:
        nxt = T[a][k]
        if k==nxt:
            return False
        k = nxt
    return True

def shortest(goal,actual,w):
    # A shorter all-hit route would split into two paths of bounded length.
    def ball(center,radius):
        reached = shell = {center}
        for _ in range(radius):
            nxt = {z for t in T.values() for q in shell
                   if t[q[actual]]!=q[actual] and (z:=q.translate(t)) not in reached}
            reached = reached | nxt
            shell = nxt
        return reached
    assert action(w)==action(goal) and positive(w,actual)
    r = (len(w)-1)//2
    L = ball(START,r)
    R = ball(action(goal),len(w)-r-1)
    assert L.isdisjoint(R)
    print('minimum',len(w),w,'at row',actual,'disjoint balls',len(L),len(R))

def dictionary(S):
    K = {}
    for (letter,x,y),w in LOOPS.items():
        shortest(letter,next(i for i,s in enumerate(S) if color(s)==(x,y)),w)
        for p,q in product(range(2),repeat=2):
            new = {a:next(b for b,(u,v) in LETTERS.items()
                   if (u,v)==(i^(p if i<2 else q),j^q))
                   for a,(i,j) in LETTERS.items()}
            tx,ty = tuple(z^p if z<2 else z for z in ((y,x) if q else (x,y)))
            K.setdefault((new[letter],tx,ty),''.join(new[c] for c in w))
    assert len(K)==18
    histogram = Counter()
    for i,s in enumerate(S):
        for a,t in T.items():
            key = (a,*color(s))
            assert (key in K)==(i==t[i])
            z = K.get(key,a)
            assert action(z)==action(a) and positive(z,i)
            histogram[len(z)] += 1
    assert histogram=={1:216,5:48,7:24,19:36}
    print('all logical one-letter costs',sorted(histogram.items()))
    return K

def compile_word(w,start,K,S):
    result = ''
    active = start
    for a in w:
        before = action(result)
        result += K.get((a,*color(S[active])),a)
        assert action(result)==before.translate(T[a])
        active = T[a][active]
    assert action(result)==action(w) and positive(result,start) and len(result)<=19*len(w)
    return result

def reading(s,n):
    f = lambda i,j:B(s[i],s[j])
    if color(s)==(0,0):
        return 'invalid'
    h,l = ((f(3,6),f(2,5)^f(3,5)) if n=='E' else
           (f(1,3)^f(3,5),1^f(0,3)^f(1,2)^f(2,6)))
    return h*(1-2*l)

def diagnostic(n,S,target):
    weight = bytes(sum(r.bit_count() for r in matrix(s,s))//2%4 for s in S).ljust(256)
    d = [reading(s,n) for s in S]
    assert Counter(d)=={-1:16,0:16,1:16,'invalid':6}
    def good(rows):
        dec = {}
        return all(dec.setdefault(r,y)==y for r,y in zip(zip(*rows),d))
    # Relax the test by removing the six invalid inputs altogether.
    def dark_allowed(rows):
        dec = {}
        return all(dec.setdefault(r,y)==y for r,y in zip(zip(*rows),d) if y!='invalid')
    counts = Counter()
    def walk(w,p,rows):
        if len(w)<7:
            counts[len(w)] += 1
            assert not good(rows)
            if dark_allowed(rows):
                counts[-1] += 1
            for a,t in T.items():
                if t[p[target]]!=p[target]:
                    nxt = p.translate(t)
                    walk(w+a,nxt,rows+[nxt.translate(weight)])
        elif good(rows):
            counts[7] += 1
    walk('',START,[weight[:54]])
    assert counts[-1]==0 and counts[7]==2
    assert positive(WALK,target)
    assert good([action(WALK[:j]).translate(weight) for j in range(len(WALK)+1)])
    print(n,'all-hit diagnostic words at depths 0..6', [counts[k]for k in range(7)],
          'valid length 7',counts[7],'shorter if invalid excluded',counts[-1])
    fwd = WORDS['U'][1]+WALK
    tape = fwd+fwd[::-1]
    assert reading(S[target],n)==1
    assert positive(tape,0) and action(tape)==START
    s = S[0]
    degrees = []
    for a in tape:
        M = matrix(s,s)
        s = turn(s,*LETTERS[a])
        N = matrix(s,s)
        assert recover(M,N)=={LETTERS[a]}
        degrees.append(M[LETTERS[a][0]].bit_count())
    assert s==S[0]
    print(n,'64 forced hits, actor degrees',sorted(Counter(degrees).items()))

def counterexample(n):
    # An extra true hit and an intended miss have isomorphic snapshots on each cut.
    prefix,pair = ('AB',(6,2)) if n=='E' else ('ABXCXBYX',(5,3))
    w = 'ABXCXBYXDYAYDXCXYXA'
    assert w.startswith(prefix)
    s = roster(n)
    for a in prefix:
        s = turn(s,*LETTERS[a])
    assert turn(s,*LETTERS[w[len(prefix)]])==s
    other = turn(s,*pair)
    M,N = matrix(s,s),matrix(other,other)
    assert M!=N
    p = next(p for p in permutations(range(8))
             if all(bit(M[i],j)==bit(N[p[i]],p[j]) for i,j in combinations(range(8),2)))
    print(n,'anonymous miss vs hit at',1+len(prefix),pair,'relabel',p)
    # Extend by transforming every suffix request, verifying isomorphism throughout.
    for a in w[len(prefix)+1:]:
        i,j = LETTERS[a]
        s = turn(s,i,j)
        other = turn(other,p[i],p[j])
        assert matrix(s,s)==matrix(tuple(other[t] for t in p),tuple(other[t] for t in p))

if __name__=='__main__':
    small()
    E,U = orbit('E'),orbit('U')
    T = dynamic(E)
    assert T==dynamic(U)
    assert all(action(a+a)==START for a in LETTERS)
    for n,S in [('E',E),('U',U)]:
        test_bank(n,S)
        diagnostic(n,S,action(WORDS['U'][1])[0])
        counterexample(n)
    K = dictionary(E)
    for name,(word,witness) in WORDS.items():
        shortest(word,0,witness)
        for i in range(54):
            compile_word(word,i,K,E)
    print('Verified all 162 launch-specific macro rewrites.')
