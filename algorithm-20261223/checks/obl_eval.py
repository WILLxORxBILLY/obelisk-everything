"""Evaluate the record's own .obl programs that use only the core words (Dec 24, mine). The files are read as text and
parsed; nothing from the collection is executed. Semantics, from obl-complete-edition/Blueprint.md section 03 and
DICTIONARY.md: other = pointwise XOR, change = pointwise AND, covers(W,q) = equal W rows never have different q,
force(W,w,q) = the set of q values on the fibre W = w; in a port model every expression is observed through its comparison profile Mx: {} infeasible, {v} forced v, {0,1} free; the 3-argument force asks
for either singleton. A program is supported if every call word is in CORE; others are counted and skipped.
Usage: python3 -I obl_eval.py [root ...]"""
import re, os, sys, hashlib, collections
CORE={'other','change','covers','force'}
def split_args(s):
    out=[]; depth=0; cur=''
    for ch in s:
        if ch in '([': depth+=1
        if ch in ')]': depth-=1
        if ch==',' and depth==0: out.append(cur.strip()); cur=''
        else: cur+=ch
    if cur.strip(): out.append(cur.strip())
    return out
class Prog:
    def __init__(self,text):
        self.text=text; self.env={}; self.N=None
    def ev(self,e):
        e=e.strip()
        if e.startswith('[') and e.endswith(']'):
            items=split_args(e[1:-1])
            if all(re.fullmatch(r'-?\d+',x) for x in items): return ('col',[int(x) for x in items])
            return ('list',[self.ev(x) for x in items])
        if re.fullmatch(r'-?\d+',e): return ('num',int(e))
        if re.fullmatch(r'"[^"]*"',e): return ('str',e[1:-1])
        m=re.fullmatch(r'(\w+)\((.*)\)',e,re.S)
        if m:
            f,args=m.group(1),[self.ev(a) for a in split_args(m.group(2))]
            if f=='turn':
                a,x=args; M=getattr(self,'M',None)
                if M is None: raise KeyError('word:turn-without-compare')
                n=len(M); Bv=sum(a[1][i]&x[1][j] for i in range(n) for j in range(n) if M[i][j])%2
                return ('col',[xi^(ai&Bv) for xi,ai in zip(x[1],a[1])])
            if f in ('other','change'):
                a,b=args; assert a[0]=='col' and b[0]=='col'
                return ('col',[(x^y) if f=='other' else (x&y) for x,y in zip(a[1],b[1])])
            raise KeyError('word:'+f)
        if e in self.env: return self.env[e]
        raise KeyError('name:'+e)
    def obs(self,v):
        # in a port model an expression is observed through its comparison profile Mx (Blueprint section 03)
        M=getattr(self,'M',None)
        if M is None or v[0]!='col': return v
        n=len(M); return ('col',[sum(M[i][j]&v[1][j] for j in range(n))%2 for i in range(n)])
    def rec(self,v):
        v=self.obs(v) if v[0]=='col' else ('list',[self.obs(c) for c in v[1]]) if v[0]=='list' else v
        if v[0]=='col': return [(x,) for x in v[1]]
        if v[0]=='list': return [tuple(c[1][i] for c in v[1]) for i in range(len(v[1][0][1]))]
        raise ValueError
    def covers(self,W,q):
        Wr=self.rec(W); qr=self.rec(q); first={}
        for j,w in enumerate(Wr):
            if w in first and qr[first[w]]!=qr[j]: return False
            first.setdefault(w,j)
        return True
    def force(self,W,w,q):
        Wr=self.rec(W); qr=self.rec(q)
        key=(w[1],) if w[0]=='num' else tuple(x[1] for x in w[1]) if w[0]=='list' else tuple(w[1]) if w[0]=='col' else None
        vals={qr[i][0] if len(qr[i])==1 else qr[i] for i in range(len(Wr)) if Wr[i]==key}
        if not vals: return 'infeasible'
        if len(vals)==1: return list(vals)[0]
        return 'free'
    def run(self):
        results=[]
        lines=self.text.split('\n'); i=0; buf=''
        stmts=[]
        for line in lines:
            line=line.split('//')[0].split('#')[0].rstrip()
            if not line.strip(): continue
            buf+=(' ' if buf else '')+line.strip()
            if buf.count('(')+buf.count('[')+buf.count('{')==buf.count(')')+buf.count(']')+buf.count('}'):
                stmts.append(buf); buf=''
        for s in stmts:
            m=re.match(r'model\s+\w+\s*\{(.*)\}',s)
            if m:
                body=m.group(1)
                mp=re.search(r'port\s*\[([^\]]*)\]',body)
                if mp:
                    ports=split_args(mp.group(1)); self.N=len(ports)
                    mm=re.search(r'compare\s*=\s*(\[\[.*\]\])',body)
                    self.M=eval(mm.group(1)) if mm else None
                    for k,nm in enumerate(ports): self.env[nm]=('col',[int(i==k) for i in range(self.N)])
                    if re.search(r'\bcase\b',body): raise KeyError('word:port-and-case')
                    continue
                mc=re.search(r'case\s*\[([^\]]*)\]',body)
                if not mc: raise KeyError('word:model-without-case')
                self.N=len(split_args(mc.group(1))); continue
            m=re.fullmatch(r'read\s+(\w+)\s*=\s*(.*)',s)
            if m: self.env[m.group(1)]=self.ev(m.group(2)); continue
            m=re.fullmatch(r'(\w+)\s*=\s*(.*)',s)
            if m and not s.startswith(('prove','refute')): self.env[m.group(1)]=self.ev(m.group(2)); continue
            m=re.fullmatch(r'(prove|refute)\s+(covers|force)\((.*)\)',s)
            if m:
                kind,word,args=m.group(1),m.group(2),[self.ev(a) for a in split_args(m.group(3))]
                if word=='covers': val=self.covers(args[0],args[1])
                else:
                    st=self.force(args[0],args[1],args[2])
                    if len(args)==4:
                        want=args[3][1]; val=(st==want)
                    else: val=st in (0,1)
                results.append((kind,word,val,(kind=='prove')==val,s[:120])); continue
            raise KeyError('stmt:'+s[:40])
        return results
roots=sys.argv[1:] or ['1-obl-language','3-studies']
_REPO=os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
if not sys.argv[1:]: os.chdir(_REPO)          # read the collection from the repo root, wherever this runs
seen=set(); stats=collections.Counter(); skipped=collections.Counter(); bad=[]
for root in roots:
    for r,_,fs in os.walk(root):
        if 'NOT-AUTHORITATIVE' in r: continue
        for f in sorted(fs):
            if not f.endswith('.obl'): continue
            p=os.path.join(r,f); t=open(p,errors='ignore').read(); h=hashlib.sha256(t.encode()).hexdigest()
            if h in seen: continue
            seen.add(h)
            try: res=Prog(t).run()
            except KeyError as e: skipped[str(e).split(':')[0].strip("'")+':'+str(e).split(':')[1].strip("'")]+=1; stats['files skipped']+=1; continue
            except Exception as e: skipped['error:'+type(e).__name__]+=1; stats['files skipped']+=1; continue
            if not res: stats['files with no judgment']+=1; continue
            stats['files evaluated']+=1
            for kind,word,val,ok,s in res:
                stats['judgments']+=1; stats['as stated' if ok else 'NOT as stated']+=1
                if not ok: bad.append((p,s))
print("unique .obl files:",len(seen)); print(dict(stats))
print("skipped, by first unsupported word:",skipped.most_common(15))
print("judgments that do not hold under the core semantics:",len(bad))
for p,s in bad[:30]: print("  ",p,"|",s)
