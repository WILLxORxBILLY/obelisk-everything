"""Control for obl_eval2.py (Dec 25): flip every prove/refute and count flipped judgments still accepted (must be 0);
corrupt one bit of the first 0/1 read literal per file and count files where some judgment then fails."""
import os, sys, re, hashlib, random, collections
sys.argv=[sys.argv[0]]
exec(open(os.path.join(os.path.dirname(os.path.abspath(__file__)),'obl_eval2.py')).read().split("if __name__=='__main__'")[0])
_REPO=os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
os.chdir(_REPO)
random.seed(3); seen=set(); flipped=collections.Counter(); accepted=collections.Counter(); corrupted=changed=0
for root in ('1-obl-language','3-studies'):
    for r,_,fs in os.walk(root):
        if 'NOT-AUTHORITATIVE' in r: continue
        for f in sorted(fs):
            if not f.endswith('.obl'): continue
            t=open(os.path.join(r,f),errors='ignore').read(); h=hashlib.sha256(t.encode()).hexdigest()
            if h in seen: continue
            seen.add(h)
            try: base=Prog(t).run()
            except Exception: continue
            if not any(x[2] is not None for x in base): continue
            t2=re.sub(r'\b(prove|refute)\b',lambda m:'refute' if m.group(1)=='prove' else 'prove',t)
            try: res=Prog(t2).run()
            except Exception: continue
            for w,k,ok,info in res:
                if ok is None: continue
                flipped[w]+=1; accepted[w]+=bool(ok)
            m=re.search(r'read\s+\w+\s*=\s*\[([01, ]+)\]',t)
            if m:
                vals=m.group(1).split(','); k=random.randrange(len(vals)); v=vals[k].strip()
                vals[k]=' '+('1' if v=='0' else '0'); t3=t[:m.start(1)]+','.join(vals)+t[m.end(1):]
                try:
                    r3=Prog(t3).run(); corrupted+=1; changed+=any(x[2] is False for x in r3)
                except Exception: pass
print("flipped judgments by word:",dict(flipped)); print("still accepted after flipping:",dict(accepted),"total",sum(accepted.values()))
print("one-bit corruptions",corrupted,"that break some judgment:",changed)
