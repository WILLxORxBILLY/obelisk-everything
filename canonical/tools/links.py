"""Resolve relative Markdown references against the same snapshot tree, never the network."""
import collections, gzip, json, posixpath, re, sys
from pathlib import Path
from urllib.parse import unquote
from intake import git, PINS, dump, compressed
from evidence import stream

def resolve(root):
    snap=json.loads((root/'manifest.json').read_text())
    private=Path(git('rev-parse','--absolute-git-dir').decode().strip())/'obelisk-custody'/snap['cutoff_utc']
    names=collections.defaultdict(list)
    docs=collections.defaultdict(list)
    for row in gzip.open(private/'custody.tsv.gz','rt'):
        oid,mask,mode,name=row.split('\t')
        name=json.loads(name)
        if mode.startswith('100'):
            names[name].append((oid,int(mask,16)))
            if name.lower().endswith('.md'):
                docs[oid].append((name,int(mask,16)))
    links=collections.defaultdict(int)
    unresolved=set()
    for oid,data in stream(docs):
        for line,raw in enumerate(data.split(b'\n'),1):
            for j,m in enumerate(re.finditer(rb'\]\(<?([^\s)<>]+)>?\)',raw)):
                dst=re.split(rb'[#?]',m[1])[0]
                if not dst or dst.startswith(b'/') or b':' in dst:
                    continue
                rel=unquote(dst.decode(errors='replace'))
                for name,mask in docs[oid]:
                    normalized=posixpath.normpath(posixpath.join(posixpath.dirname(name),rel))
                    rest=mask
                    for target,vis in names.get(normalized,[]):
                        if vis&mask:
                            links[oid,line,j,target]|=vis&mask
                            rest&=~vis
                    if rest:
                        unresolved.add((oid,line,j))
    digest=compressed(root/'links.tsv.gz',((oid,str(line),str(j),target,hex(links[oid,line,j,target]))
        for oid,line,j,target in sorted(links)))
    result=dict(sha256=digest,cutoff=snap['cutoff_utc'],resolved_edges=len(links),
        sources=len({o for o,_,_,_ in links}),targets=len({o for _,_,_,o in links}),
        any_unresolved_context=len(unresolved),scope='Relative Markdown file references only. No entailment inferred.')
    dump(root/'links.json',result)
    print(result)

if __name__=='__main__':
    resolve(Path(sys.argv[1]) if len(sys.argv)>1 else PINS)
