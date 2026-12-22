from pathlib import Path
import json
root=Path('/Volumes/Mini-Dump/Exports-Offload-20261103T202625Z/exports/obelisk-record-20261007T2248Z/stage/hermes/ideate')
spans=[
(8,84,84,'What the house reasons from'),
(8,114,114,'A meaning that can go unnamed'),
(8,128,128,'The circularity in finding the units'),
(18,40,40,'A local truth and a school'),
(18,115,115,'Exhausting one house leaves the others open'),
(18,137,149,'An essay can lapse'),
(18,186,186,'The orbit and the lathe'),
(18,625,625,'The writer can plant the stone'),
(18,639,639,'How to test a guess about it'),
(18,1286,1286,'What counts as alpha'),
(21,400,400,'The imagined interior'),
(21,421,421,'The reachable edge'),
(21,2261,2261,'What would an integral answer?'),
(21,2436,2436,'A conjecture about the ground'),
(21,2458,2458,'Why the residual might persist'),
(21,2496,2496,'The direction of the correction'),
(22,2674,2674,'One apex, different work for different coalitions'),
(22,2730,2730,'Effort has a cost'),
(22,2811,2811,'How lightly can a belief be held?'),
(22,2831,2831,'Revising adoption'),
(22,3633,3635,'The cost of opposed efforts'),
(22,3659,3659,'Direction matters in three dimensions')]
paths={8:'20260908_223303_cb6f9ddb.md',18:'20260918_122813_40e191bd.md',21:'20260921_170842_1b595787.md',22:'20260922_071248_1dd2dde6.md'}
lines=['# The author before the reconstruction','', 'Selected September passages from the archived Hermes conversations. These are the words entered on Will’s side of the exchange, including proposed formulations, questions and revisions. The line numbers point to the original Markdown. They establish the history of the ideas. They do not establish their scientific truth.','']
voices=[]
for day,i,j,title in spans:
 p=root/paths[day]
 rows=p.read_text().splitlines()
 phrase='\n'.join(rows[i-1:j])
 assert 'WILL' in rows[i-3] and phrase.startswith('[Billy]'),(i,rows[i-3],phrase[:25])
 voices.append(dict(file=str(p),start=i,end=j,title=title,day=day,quote=phrase))
 lines+=['## '+title,'',f'[September {day}, lines {i}–{j}]({p}#L{i})','','\n'.join('> '+v for v in phrase.splitlines()),'']
Path('Voices.md').write_text('\n'.join(lines))
Path('voices.json').write_text(json.dumps(voices,ensure_ascii=False))
