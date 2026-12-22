import sys, json, re, datetime, math

class Error(ValueError): pass
class Parser:
    def __init__(self,s):
        self.s=s; self.i=0; self.root={}; self.cur=self.root
        self.defined=set(); self.sealed=set(); self.aots=set()
    def err(self): raise Error('invalid TOML at position %d'%self.i)
    def ws(self):
        while self.i<len(self.s) and self.s[self.i] in ' \t': self.i+=1
    def newline(self):
        if self.s.startswith('\r\n',self.i): self.i+=2; return True
        if self.i<len(self.s) and self.s[self.i]=='\n': self.i+=1; return True
        return False
    def comment(self):
        if self.i<len(self.s) and self.s[self.i]=='#':
            while self.i<len(self.s) and self.s[self.i] not in '\r\n':
                c=ord(self.s[self.i])
                if c<32 and c!=9 or c==127: self.err()
                self.i+=1
    def space(self):
        while True:
            self.ws(); self.comment()
            if not self.newline(): break
    def string(self,key=False):
        q=self.s[self.i]; self.i+=1
        multi=not key and self.s.startswith(q*2,self.i)
        if multi:
            self.i+=2; self.newline()
        out=[]
        while self.i<len(self.s):
            c=self.s[self.i]
            if c==q:
                n=1
                while self.i+n<len(self.s) and self.s[self.i+n]==q: n+=1
                if not multi: self.i+=1; return ''.join(out)
                if n>=3:
                    if n>5: self.err()
                    out.append(q*(n-3)); self.i+=n; return ''.join(out)
                out.append(q*n); self.i+=n; continue
            if c=='\\' and q=='"':
                self.i+=1
                if multi:
                    start=self.i; self.ws()
                    if self.newline():
                        while True:
                            self.ws()
                            if not self.newline(): break
                        continue
                    self.i=start
                if self.i>=len(self.s): self.err()
                c=self.s[self.i]; self.i+=1
                escapes={'b':'\b','t':'\t','n':'\n','f':'\f','r':'\r','"':'"','\\':'\\'}
                if c in escapes: out.append(escapes[c]); continue
                if c in 'uU':
                    n=4 if c=='u' else 8; h=self.s[self.i:self.i+n]
                    if len(h)!=n or not re.fullmatch('[0-9a-fA-F]+',h): self.err()
                    v=int(h,16)
                    if v>0x10ffff or 0xd800<=v<=0xdfff: self.err()
                    self.i+=n; out.append(chr(v)); continue
                self.err()
            if c in '\r\n':
                if not multi or not self.newline(): self.err()
                out.append('\n'); continue
            if ord(c)<32 and c!='\t' or ord(c)==127: self.err()
            out.append(c); self.i+=1
        self.err()
    def key(self):
        parts=[]
        while True:
            self.ws()
            if self.i<len(self.s) and self.s[self.i] in '\'"': k=self.string(True)
            else:
                m=re.match(r'[A-Za-z0-9_-]+',self.s[self.i:])
                if not m: self.err()
                k=m[0]; self.i+=len(k)
            parts.append(k); self.ws()
            if self.i>=len(self.s) or self.s[self.i]!='.': return parts
            self.i+=1
    def table(self,t):
        if not isinstance(t,dict) or id(t) in self.sealed: self.err()
        return t
    def assign(self,t,parts,v):
        for k in parts[:-1]:
            if k not in t: t[k]={}
            t=self.table(t[k]); self.defined.add(id(t))
        if parts[-1] in t: self.err()
        t[parts[-1]]=v
    def value(self):
        self.ws()
        if self.i>=len(self.s): self.err()
        c=self.s[self.i]
        if c in '\'"': return ('string',self.string())
        if c=='[':
            self.i+=1; a=[]; self.space()
            if self.i<len(self.s) and self.s[self.i]==']': self.i+=1; return a
            while True:
                a.append(self.value()); self.space()
                if self.i>=len(self.s): self.err()
                c=self.s[self.i]; self.i+=1
                if c==']': return a
                if c!=',': self.err()
                self.space()
                if self.i<len(self.s) and self.s[self.i]==']': self.i+=1; return a
        if c=='{':
            self.i+=1; t={}; self.ws()
            if self.i<len(self.s) and self.s[self.i]=='}': self.i+=1; self.sealed.add(id(t)); return t
            while True:
                k=self.key()
                if self.i>=len(self.s) or self.s[self.i]!='=': self.err()
                self.i+=1; self.assign(t,k,self.value()); self.ws()
                if self.i>=len(self.s): self.err()
                c=self.s[self.i]; self.i+=1
                if c=='}':
                    self.seal(t); return t
                if c!=',': self.err()
        # Datetimes may contain one space between the date and time.
        m=re.match(r'\d{4}-\d{2}-\d{2}[Tt ]\d{2}:\d{2}:\d{2}(?:\.\d+)?(?:[Zz]|[+-]\d{2}:\d{2})?',self.s[self.i:])
        if m:
            token=m[0]; self.i+=len(token)
        else:
            start=self.i
            while self.i<len(self.s) and self.s[self.i] not in ' \t\r\n,#]}': self.i+=1
            token=self.s[start:self.i]
        return self.scalar(token)
    def seal(self,t):
        if isinstance(t,dict):
            self.sealed.add(id(t))
            for v in t.values(): self.seal(v)
    def scalar(self,x):
        if x in ('true','false'): return ('bool',x)
        if re.fullmatch(r'\d{4}-\d{2}-\d{2}',x):
            datetime.date.fromisoformat(x); return ('date-local',x)
        tm=r'\d{2}:\d{2}:\d{2}(?:\.\d+)?'
        if re.fullmatch(tm,x):
            self.checktime(x); return ('time-local',x)
        m=re.fullmatch(r'(\d{4}-\d{2}-\d{2})[Tt ]('+tm+r')([Zz]|[+-]\d{2}:\d{2})?',x)
        if m:
            d,t,z=m.groups(); datetime.date.fromisoformat(d); self.checktime(t)
            if z and z not in 'Zz':
                if int(z[1:3])>23 or int(z[4:])>59: self.err()
            return ('datetime' if z else 'datetime-local',d+'T'+t+('Z' if z in ('z','Z') else (z or '')))
        digit=r'[0-9](?:_?[0-9])*'; dec=r'(?:0|[1-9](?:_?[0-9])*)'
        if re.fullmatch(r'[+-]?'+dec,x): return ('integer',str(int(x.replace('_',''))))
        for prefix,chars,base in [('0x','0-9a-fA-F',16),('0o','0-7',8),('0b','01',2)]:
            if re.fullmatch(prefix+'['+chars+'](?:_?['+chars+'])*',x): return ('integer',str(int(x.replace('_',''),base)))
        if x in ('inf','+inf','-inf','nan','+nan','-nan'): return ('float',x.lstrip('+'))
        if re.fullmatch(r'[+-]?'+dec+r'(?:\.'+digit+r'(?:[eE][+-]?'+digit+r')?|[eE][+-]?'+digit+r')',x):
            v=float(x.replace('_','')); return ('float',str(v))
        self.err()
    def checktime(self,t):
        if int(t[:2])>23 or int(t[3:5])>59 or int(t[6:8])>59: self.err()
    def parse(self):
        while True:
            self.space()
            if self.i==len(self.s): return self.root
            if self.s[self.i]=='[':
                self.i+=1; aot=self.s.startswith('[',self.i)
                if aot: self.i+=1
                parts=self.key(); end=']]' if aot else ']'
                if not self.s.startswith(end,self.i): self.err()
                self.i+=len(end); t=self.root
                for k in parts[:-1]:
                    if k not in t: t[k]={}
                    t=t[k]
                    if isinstance(t,list) and id(t) in self.aots: t=t[-1]
                    t=self.table(t)
                k=parts[-1]
                if aot:
                    if k not in t: t[k]=[]; self.aots.add(id(t[k]))
                    if not isinstance(t[k],list) or id(t[k]) not in self.aots: self.err()
                    v={}; t[k].append(v); self.cur=v; self.defined.add(id(v))
                else:
                    if k not in t: t[k]={}
                    v=self.table(t[k])
                    if id(v) in self.defined: self.err()
                    self.defined.add(id(v)); self.cur=v
            else:
                parts=self.key()
                if self.i>=len(self.s) or self.s[self.i]!='=': self.err()
                self.i+=1; self.assign(self.cur,parts,self.value())
            self.ws(); self.comment()
            if self.i<len(self.s) and not self.newline(): self.err()

def tagged(v):
    if isinstance(v,dict): return {k:tagged(x) for k,x in v.items()}
    if isinstance(v,list): return [tagged(x) for x in v]
    return {'type':v[0],'value':v[1]}

def main():
    try:
        s=sys.stdin.buffer.read().decode('utf-8')
        result=tagged(Parser(s).parse())
        print(json.dumps(result,ensure_ascii=True,allow_nan=False))
    except (ValueError,OverflowError,RecursionError) as e:
        print(str(e),file=sys.stderr); return 1
    return 0
if __name__=='__main__': sys.exit(main())
