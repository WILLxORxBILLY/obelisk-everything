"""Settle STATUS.tsv and run_all.sh after a merge: the branch's version, plus my rows and names. Usage: settle.py 'row keys' 'Lean names' 'after which name'"""
import sys,subprocess,re
F='/home/user/obelisk-everything/framework-20261223/'; keys,lean,after=sys.argv[1].split(),sys.argv[2].split(),sys.argv[3]
th=lambda f:subprocess.run(['git','-C',F,'show','HEAD:framework-20261223/'+f],capture_output=True,text=True,check=True).stdout
rd=lambda f:open(F+f,encoding='utf8').read()
now=rd('STATUS.tsv'); mine={}
for l in now.split('\n'):
    k=l.split('\t')[0]
    if k in keys: mine.setdefault(k,[]).append(l)
base=th('STATUS.tsv').rstrip('\n').split('\n'); b={l.split('\t')[0]:l for l in base}
pick={k:([x for x in v if x!=b.get(k)] or v)[-1] for k,v in mine.items()}; assert set(pick)==set(keys),(set(keys)-set(pick))
out=[pick.pop(l.split('\t')[0],l) if l.split('\t')[0] in pick else l for l in base]+list(pick.values())
open(F+'STATUS.tsv','w',encoding='utf8').write('\n'.join(out)+'\n')
cur=rd('tools/run_all.sh')
def merge(m):
    """both sides changed one list: keep theirs, and put each name of mine that they lack after the name that stands before it in mine"""
    a,b=m.group(1),m.group(2); have=set(re.findall(r'[\w/]+',a)); prev=None
    for w in re.findall(r'[\w/]+',b):
        if w not in have and any(__import__('os').path.exists(F+'checks/'+w+e) for e in('.lean','.py')) and prev:
            a=re.sub(r'(?<![\w/])'+re.escape(prev)+r'(?![\w/])',prev+' '+w,a,count=1); have.add(w); print('kept my name',w)
        if w in have: prev=w
    return a
r=re.sub(r'<<<<<<< [^\n]*\n(.*?)=======\n(.*?)>>>>>>> [^\n]*\n',merge,cur,flags=re.S)
add=[x for x in lean if not re.search(r'(?<![\w/])'+x+r'(?![\w])',r)]
if add: m=re.search(r'(?<![\w/])'+after+r'(?![\w])',r); r=r[:m.end()]+''.join(' '+x for x in add)+r[m.end():]
open(F+'tools/run_all.sh','w',encoding='utf8').write(r); print('rows',keys,'added names',add)
