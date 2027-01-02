import sys, os, re, hashlib, collections
sys.path.insert(0,'/home/user/obelisk-everything/algorithm-20261223/checks')
import obl_eval2 as E
roots=['/home/user/obelisk-everything/1-obl-language','/home/user/obelisk-everything/3-studies']
seen=set(); stats=collections.Counter(); examples=[]
for root in roots:
    for r,_,fs in os.walk(root):
        if 'NOT-AUTHORITATIVE' in r: continue
        for f in sorted(fs):
            if not f.endswith('.obl'): continue
            p=os.path.join(r,f); t=open(p,errors='ignore').read(); h=hashlib.sha256(t.encode()).hexdigest()
            if h in seen or ('encode' not in t and 'build' not in t): continue
            seen.add(h)
            prog=E.Prog(t)
            orig_encode,orig_build=prog.encode,prog.build
            calls=[]
            def enc(V,f_,w,k,_o=orig_encode,_c=calls):
                v=_o(V,f_,w,k)
                if v and k>0:
                    try: _c.append(('encode',k,_o(V,f_,w,k-1)))
                    except E.Skip: _c.append(('encode',k,'budget'))
                return v
            def bld(V,T,k,_o=orig_build,_c=calls):
                v=_o(V,T,k)
                if v and k>0:
                    try: _c.append(('build',k,_o(V,T,k-1)))
                    except E.Skip: _c.append(('build',k,'budget'))
                return v
            prog.encode=enc; prog.build=bld
            try: res=prog.run()
            except Exception as e: continue
            for word,k,lower in calls:
                stats[(word,'k is least' if lower is False else 'k - 1 also passes' if lower is True else 'k - 1 over budget')]+=1
                if lower is True and len(examples)<5: examples.append((p.split('obelisk-everything/')[1],word,k))
            for word,kind,ok,info in res:
                if word in ('encode','build') and ok is not None: stats[(word,kind,'holds' if ok else 'fails')]+=1
for k,v in sorted(stats.items()): print(k,v)
print(examples)
