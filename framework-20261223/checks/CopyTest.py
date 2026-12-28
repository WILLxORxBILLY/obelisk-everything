"""Can a judgment of .obl see a copy? Agent-written, Dec 28, 2026. Usage: python3 -I CopyTest.py OBELISK-LANG [part of parts]
Takes every .obl file of the chain and the checks that lists its cases. Repeats entries of every list of cases, and of every written-out read on
those cases, at the same places. Runs both and compares every verdict. Two ways: the first entry once more, and the whole list twice.
One word asks about the entries themselves: `perp` asks whether any two entries are alike in every kept reading. A copy must make it say yes.
Then a control: the first entry once more, but with every written-out read of it flipped, so it is not a copy. That must change some verdicts.
Exits 1 if a copy changes any other verdict, if `perp` misses a copy, or if the control changes none. Files whose lists would pass the language's limit are counted and left out."""
import sys,re,json,subprocess,tempfile,os,glob
from concurrent.futures import ThreadPoolExecutor
from collections import Counter
B=sys.argv[1]; here=os.path.dirname(os.path.abspath(__file__)); root=os.path.dirname(here)
files=sorted(glob.glob(root+'/chain-obl/*.obl')+glob.glob(here+'/obl/*.obl')+glob.glob(here+'/ellis/obl/**/*.obl',recursive=True)+glob.glob(here+'/turok/obl/*.obl'))
part,parts=(int(sys.argv[2]),int(sys.argv[3])) if len(sys.argv)>3 else (0,1)
def items(s):
    out=[];d=0;cur=''
    for ch in s:
        if ch in '([': d+=1
        if ch in ')]': d-=1
        if ch==',' and d==0: out.append(cur.strip());cur=''
        else: cur+=ch
    return out+[cur.strip()] if cur.strip() else out
LIST=re.compile(r'^(\s*(?:case|read)\b(?:\s+\w+\s*=)?\s*)\[(.*)\](\s*(?:#.*)?)$')
def change(text,how):
    n=0;out=[]
    # a case that is only a name (nothing defines it) may be listed once; the language refuses it twice, so its copy gets a new name
    known=set(re.findall(r'^\s*(\w+)\s*=',text,re.M))|set(re.findall(r'\w+',' '.join(re.findall(r'^\s*port\s*\[(.*?)\]',text,re.M|re.S))))
    def copy(line,x): return x+'_copy' if line.lstrip().startswith('case') and re.fullmatch(r'[A-Za-z_]\w*',x) and x not in known else x
    for l in text.split('\n'):
        m=LIST.match(l)
        if m and not l.lstrip().startswith('#'):
            L=items(m.group(2)); C=[copy(l,x) for x in L]; L=L+([{'0':'1','1':'0'}.get(x,x) for x in C[:1]] if how=='control' else C[:1] if how=='first' else C); l=m.group(1)+'['+', '.join(L)+']'+m.group(3); n+=1
        out.append(l)
    return '\n'.join(out),n
def run(text):
    with tempfile.NamedTemporaryFile('w',suffix='.obl',delete=False) as f: f.write(text)
    try:
        r=subprocess.run([B,'run',f.name],capture_output=True,text=True,timeout=50)
    except subprocess.TimeoutExpired: return ('timeout',)
    finally: os.unlink(f.name)
    try: J=json.loads(r.stdout)['result']['judgments']
    except Exception: return ('error',(r.stdout+r.stderr)[:160])
    return [(j['head'],j['mode'],j['satisfied'],j['verdict'],(j.get('evidence') or {}).get('status') if isinstance(j.get('evidence'),dict) else None) for j in J]
def one(f):
    t=open(f,encoding='utf8').read(); base=None; res=[]
    for how in('first','twice','control'):
        u,n=change(t,how)
        if not n: return f,None
        base=base or run(t)
        if isinstance(base,tuple): return f,'unrun'
        res.append((how,base,run(u)))
    return f,res
seen=Counter();same=Counter();bad=[];moved=0;perp=[0,0];left=Counter();why=Counter()
with ThreadPoolExecutor(4) as ex:
    for f,res in ex.map(one,files[part::parts]):
        if res is None: left['no written list of cases']+=1; continue
        if res=='unrun': left['the file itself is not for obelisk-lang run']+=1; continue
        for how,a,b in res:
            if isinstance(a,tuple) or isinstance(b,tuple):
                w=b if isinstance(b,tuple) else a; left[how+': '+w[0]]+=1; why[(how,re.sub(r'\d+','N',w[1] if len(w)>1 else '')[:110])]+=1; continue
            seen[how]+=1
            if how=='control': moved+=sum(x!=y for x,y in zip(a,b)); continue
            if len(a)!=len(b): bad.append((os.path.basename(f),how,'length')); continue
            for x,y in zip(a,b):
                if x[0]=='perp':   # proved = no two entries alike; with a copy it must be refuted
                    perp[0]+=1; perp[1]+=x[3]!=y[3]
                    if y[3]!='refuted': bad.append((os.path.basename(f),how,'perp missed the copy'))
                elif x==y: same[(how,x[0])]+=1
                else: bad.append((os.path.basename(f),how,x,y))
for how in('first','twice'): print(how,'files',seen[how],'verdicts unchanged',sum(v for (h,_),v in same.items() if h==how),dict(sorted((k,v) for (h,k),v in same.items() if h==how)))
print('changed by a copy',len(bad),bad[:4]); print('perp: judgments',perp[0],'all report the copy; verdict moved in',perp[1]); print('control, not a copy: files',seen['control'],'verdicts changed',moved); print('left out',dict(left))
if '-v' in sys.argv: [print(v,k) for k,v in why.most_common(8)]
sys.exit(1 if bad or not moved else 0)
