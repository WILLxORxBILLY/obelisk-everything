import subprocess,os,glob,concurrent.futures as cf
O=os.environ['O'];T=os.environ['T'];jobs=[]
for f in sorted(glob.glob('**/*.obl',recursive=True)):
    L=open(f).read().split('\n'); idx=[i for i,l in enumerate(L) if l.startswith(('prove ','refute '))]
    if len(idx)>40: idx=idx[::max(1,len(idx)//12)]
    for i in idx:
        M=L[:]; M[i]=('refute ' if L[i].startswith('prove') else 'prove ')+L[i].split(' ',1)[1]; p=f"{T}/{f.replace('/','_')}_{i}.obl"; jobs.append((p,'\n'.join(M),f))
def run(j):
    open(j[0],'w').write(j[1]); r=subprocess.run(['timeout','30',O,'run',j[0]],capture_output=True).returncode; os.remove(j[0]); return j,r
with cf.ThreadPoolExecutor(6) as ex: R=list(ex.map(run,jobs))
print(len(R),'flipped judgments, refused',sum(r!=0 for _,r in R)); print([j[2] for j,r in R if r==0][:5])
