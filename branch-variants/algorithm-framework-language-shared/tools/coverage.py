"""List every reading pack, what is in it, and whether a report exists yet.
usage: python3 -I coverage.py PACKS_DIR DEEP_PASS_DIR"""
import csv,glob,os,re,sys
P,D=sys.argv[1:3]
rep={os.path.basename(p)[:-3] for p in glob.glob(D+'/reports/*.md')}
a=csv.writer(open(D+'/COVERAGE.csv','w')); a.writerow(['pack','characters','source files','status'])
b=csv.writer(open(D+'/PACK-CONTENTS.csv','w')); b.writerow(['pack','source file','archive date','part'])
done=tot=dc=tc=0
for p in sorted(glob.glob(P+'/*.txt')):
    k=os.path.basename(p)[:-4]; t=open(p,encoding='utf8').read()
    h=re.findall(r'(?m)^=====FILE (.*) \| archive-date (.*) \| part (\d+/\d+)$',t)
    for f,d,q in h: b.writerow([k,f,d,q])
    ok=k in rep; a.writerow([k,len(t),len(h),'read' if ok else 'not read yet'])
    tot+=1; tc+=len(t); done+=ok; dc+=len(t)*ok
print(f'{done} of {tot} packs read, {dc/1e6:.1f} of {tc/1e6:.1f} million characters')
