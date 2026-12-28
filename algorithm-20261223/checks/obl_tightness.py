"""Is the stated k least? (Dec 28, mine.) For every `prove build(V,T,k)` and `prove encode(V,f,w,k)` in the
collection's .obl files that holds with k > 0, rerun the same search with k - 1, using obl_eval2.py's own rules.
Files are read as text; nothing from the collection runs. See SEMANTICS.md, judgment words 9 and 10."""
import sys, os, hashlib, collections
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import obl_eval2 as E
_REPO=os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
os.chdir(_REPO)
seen=set(); stats=collections.Counter(); notleast=[]
for root in ('1-obl-language','3-studies'):
    for r,_,fs in os.walk(root):
        if 'NOT-AUTHORITATIVE' in r: continue
        for f in sorted(fs):
            if not f.endswith('.obl'): continue
            p=os.path.join(r,f); t=open(p,errors='ignore').read(); h=hashlib.sha256(t.encode()).hexdigest()
            if h in seen: continue
            seen.add(h)
            if 'encode' not in t and 'build' not in t: continue
            prog=E.Prog(t); calls=[]
            def wrap(name,orig):
                def g(*a):
                    v=orig(*a); k=a[-1]
                    if v and k>0:
                        try: calls.append((name,k,orig(*a[:-1],k-1)))
                        except E.Skip: calls.append((name,k,'budget'))
                    return v
                return g
            prog.encode=wrap('encode',prog.encode); prog.build=wrap('build',prog.build)
            try: prog.run()
            except Exception: continue
            for name,k,lower in calls:
                stats[(name,'k is least' if lower is False else 'k - 1 also passes' if lower is True else 'k - 1 over budget')]+=1
                if lower is True: notleast.append((p,name,k))
for key in sorted(stats): print(key,stats[key])
print("k - 1 also passes in:",sorted(set(notleast)))
