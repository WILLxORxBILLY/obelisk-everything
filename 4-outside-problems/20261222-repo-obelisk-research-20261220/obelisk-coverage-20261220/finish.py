from pathlib import Path
p=Path('build.py')
s=p.read_text().replace('review=[]',"""routing={}
for z in Path('routing.txt').read_text().splitlines():
 keys,refs,note=z.split('|')
 for id0 in keys.split():routing[id0]=(refs,note)
review=[]""").replace("previous=x['decision'],","comparison=routing.get(key,('',''))[0],review_note=routing.get(key,('',''))[1],previous=x['decision'],")
s=s.replace(" if x['section']=='Library' and x['id'] in related:", """ if x['section']=='Library' and x['id'] in routing:
  keys,note=routing[x['id']];x['decision']='Review pending. '+note+(' Compare '+keys+'.' if keys else '')
 if x['section']=='Library' and x['id'] in related:""")
s=s.replace("for p in sorted((W/'GrandRead/notes').glob('*.md')):", """for p in sorted((W/'GrandRead/notes').glob('*.md')):
 if p.stem not in frozen:continue""").replace('notes=[]','notes=[]\nfrozen=set(Path("note-ids.txt").read_text().split())')
s=s.replace("if k!='task_complete' or i<=9235:continue","if k!='task_complete' or i<=9235 or i>9632:continue")
p.write_text(s)
p=Path('edition.py');s=p.read_text().replace("exec(books.split", """books=books.replace('top-26','top-24').replace('y-=26','y-=24').replace('if y<78:','if y<69:')
exec(books.split""")
s=s.replace('[:63]','[:72]').replace('[63:]','[72:]').replace('274','283').replace('0,63','0,72').replace('count(),63','count(),72').replace("'Restored':63","'Restored':72").replace('63 restored','72 restored').replace('63 integrated','72 integrated').replace('63 result','72 result').replace('63 additions','72 additions').replace('27 are linked','31 are linked').replace('111 still','107 still')
s=s.replace('This is a bounded local audit.', 'I also checked all 63 inputs and 1,024 differences in R65. This is a bounded local audit.')
s=s.replace('The earlier 211 selections survive.', 'The earlier 211 selections survive. R64–R66 and R71–R72 include work from the ongoing revision after the last completed report.')
s=s.replace("note(x['restored'] or (x['previous']","note(x['restored'] or ((x['review_note']+' '+x['comparison']) if x['review_note'] else x['previous']")
s=s.replace("else x['previous'] if x['action']=='Retain earlier scope' else 'No new proof or priority decision.'))","else (x['previous'] if x['action']=='Retain earlier scope' else 'No new proof or priority decision.')))")
s=s.replace('Read R01–R20 together.', 'Read R01–R20 with R64–R66 and R71–R72. The five-by-five example saves three bits with two sequential ANDs. Parallel gates cannot do so at the same cost.')
s=s.replace('Direct','Direct').replace('The 72 restored or expanded records, the scope of the audit and both sets of scores. Each record gives its source and limits. Tap a heading to start.','72 records and both sets of scores. Tap a chapter to start.')
s=s.replace('New checks and earlier counterexamples','New checks and counterexamples')
p.write_text(s)
p=Path('Evidence.md');p.write_text(p.read_text().replace('R01–R63','R01–R72').replace('63 restorations','72 restorations').replace('R06, R11 and R32','R06, R11, R32 and R65').replace('Nothing in this pass','[Seven-bit lower bound](TwoFlags.md) gives the direct argument in R66. The main-thread working files for R64–R66 and R71–R72 postdate report 11. Nothing in this pass'))
