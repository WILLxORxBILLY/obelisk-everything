"""Validate the committed integration links, source pins and snapshot references."""
from pathlib import Path
import re, subprocess as sp
from catalog import build
from intake import git, ROOT, PINS, ORIGIN

if not (PINS/'audit.json').is_file():
    raise SystemExit('Missing evidence ledger')
build(PINS,True)
count=0
for p in [ROOT/x for x in ('README.md','START-HERE.md','AGENTS.md')]+list((ROOT/'canonical').rglob('*.md')):
    for dest in re.findall(r'\]\(([^)]+)\)',p.read_text()):
        dest,_,frag=dest.partition('#')
        if dest.startswith(ORIGIN+'/'):
            kind,c,*rest=dest[len(ORIGIN)+1:].split('/')
            if kind not in ('blob','tree') or not re.fullmatch('[a-f0-9]{40}',c):
                raise SystemExit('Unpinned '+dest)
            git('rev-parse','--verify',c+':'+'/'.join(rest) if rest else c+'^{tree}')
        elif dest.startswith('https://'):
            raise SystemExit('Check external URL '+dest)
        else:
            target=(p.parent/dest).resolve() if dest else p
            if not target.is_relative_to(ROOT):
                raise SystemExit('Outside repository '+dest)
            if not target.exists():
                git('rev-parse','--verify','HEAD:'+str(target.relative_to(ROOT)))
            if frag:
                headings=[re.sub('[^a-z0-9 -]','',x.lower()).replace(' ','-')
                          for x in re.findall(r'^#+ (.*)$',target.read_text(),re.M)]
                if frag not in headings:
                    raise SystemExit('Missing anchor '+frag)
        count+=1
print('PASS',count,'documentation links checked against files or Git objects')
