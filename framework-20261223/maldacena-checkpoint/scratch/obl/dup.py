# one-off: in every generated file whose columns are plain lists, list some cases twice, and separately drop one case; compare verdicts
import re,json,subprocess,random,glob,os,sys
O,D=sys.argv[1:3]; random.seed(1); tmp='<scratch>/obl/dup'; os.makedirs(tmp,exist_ok=True)
def ok(txt):
    p=f'{tmp}/{os.getpid()}.obl'; open(p,'w').write(txt); r=subprocess.run([O,'run',p],capture_output=True,text=True); return r.returncode==0,(r.stderr or r.stdout)[:160].replace('\n',' ')
kept=nj=0; files=0; dropped=0; bad=[]
for p in sorted(glob.glob(D+'/*.obl')):
    t=open(p).read(); m=re.search(r'\{ case (\d+) \}',t)
    if not m or int(m[1])>600: continue
    n=int(m[1]); assert ok(t)[0]
    def pick(idx):
        u=re.sub(r'\{ case \d+ \}','{ case %d }'%len(idx),t)
        return re.sub(r'(?m)^(read \w+ = )\[([01, ]+)\]$',lambda q:q[1]+'['+', '.join(q[2].split(', ')[i] for i in idx)+']',u)
    files+=1; nj+=len(re.findall(r'(?m)^(?:prove|refute) ',t)); r=[ok(pick(list(range(n))+[random.randrange(n) for _ in range(5)])) for _ in range(3)]
    if all(x for x,_ in r): kept+=1
    else: bad.append((os.path.basename(p),[e for x,e in r if not x][0]))
    dropped+=not ok(pick([i for i in range(n) if i!=random.randrange(n)][:n-1]))[0] if n>1 else 0
print(files,'files,',nj,'judgments. Files where every verdict stays the same with five cases listed twice (three tries each):',kept)
for b in bad: print('  changes:',*b)
print('files where some verdict changes when cases are dropped instead:',dropped)
