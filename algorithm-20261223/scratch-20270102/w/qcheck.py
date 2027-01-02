import re,sys,glob,json
sys.path.insert(0,'/tmp/claude-0/s/756915953289/scratchpad/w'); import q
doc=open('algorithm-20261223/ALGORITHM.md').read()+open('algorithm-20261223/WORKED-EXAMPLE.md').read()
norm=lambda s: re.sub(r'[\s*`]+',' ',s.replace('’',"'").replace('“','"').replace('”','"')).strip().lower()
pool=[norm(d['quote']) for d in q.D.values()]
files=glob.glob('5-conversations/20261223-drive-recovery-syntheses/*.md')+glob.glob('3-studies/*/*/*.md')+['1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md','1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md','1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md','4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Downloads/Obelisk-Full-Picture-19Dec.md','1-obl-language/20261222-repo-obelisk-obl-foundations/obl-blueprint-20261220/implementation/Source-Audit.md','3-studies/apps-and-tools/earlier/obelisk-core/Sources/Compiler.swift','deep-pass-20261222/WRITE-UP.md']+glob.glob('1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/*/text.md')+glob.glob('1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/archive/*.md')+glob.glob('/tmp/claude-0/s/756915953289/scratchpad/z/f/*/*/*.md')
big=' '.join(norm(open(f).read()) for f in files)
miss=0
for m in re.finditer(r'"([^"\n]{25,}?)"',doc):
    s=norm(m.group(1)).strip(' .')
    parts=[p.strip() for p in re.split(r'\.\.\.|…',s) if len(p.strip())>8]
    if all(any(p in x for x in pool) or p in big for p in parts): continue
    miss+=1; print('MISS:',m.group(1)[:150])
ids=sorted(set(re.findall(r'`((?:Q\d+)|(?:[A-Za-z0-9]+-[a-z0-9-]+-\d{3}))`',doc)))
bad=[i for i in ids if ('WRITE-UP-'+i if i.startswith('Q') else i) not in q.D]
print('quotes missing:',miss,'| ids:',len(ids),'| unknown ids:',bad)
