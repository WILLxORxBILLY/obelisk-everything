"""Refresh the counts that ALGORITHM.md states about my own checks (Dec 26, mine). Run after quote_check.py (and, when
its numbers are wanted, quote_check.py --full) and after any change to lean/Chain.lean. It edits only ALGORITHM.md,
and only those counts: the quote-check list in the header and the theorem counts in section 1.19.
Usage: python3 -I refresh_counts.py"""
import os, re, ast
HERE=os.path.dirname(os.path.abspath(__file__)); DOC=os.path.join(os.path.dirname(HERE),'ALGORITHM.md')
d=open(DOC,encoding='utf-8').read()
st=ast.literal_eval(open(os.path.join(HERE,'quote_check.log'),encoding='utf-8').readline())
g=lambda k: st.get(k,0)
s0=d.index('**Quote checks.**'); s1=d.index('With `--full`',s0); seg=d[s0:s1]
for pat,val in ((r'On Dec \d+ all \d+ quotes were found',None),
                (r'- \d+ in the cited file',g('found in cited file')),
                (r'- \d+ in a file the same section cites',g('found in a file the section cites')),
                (r'- \d+ in a copy of a cited file',g('found elsewhere: a copy with a cited file name')),
                (r'- \d+ in a Drive zip',g('in a Drive zip member; the cited zip is not checked out')),
                (r'- \d+ checked by hand',g('checked by hand (source unreadable here)'))):
    if val is None: seg=re.sub(r'all \d+ quotes were found',f"all {st['quotes']} quotes were found",seg)
    else: seg=re.sub(pat,lambda m: re.sub(r'\d+',str(val),m.group(0),count=1),seg)
d=d[:s0]+seg+d[s1:]
full=os.path.join(HERE,'quote_check_full.log')
if os.path.exists(full):
    fu=ast.literal_eval([l for l in open(full,encoding='utf-8') if l.startswith('{')][0]); f=lambda k: fu.get(k,0)
    d=re.sub(r"Then \d+ quotes are found in the cited file itself, \d+ in a file the section cites, \d+ in a same-named copy, and only \d+ need the hand check",
             f"Then {f('found in cited file')} quotes are found in the cited file itself, {f('found in a file the section cites')} in a file the section cites, {f('found elsewhere: a copy with a cited file name')} in a same-named copy, and only {f('checked by hand (source unreadable here)')} need the hand check",d)
lean=open(os.path.join(HERE,'lean','Chain.lean'),encoding='utf-8').read()
decl=len(re.findall(r'^\s*theorem\s+',lean,re.M))
printed={x.split('.')[-1] for x in re.findall(r'#print axioms ObeliskChain\.([\w.]+)',lean)}
sec=d[d.index('## 1.19'):d.index('# Part 2.')]
rows=[l for l in sec.splitlines() if re.match(r'^\| L?\d+ \|',l)]
chain_rows=[l for l in rows if re.match(r'^\| \d+ \|',l)]
named=[n for l in chain_rows for n in re.findall(r'`([\w.]+)`',l.split('|')[2])]
missing=[n for n in named if n.split('.')[-1] not in printed]
if missing: raise SystemExit(f"named in the table but not in the axiom log: {missing}")
other=sum(len(re.findall(r'`([\w.]+)`',l.split('|')[2])) for l in rows if re.match(r'^\| L\d+ \|',l))
last=max(int(re.match(r'^\| (\d+) \|',l).group(1)) for l in chain_rows)
d=re.sub(r"`Chain\.lean` proves \d+ theorems: the \d+ named in rows 1 to \d+ of the table below, and \d+ helper lemmas they use\.",
         f"`Chain.lean` proves {decl} theorems: the {len(named)} named in rows 1 to {last} of the table below, and {decl-len(named)} helper lemmas they use.",d)
d=re.sub(r"The logs list the axioms of all \d+\.",f"The logs list the axioms of all {len(named)+other}.",d)
deps=os.path.join(HERE,'lean','Deps.log')
if os.path.exists(deps):
    nd=int(open(deps,encoding='utf-8').readline().split()[0])
    d=re.sub(r"There are \d+ theorems: the \d+ of `Chain\.lean` and the 7 axioms of the comparison structure",
             f"There are {nd} theorems: the {nd-7} of `Chain.lean` and the 7 axioms of the comparison structure",d)
open(DOC,'w',encoding='utf-8').write(d)
print(f"quotes {st['quotes']}; Chain.lean {decl} theorems, {len(named)} named (rows 1 to {last}); {other} in the Lean 4.36 files")
