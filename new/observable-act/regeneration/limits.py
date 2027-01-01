"""External source pins, rigorous disturbance bracket, interval collapse and finite cylinder tests."""
from tape import *
from math import floor,ceil
pin='a2bbc6fd79ca59f967fa6599169d1e688ca75185'
def sources():
 items=[('Vacuum-gravitational-collapse-I-Failure-of-weak-and-strong-cosmic-censorship-in-vacuum-December-30-2026','0654982134d40ceb7b9a400249400702e1e961561de1feb6eb98efa6d8788467',[(721,729),(2521,2534),(17854,17864)]),
 ('Universal-computation-and-algorithmic-randomness-in-Newtonian-gravity-December-29-2026','4363b55f5b50d1b834f74e841ddfaebdb86be2d4507ebfdd0a862828413aa256',[(110,159),(188,212)])]
 refs={}
 for name,sha,lines in items:
  path='preprints/'+name+'/build/main.tex'
  if os.getenv('MATH'):
   b=subprocess.check_output(['git','-C',os.environ['MATH'],'show',pin+':'+path])
   assert hashlib.sha256(b).hexdigest()==sha
   if name.startswith('Vacuum'):assert r'\Phi(z)=\tfrac43|z|^4-\tfrac13|z|^{16}' in b.decode()
   else:assert r'\sum_{p:\,U^R(p)=w}2^{-|p|}' in b.decode()
   print('source checked',sha)
  refs[path]=dict(pin=pin,sha256=sha,ranges=lines)
 return refs
def f(x):return (4*x**4-x**16)/3
def df(x):return 16*(x**3-x**15)/3
def proof():
 a,b=F(981,1000),F(982,1000)
 assert f(F(0))==df(F(0))==df(F(1))==0 and f(F(1))==1
 assert df(a)>1>df(b) and 5*a**12>1
 assert f(F(1009,1000))>f(b) and f(F(1,10))+F(9,1000)<F(1,10)
 for i in range(100):
  c=(a+b)/2
  if df(c)>1:a=c
  else:b=c
 unit=10**22
 def interval(lo,hi):
  return [floor(lo*unit),ceil(hi*unit)]
 lo,hi=interval(f(a)-b,f(b)-a)
 assert F(86,10000)<F(lo,unit)<F(hi,unit)<F(87,10000)
 return dict(scale=unit,critical=interval(a,b),threshold=[lo,hi])
def kick(e):
 # Interval enclosure with outward rounding, x in [0,1] until first low landing.
 unit=10**18;a=b=F(1);trace=[]
 while b>F(1,10):
  assert a>F(1,10)
  assert 0<=a<=b<=1 and len(trace)<100000
  lo=floor((f(a)-e)*unit);hi=ceil((f(b)-e)*unit)
  trace.append([lo,hi])
  a,b=F(lo,unit),F(hi,unit)
 assert max(abs(a),abs(b))<=F(1,10) and f(max(abs(a),abs(b)))<e
 return dict(error=str(e),scale=unit,steps=len(trace),enclosures=trace)
def prefix():
 # A finite prefix-free machine. Read exactly one program, then wait its assigned delay.
 M={'0':('a',2),'100':('b',5),'101':('a',11),'1100':('b',37),'11101':('c',57)}
 trials=[]
 for t in [0,2,5,10,11,37,56,57]:
  counts=Counter()
  for u in it.product('01',repeat=10):
   matches=[w for p,(w,n) in M.items() if ''.join(u).startswith(p) and n<=t]
   assert len(matches)<=1
   counts.update(matches)
  assert all(F(counts[w],1024)==sum(F(1,2**len(p)) for p,(v,n) in M.items() if v==w and n<=t) for w in 'abc')
  trials.append([t,dict(counts),str(F(sum(counts.values()),1024))])
 assert trials[-1][-1]=='27/32'
 return dict(programs=M,trials=trials)
if __name__=='__main__':
 r=sources();b=proof();c=[kick(e) for e in [F('0.00864'),F('0.0087'),F('0.009')]]
 save('limits.json',dict(bounds=b,kicks=c,cylinders=prefix(),sources=r))
 print(b,[(v['error'],v['steps']) for v in c])
