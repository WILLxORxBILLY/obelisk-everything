"""Lexical discovery only. Emit line offsets and resolved edges, never free text."""
from collections import Counter, defaultdict
import gzip, json, os, re, subprocess as sp, sys
from pathlib import Path
from intake import git, compressed, dump, ROOT

out = Path(sys.argv[1])
earlier = out.name=='earlier' and (out.parent/'lineage.json').exists()
source = out.parent if earlier else out
manifest = json.loads((source/'manifest.json').read_text())
private = Path(git('rev-parse','--absolute-git-dir').decode().strip())/'obelisk-custody'/manifest['cutoff_utc']
patterns = {
    'lean': {'declaration':r'^(?:private |protected |noncomputable )*(?:theorem|lemma|example) ',
             'definition':r'^(?:private |protected |noncomputable )*(?:def|abbrev|structure|class|inductive) ',
             'import':r'^import ', 'trust-review':r'\b(?:axiom|sorry|admit|native_decide)\b'},
    'obl': {'prove':r'^prove\s','refute':r'^refute\s','model':r'^model\s'},
    'md': {'section':r'^#{1,4} ', 'proof':r'^(?:#+\s*|\*\*)?(?:proof|counterexample|theorem|proposition|lemma|corollary|conjecture)\b'},
    'py': {'implementation':r'^(?:async )?(?:def|class) ', 'import':r'^(?:from|import) '},
    'rs': {'implementation':r'^\s*(?:pub )?(?:fn|struct|enum) ', 'import':r'^use '},
}
for kind, rules in patterns.items():
    patterns[kind] = {k:re.compile(v.encode(), re.M|re.I) for k,v in rules.items()}

formats = defaultdict(set)
modules = defaultdict(set)
with gzip.open(private/'custody.tsv.gz','rt') as rows:
    for row in rows:
        oid,mask,mode,name=row.split('\t')
        name=json.loads(name)
        ext=name.split('.')[-1].lower()
        if mode.startswith('100') and ext in patterns:
            formats[oid].add(ext)
            if ext=='lean':
                parts=name[:-5].split('/')
                for i in range(max(0,len(parts)-10),len(parts)):
                    modules['.'.join(parts[i:])].add(oid)

if earlier:
    from earlier import population
    formats=population(source)
    # The original historical import base need not match any tip.
    modules.clear()

proc=sp.Popen(['git','cat-file','--batch'],cwd=ROOT,env=dict(os.environ,GIT_NO_LAZY_FETCH='1'),
              stdin=sp.PIPE,stdout=sp.PIPE)
counts=Counter()
edges=set()
def records():
    for oid,fmts in sorted(formats.items()):
        proc.stdin.write((oid+'\n').encode())
        proc.stdin.flush()
        info=proc.stdout.readline().split()
        if info[1]==b'missing':
            counts['unavailable']+=1
            yield oid,'pending','missing',''
            continue
        size=int(info[2])
        if size>64_000_000:
            while size:
                n=min(size,65536)
                proc.stdout.read(n)
                size-=n
            proc.stdout.read(1)
            counts['over-limit']+=1
            yield oid,'pending','over-limit',''
            continue
        data=proc.stdout.read(size)
        if proc.stdout.read(1)!=b'\n':
            sys.exit('cat-file stream error')
        counts['scanned']+=1
        for fmt in sorted(fmts):
            counts[fmt]+=1
            yield oid,fmt,'source',str(size)
            for kind,rx in patterns[fmt].items():
                lines=[]
                offset=0
                line=1
                for hit in rx.finditer(data):
                    line+=data.count(b'\n',offset,hit.start())
                    offset=hit.start()
                    lines.append(str(line))
                if lines:
                    counts[fmt+'.'+kind]+=len(lines)
                    yield oid,fmt,kind,','.join(lines)
            if fmt=='lean':
                for match in re.finditer(rb'^import ([a-zA-Z0-9_.]+)',data,re.M):
                    targets=modules.get(match[1].decode(),set())
                    line=str(data.count(b'\n',0,match.start())+1)
                    for tgt in targets or ['unresolved']:
                        edges.add((oid,line,tgt,'candidate' if len(targets)==1 else 'ambiguous' if targets else 'external-or-missing'))
hashes={'anchors.tsv.gz':compressed(out/'anchors.tsv.gz',records()),
        'imports.tsv.gz':compressed(out/'imports.tsv.gz',sorted(edges))}
proc.stdin.close()
if proc.wait():
    sys.exit('Git stream failed')
dump(out/'census.json',dict(snapshot=manifest['cutoff_utc'],counts=counts,sha256=hashes,
                            import_candidates=len(edges),status='lexical only, pending semantic review'))
print(counts)
