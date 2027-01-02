import sys, re, json, datetime
class Error(ValueError): pass
class Table(dict):
 def __init__(self, state='implicit'):
  super().__init__(); self.state=state
class AOT(list): pass
class Scalar:
 def __init__(self,t,v): self.t,self.v=t,v
class Parser:
 def __init__(self,s):
  if '\r' in s.replace('\r\n',''): raise Error('bare CR')
  self.s=s.replace('\r\n','\n'); self.i=0; self.root=Table('explicit'); self.cur=self.root
 def peek(self): return self.s[self.i:self.i+1]
 def fail(self): raise Error('invalid TOML at '+str(self.i))
 def h(self):
  while self.peek() and self.peek() in ' \t': self.i+=1
 def comment(self):
  if self.peek()=='#':
   while self.peek() and self.peek()!='\n':
    c=ord(self.peek())
    if (c<32 and c!=9) or c==127: self.fail()
    self.i+=1
 def ws(self):
  while True:
   self.h(); self.comment()
   if self.peek()!='\n': return
   self.i+=1
 def string(self,key=False):
  q=self.peek(); multi=self.s.startswith(q*3,self.i)
  if key and multi: self.fail()
  self.i+=3 if multi else 1
  if multi and self.peek()=='\n': self.i+=1
  out=[]
  while self.peek():
   c=self.peek()
   if c==q:
    if not multi: self.i+=1; return ''.join(out)
    j=self.i
    while self.s[j:j+1]==q: j+=1
    n=j-self.i
    if n>=3:
     if n>5: self.fail()
     out.append(q*(n-3)); self.i=j; return ''.join(out)
    out.append(q*n); self.i=j; continue
   if c=='\n' and not multi: self.fail()
   if (ord(c)<32 and c not in '\t\n') or ord(c)==127: self.fail()
   if c==chr(92) and q=='"':
    self.i+=1
    if multi:
     j=self.i
     while self.s[j:j+1] and self.s[j] in ' \t': j+=1
     if self.s[j:j+1]=='\n':
      self.i=j+1
      while self.peek() and self.peek() in ' \t\n': self.i+=1
      continue
    c=self.peek(); escapes={'b':'\b','t':'\t','n':'\n','f':'\f','r':'\r','"':'"',chr(92):chr(92)}
    if c in escapes: out.append(escapes[c]); self.i+=1; continue
    if c in ('u','U'):
     n=4 if c=='u' else 8; digits=self.s[self.i+1:self.i+n+1]
     if len(digits)!=n or not re.fullmatch('[0-9a-fA-F]+',digits): self.fail()
     v=int(digits,16)
     if v>0x10ffff or 0xd800<=v<=0xdfff: self.fail()
     out.append(chr(v)); self.i+=n+1; continue
    self.fail()
   out.append(c); self.i+=1
  self.fail()
 def key(self):
  parts=[]
  while True:
   self.h()
   if self.peek() in ('"',"'"): parts.append(self.string(True))
   else:
    m=re.match('[A-Za-z0-9_-]+',self.s[self.i:])
    if not m: self.fail()
    parts.append(m[0]); self.i+=len(m[0])
   self.h()
   if self.peek()!='.': return parts
   self.i+=1
 def assign(self,t,keys,v):
  for k in keys[:-1]:
   if k not in t: t[k]=Table('dotted')
   t=t[k]
   if not isinstance(t,Table) or t.state=='sealed': self.fail()
  if keys[-1] in t: self.fail()
  t[keys[-1]]=v
 def header(self):
  array=self.s.startswith('[[',self.i); self.i+=2 if array else 1
  keys=self.key(); close=']]' if array else ']'
  if not self.s.startswith(close,self.i): self.fail()
  self.i+=len(close); t=self.root
  for k in keys[:-1]:
   if k not in t: t[k]=Table()
   t=t[k]
   if isinstance(t,AOT): t=t[-1]
   if not isinstance(t,Table) or t.state=='sealed': self.fail()
  k=keys[-1]
  if array:
   if k not in t: t[k]=AOT()
   if not isinstance(t[k],AOT): self.fail()
   child=Table('explicit'); t[k].append(child)
  else:
   if k not in t: t[k]=Table()
   child=t[k]
   if not isinstance(child,Table) or child.state!='implicit': self.fail()
   child.state='explicit'
  self.cur=child
 def seal(self,t):
  t.state='sealed'
  for v in t.values():
   if isinstance(v,Table): self.seal(v)
 def value(self):
  c=self.peek()
  if c in ('"',"'"): return Scalar('string',self.string())
  if c=='[':
   self.i+=1; a=[]; self.ws()
   if self.peek()==']': self.i+=1; return a
   while True:
    a.append(self.value()); self.ws()
    if self.peek()==']': self.i+=1; return a
    if self.peek()!=',': self.fail()
    self.i+=1; self.ws()
    if self.peek()==']': self.i+=1; return a
  if c=='{':
   self.i+=1; t=Table('inline'); self.h()
   if self.peek()!='}':
    while True:
     keys=self.key()
     if self.peek()!='=': self.fail()
     self.i+=1; self.h(); self.assign(t,keys,self.value()); self.h()
     if self.peek()=='}': break
     if self.peek()!=',': self.fail()
     self.i+=1; self.h()
   self.i+=1; self.seal(t); return t
  start=self.i
  while self.peek() and self.peek() not in ' \t\n#,]}': self.i+=1
  if re.fullmatch('[0-9]{4}-[0-9]{2}-[0-9]{2}',self.s[start:self.i]) and self.peek()==' ' and re.match('[0-9]{2}:',self.s[self.i+1:]):
   self.i+=1
   while self.peek() and self.peek() not in ' \t\n#,]}': self.i+=1
  return self.atom(self.s[start:self.i])
 def atom(self,s):
  if s in ('true','false'): return Scalar('bool',s)
  m=re.fullmatch(r'([0-9]{4})-([0-9]{2})-([0-9]{2})(?:[Tt ]([0-9]{2}):([0-9]{2}):([0-9]{2})(\.[0-9]+)?([Zz]|[+-][0-9]{2}:[0-9]{2})?)?',s)
  if m:
   y,mo,d,h,mi,se,f,z=m.groups(); datetime.date(int(y),int(mo),int(d))
   if h is None: return Scalar('date-local',s)
   datetime.time(int(h),int(mi),int(se))
   text=y+'-'+mo+'-'+d+'T'+h+':'+mi+':'+se+(f or '')
   if z:
    if z.lower()=='z': z='Z'
    elif int(z[1:3])>23 or int(z[4:])>59: self.fail()
    return Scalar('datetime',text+z)
   return Scalar('datetime-local',text)
  m=re.fullmatch(r'([0-9]{2}):([0-9]{2}):([0-9]{2})(\.[0-9]+)?',s)
  if m:
   datetime.time(*map(int,m.groups()[:3])); return Scalar('time-local',s)
  dec=r'(?:0|[1-9](?:_?[0-9])*)'; dig=r'[0-9](?:_?[0-9])*'
  if re.fullmatch('[+-]?'+dec,s): return Scalar('integer',str(int(s.replace('_',''))))
  for pre,digits,base in [('0x','[0-9a-fA-F]',16),('0o','[0-7]',8),('0b','[01]',2)]:
   if re.fullmatch(pre+digits+'(?:_?'+digits+')*',s): return Scalar('integer',str(int(s.replace('_',''),base)))
  if s in ('inf','+inf','-inf','nan','+nan','-nan'): return Scalar('float',s.lstrip('+'))
  if re.fullmatch('[+-]?'+dec+r'(?:\.'+dig+'(?:[eE][+-]?'+dig+')?|[eE][+-]?'+dig+')',s): return Scalar('float',str(float(s.replace('_',''))))
  self.fail()
 def parse(self):
  self.ws()
  while self.peek():
   if self.peek()=='[': self.header()
   else:
    keys=self.key()
    if self.peek()!='=': self.fail()
    self.i+=1; self.h(); self.assign(self.cur,keys,self.value())
   self.h(); self.comment()
   if self.peek() and self.peek()!='\n': self.fail()
   self.ws()
  return self.root

def tagged(v):
 if isinstance(v,Scalar): return {'type':v.t,'value':v.v}
 if isinstance(v,dict): return {k:tagged(x) for k,x in v.items()}
 return [tagged(x) for x in v]
def loads(s): return tagged(Parser(s).parse())
def main():
 try:
  result=loads(sys.stdin.buffer.read().decode('utf-8'))
  output=json.dumps(result,ensure_ascii=True,separators=(',',':'))
 except (ValueError,OverflowError,RecursionError) as e:
  print(str(e),file=sys.stderr); return 1
 print(output); return 0
if __name__=='__main__': sys.exit(main())
