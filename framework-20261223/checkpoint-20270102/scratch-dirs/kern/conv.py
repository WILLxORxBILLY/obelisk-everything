import re,subprocess,sys,os
S='/tmp/claude-0/s/264500764425/scratchpad'; LEAN=S+'/lean/lean-4.15.0-linux/bin/lean'
CK='/home/user/obelisk-everything/framework-20261223/checks'
def blocks(lines):
    out=[];i=0
    while i<len(lines):
        if lines[i].startswith('#eval'):
            j=i+1
            while j<len(lines) and lines[j].strip() and lines[j][0] in ' \t)]': j+=1
            out.append((i,j)); i=j
        else: i+=1
    return out
def run(path,timeout=1500):
    p=subprocess.run([LEAN,path],cwd=os.path.dirname(path),capture_output=True,text=True,timeout=timeout)
    return p.returncode,p.stdout+p.stderr
name=sys.argv[1]
src=open(f'{CK}/{name}.lean').read().split('\n')
bl=blocks(src)
# 1. capture values
cap=list(src)
for k,(i,j) in reversed(list(enumerate(bl))): cap.insert(i,f'#eval "@@{k}"')
open(f'{S}/kern/{name}_cap.lean','w').write('\n'.join(cap))
rc,out=run(f'{S}/kern/{name}_cap.lean')
vals={};cur=None;buf=[]
for l in out.split('\n'):
    m=re.fullmatch(r'"@@(\d+)"',l.strip())
    if m:
        if cur is not None: vals[cur]='\n'.join(buf).strip()
        cur=int(m.group(1));buf=[];continue
    if re.match(r'^\S+\.lean:\d+:\d+: ',l) or l.startswith('note:'): cur_skip=True; continue
    buf.append(l)
if cur is not None: vals[cur]='\n'.join(buf).strip()
def body(i,j):
    first=src[i][len('#eval'):]
    return '\n'.join([first]+src[i+1:j])
todo={k for k in range(len(bl)) if k in vals and vals[k] and not re.search(r'\d\.\d',vals[k])}
skipped={k:'float or empty value' for k in range(len(bl)) if k not in todo}
while True:
    outl=[];thm_line={}
    ins={j:k for k,(i,j) in enumerate(bl)}
    for n,l in enumerate(src+['']):
        if n in ins and ins[n] in todo:
            k=ins[n]; i,j=bl[k]
            t=f'theorem {name.lower()}_eval_{k} :\n  ({body(i,j)}\n  ) = ({vals[k]}) := by decide +kernel'
            thm_line[k]=(len(outl)+1,len(outl)+1+t.count('\n'))
            outl+=t.split('\n')
        if n<len(src): outl.append(l)
    path=f'{S}/kern/{name}Kernel.lean'; open(path,'w').write('\n'.join(outl))
    try: rc,out=run(path)
    except subprocess.TimeoutExpired: print('TIMEOUT whole file'); break
    errs=[int(m.group(1)) for m in re.finditer(r'Kernel\.lean:(\d+):\d+: error',out)]
    bad={k for k,(a,b) in thm_line.items() for e in errs if a<=e<=b}
    if not errs: break
    if not bad: print('unmapped errors:',out[:800]); break
    for k in bad: skipped[k]='kernel could not decide: '+re.search(r'Kernel\.lean:%d:\d+: error: ([^\n]*)'%[e for e in errs if thm_line[k][0]<=e<=thm_line[k][1]][0],out).group(1)[:120]; todo.discard(k)
print(name,'evals',len(bl),'kernel theorems',len(todo),'skipped',skipped)
