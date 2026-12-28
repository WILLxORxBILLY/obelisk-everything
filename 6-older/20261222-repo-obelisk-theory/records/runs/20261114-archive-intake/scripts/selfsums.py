import sys,os,hashlib
S=sys.argv[1]
for z,top in [('CONTINUATION_ARCHIVE_TURNS_49_62','CONTINUATION_ARCHIVE_49_62'),('THREAD_ARCHIVE','THREAD_ARCHIVE'),('INVESTIGATOR_ARCHIVE','INVESTIGATOR_ARCHIVE')]:
    base=f'{S}/x/{z}/{top}'; lines=[l for l in open(base+'/SHA256SUMS.txt').read().splitlines() if l.strip()]
    listed=set(); bad=0; missing=0
    for l in lines:
        h,p=l.split(None,1); p=p.lstrip('*').strip(); listed.add(p)
        fp=os.path.join(base,p)
        if not os.path.exists(fp): missing+=1; continue
        if hashlib.sha256(open(fp,'rb').read()).hexdigest()!=h: bad+=1
    allf={os.path.relpath(os.path.join(r,f),base) for r,_,fs in os.walk(base) for f in fs}
    print(z,'lines',len(lines),'mismatch',bad,'missing',missing,'unlisted',sorted(allf-listed))
