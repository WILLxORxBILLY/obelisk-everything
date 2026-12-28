"""Control for obl_eval.py (Dec 24): flip every prove/refute in every evaluated file and count how many flipped judgments
the evaluator still accepts (must be none). Also corrupt one bit of the first read literal of each file and count files
whose judgments change, to show the judgments depend on the data."""
import os, sys, re, hashlib, random
sys.argv=[sys.argv[0]]
src=open(os.path.join(os.path.dirname(os.path.abspath(__file__)),'obl_eval.py')).read().split("roots=sys.argv[1:]")[0]
exec(src)
_REPO=os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
os.chdir(_REPO)
random.seed(2); seen=set(); flipped=accepted=files=changed=corrupted=0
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
            if not base: continue
            files+=1
            t2=re.sub(r'\b(prove|refute)\b',lambda m:'refute' if m.group(1)=='prove' else 'prove',t)
            res=Prog(t2).run(); flipped+=len(res); accepted+=sum(1 for x in res if x[3])
            m=re.search(r'read\s+\w+\s*=\s*\[([0-9, ]+)\]',t)
            if m:
                vals=m.group(1).split(','); k=random.randrange(len(vals)); v=vals[k].strip()
                if v in ('0','1'):
                    vals[k]=' '+('1' if v=='0' else '0'); t3=t[:m.start(1)]+','.join(vals)+t[m.end(1):]
                    try:
                        r3=Prog(t3).run(); corrupted+=1; changed+= any(not x[3] for x in r3)
                    except Exception: pass
print("files",files,"| flipped judgments",flipped,"still accepted:",accepted,"| one-bit corruptions",corrupted,"that break some judgment:",changed)
