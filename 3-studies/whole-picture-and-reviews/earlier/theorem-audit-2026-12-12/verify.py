import csv, pathlib,re,collections,sys
P=pathlib.Path
def rows(name):
    with open(name+'.tsv') as f:return list(csv.DictReader(f,delimiter='\t'))
a=rows('answers')
b=rows('root-crosswalk')
assert len(a)==964 and len({r['sha256'] for r in a})==639
assert {int(x['row']) for x in b}=={i for i,r in enumerate(a) if not r['parent']}
assert len(b)==156
assert len(rows('commits'))==4 and len(rows('worktrees'))==70 and len(rows('scan-errors'))==15
assert len(rows('sources'))==6921
assert len({r['sha256'] for r in rows('sources')})==1961
assert len({r['archive'] for r in rows('archives')})==103
assert len(rows('archives'))==5681
assert sum(1 for x in rows('declarations') if x['path'].endswith('.lean'))==8005
assert P('replay.log').read_text().splitlines().count('PASS')==13
assert 'Traceback' not in P('replay.log').read_text()
assert len(P('families.txt').read_text().splitlines())==38
assert 'passed' in P('compose.log').read_text()
assert 'h 6 minimum mask count 15' in P('masks.log').read_text()
assert '0 page errors' in P('reader.log').read_text()
assert 'no_marked_reply' in P('exchange_check.txt').read_text()
count=0
for p in list(P('.').glob('*.md'))+[P('Index.html')]:
 for hit in re.findall(r'\]\(([^)]+)\)|href="([^"]+)"',p.read_text()):
  path=''.join(hit).split('#')[0]
  if not path or '://' in path or '+' in path:continue
  assert P(path).exists(),(p,path)
  count+=1
print('PASS inventory, 156 answer rows, 38 groups, 13 isolated replays, local link targets',count)
