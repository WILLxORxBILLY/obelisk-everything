import re,glob,sys,os
seen={}
for f in glob.glob('**/*.md',recursive=True):
    t=open(f,errors='ignore').read()
    for m in re.finditer(r'Billy',t):
        seg=t[m.start():m.start()+420]
        for q in re.finditer(r'["“]([^"”\n]{10,380})["”]',seg):
            if q.start()>170: break
            k=re.sub(r'\W+','',q.group(1).lower())[:50]
            if k in seen: continue
            pre=t[max(0,m.start()-60):m.start()+q.start()].replace('\n',' ')
            seen[k]=(f,pre[-150:],q.group(1))
for k,(f,p,q) in seen.items(): print('*',q,'  <<',f,'|',p[-110:])
