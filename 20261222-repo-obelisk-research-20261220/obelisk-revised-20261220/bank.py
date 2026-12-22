import ast,json,collections,itertools,math,re,pathlib
def evaluate(e):
 if isinstance(e,ast.Name):return d[e.id]
 if isinstance(e,ast.Constant):return e.value
 if isinstance(e,ast.List):
  a=[evaluate(x)for x in e.elts]
  if type(a[0])==list:return list(zip(*a))
  return a
 assert isinstance(e,ast.Call)
 f=e.func.id
 x,y=[evaluate(a)for a in e.args]
 def B(a,b):return ((a&1)*(b>>1))^((a>>1)*(b&1))
 if f=='compare':return [B(x,v)for v in y]
 if f=='turn':return y^(x*B(x,y))
 if f=='produce':return x^y
 assert f in ('other','change')
 op=(lambda a,b:a^b) if f=='other' else (lambda a,b:a&b)
 return [op(a,b)for a,b in zip(x,y)] if type(x)==list else op(x,y)
def fibre(x,y):
 groups=collections.defaultdict(set)
 for a,b in zip(x,y):groups[a].add(b)
 return max(map(len,groups.values()))
products=[1]*4;total=0;edges=0;cnt=collections.Counter()
for item in json.load(open('../BlindSpots62/joint.json')):
 n=len(item['labels'])
 d={'A':1,'B':2}
 src=pathlib.Path('../Pass62/studies/'+str(item['study'])+'.obl').read_text()
 for line in src.splitlines():
  m=re.fullmatch(r'(?:(?:read|case) )?(\w+) = (.*)',line.strip())
  if m and m[1]!='compare':
   d[m[1]]=evaluate(ast.parse(m[2],mode='eval').body)
 pairs=re.findall(r'^\s*refute\s+covers\(\s*(\[[^]]+\]|\w+)\s*,\s*(\[[^]]+\]|\w+)\s*\)',src,re.M)
 tasks=[tuple(evaluate(ast.parse(x,mode='eval').body) for x in ab) for ab in pairs]
 assert all(len(a)==len(b)==n for a,b in tasks)
 c=[fibre(*q)for q in tasks]
 assert c==item['costs']
 graph={(i,j)for i,j in itertools.combinations(range(n),2)if any(a[i]==a[j] and b[i]!=b[j]for a,b in tasks)}
 assert graph==set(map(tuple,item['edges']))
 assert all(item['labels'][i]!=item['labels'][j]for i,j in graph)
 assert set(itertools.combinations(sorted(item['clique']),2))<=graph
 k=len(set(item['labels'])); assert k==len(set(item['clique']))==item['k']
 p=fibre(*[list(zip(*z)) for z in zip(*tasks)])
 assert p==item['need']
 products=[a*b for a,b in zip(products,[c[0],max(c),k,p])]
 cnt[k]+=1;total+=len(tasks);edges+=len(graph)
print(cnt,total,edges,products,[(k-1).bit_length()for k in products])
