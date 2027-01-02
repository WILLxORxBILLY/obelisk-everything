import re,sys,random,subprocess,os,shutil,concurrent.futures as cf
C='/tmp/claude-0/s/503938981348/scratchpad/work/helpers/stage/'; D='/tmp/claude-0/s/503938981348/scratchpad/work/helpers/mut/'; shutil.rmtree(D,ignore_errors=True); os.makedirs(D)
F='SignBitScan TwiceTurnScan NoDirectionScan OrderScan MadeScan GrowScan ReadingScan TwoWitnessScan TieScan LeftScan ChangeScan AskScan AskerScan BornScan TwoCopyScan HelperScan'.split()
SW=[('^','|'),('&','|'),('==','!='),('%2','%3'),(' not ',' '),('-1','+1')]
random.seed(int(sys.argv[1])); jobs=[]
for f in F:
    s=open(C+f+'.py').read(); sites=[(m.start(),a,b) for a,b in SW for m in re.finditer(re.escape(a),s)]
    # leave comments, prints and docstrings alone
    code=[]
    for i,a,b in sites:
        ln=s[s.rfind('\n',0,i)+1:s.find('\n',i)]
        if ln.strip().startswith(('#','print','"""','say(')) or '"""' in ln or i<s.find('import'): continue
        code.append((i,a,b))
    for j,(i,a,b) in enumerate(random.sample(code,min(4,len(code)))):
        p=f'{D}{f}_{j}.py'; open(p,'w').write(s[:i]+b+s[i+len(a):]); jobs.append((f,s[:i].count('\n')+1,a,b,p))
def run(j):
    try: r=subprocess.run(['timeout','40',sys.executable,'-I',j[4]],capture_output=True,text=True); return j,(r.returncode or int(r.stdout!=open(C+j[0]+'.log').read())),('ALL PASS' in r.stdout)
    except Exception as e: return j,-1,False
with cf.ThreadPoolExecutor(6) as ex: R=list(ex.map(run,jobs))
caught=[r for r in R if r[1]!=0]; surv=[r for r in R if r[1]==0]
print(len(R),'mutants, caught',len(caught)); 
for (f,l,a,b,p),rc,ap in surv: print('SURVIVED',f,'line',l,repr(a),'->',repr(b),'ALL PASS' if ap else 'prints a failure but exits 0','|',open(C+f+'.py').read().split('\n')[l-1].strip()[:150])
