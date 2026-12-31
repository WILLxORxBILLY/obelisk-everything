"""Run with a directory containing the six primary files named in sha256.txt."""
import hashlib,re,sys,pathlib,subprocess,tarfile,collections
P=pathlib.Path
folder=P(sys.argv[1])
def digest(b):
    return hashlib.sha256(b).hexdigest()
def load(num,name):
    with tarfile.open(folder/(num+'.src'))as f:
        return f.extractfile(next(p for p in f if p.name.lstrip('./')==name)).read()
for line in P('sha256.txt').read_text().splitlines():
    h,name=line.split()
    assert digest((folder/name).read_bytes())==h
print('all six source/PDF digests verified')
A=load('45513','anc/Audit.txt').decode()
names=set()
for h,name in re.findall(r'^([0-9a-f]{64})  (\S+)(?: +\(index.*)?$',A,re.M):
    if name.endswith('.zst'):continue
    b=load('45513','anc/'+name)
    assert h==digest(b)
    if '/' in name or not name.endswith('.lean'):continue
    s=b.decode()
    assert not re.search(r'\b(sorry|admit|native_decide|sorryAx|implemented_by|run_tac)\b|^\s*(?:private )?(axiom|opaque|unsafe|elab|macro|extern)\b|^#(eval|exit)',s,re.M)
    names.add(name)
assert len(names)==82
def named(s):
    return re.findall(r'^#print axioms (\S+)',s,re.M)
decls=[v for n in sorted(names)for v in named(load('45513','anc/'+n).decode())]
rows=re.findall(r"'([^']+)' (?:depends on axioms:\s*\[([^\]]*)\]|does not depend on any axioms)",A,re.S)
axioms={a.strip() for k,b in rows for a in b.split(',') if a.strip()}
assert axioms=={'propext','Classical.choice','Quot.sound'}
assert len(decls)==len(set(decls))==618 and all(any(k==v or k.endswith('.'+v)for k,b in rows)for v in decls)
print('Kesal: 82 hashed modules, 618 axiom prints matched against author logs only')
src=load('47110','main.tex').decode().splitlines()
pages=subprocess.check_output(['pdftotext',folder/'47110.pdf','-']).decode().split('\f')
assert len(pages)==1023 and not pages.pop().strip()
def write(name,t):
    if '--emit' in sys.argv:P(name).write_text(t)
    assert P(name).read_text()==t
# Scan proof environments and their direct PDF destinations in the light TeX.
proofs=['start\tend\tid\tdirect reference destinations']
stack=[]
ch=[]
for i,line in enumerate(src,1):
    if line.startswith(r'\chapter'):
        ch.append([i,line.split(r'\label')[0],collections.Counter()])
    if not ch:continue
    for m in re.finditer(r'\\begin\{(theorem|lemma|definition|proof|corollary|proposition|figure)\}',line):
        ch[-1][2][m[1]]+=1
        if m[1]=='proof':stack.append((i,line[m.end():].strip('[]')))
    if r'\end{proof}' in line:
        j,n=stack.pop()
        refs=sorted(set(re.findall(r'\\lk\{([^}]+)\}','\n'.join(src[j-1:i]))))
        proofs.append(f'{j}\t{i}\t{n}\t'+(','.join(refs) or '-'))
assert not stack and len(proofs)==1327
write('proofs.tsv','\n'.join(proofs)+'\n')
data=['chapter\tTeX start\tdefinitions\tlemmas\tpropositions\ttheorems\tcorollaries\tproofs\tfigures']
for i,title,counts in ch:
    data.append('\t'.join([title,str(i)]+[str(counts[k]) for k in 'definition lemma proposition theorem corollary proof figure'.split()]))
write('chapters.tsv','\n'.join(data)+'\n')
data=['PDF page\twords (pdftotext)\tstatement numbers']
for i,page in enumerate(pages,1):
    ids=re.findall(r'^(?:Theorem|Proposition|Definition|Example|Lemma|Remark|Corollary|Notation) ((?:[A-Z]|\d+)\.\d+\.\d+)',page,re.M)
    data.append(f'{i}\t{len(page.split())}\t'+(','.join(ids) or '-'))
write('pages.tsv','\n'.join(data)+'\n')
print('Bustillo Vazquez:',len(pages),'PDF pages,',len(ch),'chapter entries,',len(proofs)-1,'proofs indexed')
print(subprocess.run(['pdftotext','-v'],capture_output=True).stderr.decode().splitlines()[0])
