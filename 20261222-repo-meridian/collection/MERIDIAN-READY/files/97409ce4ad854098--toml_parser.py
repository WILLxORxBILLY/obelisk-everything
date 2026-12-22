"""Standalone TOML 1.0 parser with tagged JSON stdin/stdout interface."""
import sys,re,json,datetime
class Error(ValueError): pass
class Table(dict):
 def __init__(self,kind='implicit'): super().__init__(); self.kind=kind
class AoT(list): pass
def tag(t,v): return dict(type=t,value=str(v))
class Parser:
 def __init__(self,s): self.s=s; self.i=0; self.root=Table('explicit'); self.cur=self.root
 def fail(self): raise Error('Invalid TOML at character '+str(self.i))
 def peek(self): return self.s[self.i:self.i+1]
 def ws(self):
  while self.peek() in (' ','\t'): self.i+=1
 def nl(self):
  if self.s.startswith('\r\n',self.i): self.i+=2; return True
  if self.peek()=='\n': self.i+=1; return True
  return False
 def comment(self):
  if self.peek()!='#': return
  while self.peek() and self.peek() not in ('\r','\n'):
   n=ord(self.peek())
   if n<32 and n!=9 or n==127: self.fail()
   self.i+=1
 def gap(self):
  while True:
   self.ws(); self.comment()
   if not self.nl(): break
 def string(self,key=False):
  q=self.peek(); self.i+=1; multi=not key and self.s.startswith(q*2,self.i); out=[]
  if multi: self.i+=2; self.nl()
  while self.peek():
   c=self.peek()
   if c==q:
    if not multi: self.i+=1; return ''.join(out)
    n=0
    while self.s[self.i+n:self.i+n+1]==q: n+=1
    if n>=3:
     if n>5: self.fail()
     out.append(q*(n-3)); self.i+=n; return ''.join(out)
    out.append(q*n); self.i+=n; continue
   if c in ('\r','\n'):
    if not multi or not self.nl(): self.fail()
    out.append('\n'); continue
   if ord(c)<32 and c!='\t' or ord(c)==127: self.fail()
   if q=='"' and c==chr(92):
    self.i+=1; c=self.peek()
    if multi and c in (' ','\t','\r','\n'):
     self.ws()
     if not self.nl(): self.fail()
     while True:
      self.ws()
      if not self.nl(): break
     continue
    esc={'b':'\b','t':'\t','n':'\n','f':'\f','r':'\r','"':'"',chr(92):chr(92)}
    if c in esc: out.append(esc[c]); self.i+=1; continue
    if c in ('u','U'):
     n=4 if c=='u' else 8; self.i+=1; h=self.s[self.i:self.i+n]
     if len(h)!=n or not re.fullmatch('[0-9a-fA-F]+',h): self.fail()
     v=int(h,16)
     if v>0x10ffff or 0xd800<=v<=0xdfff: self.fail()
     out.append(chr(v)); self.i+=n; continue
    self.fail()
   out.append(c); self.i+=1
  self.fail()
 def key(self):
  keys=[]
  while True:
   self.ws()
   if self.peek() in ('"',"'"): k=self.string(True)
   else:
    m=re.match('[A-Za-z0-9_-]+',self.s[self.i:])
    if not m: self.fail()
    k=m[0]; self.i+=len(k)
   keys.append(k); self.ws()
   if self.peek()!='.': return keys
   self.i+=1
 def descend(self,t,k,kind):
  if k not in t: t[k]=Table(kind)
  v=t[k]
  if isinstance(v,AoT): v=v[-1]
  if not isinstance(v,Table) or v.kind=='sealed': self.fail()
  return v
 def assign(self,t,ks,v):
  for k in ks[:-1]:
   if k in t and (isinstance(t[k],AoT) or isinstance(t[k],Table) and t[k].kind=='explicit'): self.fail()
   t=self.descend(t,k,'dotted'); t.kind='dotted'
  if ks[-1] in t: self.fail()
  t[ks[-1]]=v
 def seal(self,v):
  if isinstance(v,Table):
   v.kind='sealed'
   for x in v.values(): self.seal(x)
  elif isinstance(v,list):
   for x in v: self.seal(x)
 def value(self):
  c=self.peek()
  if c in ('"',"'"): return tag('string',self.string())
  if c=='[':
   self.i+=1; a=[]; self.gap()
   if self.peek()==']': self.i+=1; return a
   while True:
    a.append(self.value()); self.gap()
    if self.peek()==']': self.i+=1; return a
    if self.peek()!=',': self.fail()
    self.i+=1; self.gap()
    if self.peek()==']': self.i+=1; return a
  if c=='{':
   self.i+=1; t=Table(); self.ws()
   if self.peek()=='}': self.i+=1; self.seal(t); return t
   while True:
    ks=self.key()
    if self.peek()!='=': self.fail()
    self.i+=1; self.ws(); self.assign(t,ks,self.value()); self.ws()
    if self.peek()=='}': self.i+=1; self.seal(t); return t
    if self.peek()!=',': self.fail()
    self.i+=1; self.ws()
  m=re.match(r'\d{4}-\d{2}-\d{2}(?:[Tt ]\d{2}:\d{2}:\d{2}(?:\.\d+)?(?:[Zz]|[+-]\d{2}:\d{2})?)?|\d{2}:\d{2}:\d{2}(?:\.\d+)?',self.s[self.i:])
  if m:
   tok=m[0]; end=self.i+len(tok)
   if end==len(self.s) or self.s[end] in ' \t\r\n,]}#': self.i=end; return self.date(tok)
  start=self.i
  while self.peek() and self.peek() not in ' \t\r\n,]}#': self.i+=1
  t=self.s[start:self.i]
  if t in ('true','false'): return tag('bool',t)
  if re.fullmatch('[+-]?(inf|nan)',t): return tag('float','nan' if t.endswith('nan') else '-inf' if t.startswith('-') else 'inf')
  dec=r'(?:0|[1-9](?:_?[0-9])*)'; ds=r'[0-9](?:_?[0-9])*'
  if re.fullmatch('[+-]?'+dec,t): return tag('integer',int(t.replace('_','')))
  for pre,chars,base in [('0x','0-9a-fA-F',16),('0o','0-7',8),('0b','01',2)]:
   if re.fullmatch(pre+'['+chars+'](?:_?['+chars+'])*',t): return tag('integer',int(t.replace('_',''),base))
  if re.fullmatch(r'[+-]?'+dec+r'(?:\.'+ds+r'(?:[eE][+-]?'+ds+r')?|[eE][+-]?'+ds+r')',t): return tag('float',repr(float(t.replace('_',''))))
  self.fail()
 def date(self,t):
  t=t.replace('t','T').replace('z','Z').replace(' ','T')
  if len(t)==10: datetime.date.fromisoformat(t); kind='date-local'
  elif t[2]==':': datetime.time.fromisoformat(t); kind='time-local'
  else:
   datetime.datetime.fromisoformat(t); off=re.search(r'([+-])(\d\d):(\d\d)$',t)
   if off and (int(off[2])>23 or int(off[3])>59): self.fail()
   kind='datetime' if off or t.endswith('Z') else 'datetime-local'
  return tag(kind,t)
 def parse(self):
  while True:
   self.gap()
   if not self.peek(): return self.root
   if self.peek()=='[':
    self.i+=1; array=self.peek()=='['
    if array: self.i+=1
    ks=self.key(); close=']]' if array else ']'
    if not self.s.startswith(close,self.i): self.fail()
    self.i+=len(close); t=self.root
    for k in ks[:-1]: t=self.descend(t,k,'implicit')
    k=ks[-1]
    if array:
     if k not in t: t[k]=AoT()
     if not isinstance(t[k],AoT): self.fail()
     v=Table('explicit'); t[k].append(v); self.cur=v
    else:
     if k not in t: t[k]=Table()
     v=t[k]
     if not isinstance(v,Table) or v.kind!='implicit': self.fail()
     v.kind='explicit'; self.cur=v
   else:
    ks=self.key()
    if self.peek()!='=': self.fail()
    self.i+=1; self.ws(); self.assign(self.cur,ks,self.value())
   self.ws(); self.comment()
   if self.i==len(self.s): return self.root
   if not self.nl(): self.fail()
def loads(s):
 if any(0xd800<=ord(c)<=0xdfff for c in s): raise Error('Invalid Unicode')
 return Parser(s).parse()
def main():
 try:
  result=loads(sys.stdin.buffer.read().decode('utf-8'))
  print(json.dumps(result,ensure_ascii=True,separators=(',',':')))
 except (ValueError,OverflowError,RecursionError) as e:
  print(str(e),file=sys.stderr); return 1
 return 0
if __name__=='__main__': sys.exit(main())
