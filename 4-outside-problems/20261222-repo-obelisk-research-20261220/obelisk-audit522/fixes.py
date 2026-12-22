from pathlib import Path
def change(p,*pairs):
 p=Path(p);s=p.read_text()
 for a,b in pairs:
  assert a in s,a
  s=s.replace(a,b)
 p.write_text(s)
change('arch.py',("  if x['id']!='MS158':","""  if p.name=='style.tex' or x['id']=='MS144':
   p=p.with_name({'MS090':'shell.tex','MS144':'content.tex'}.get(x['id'],'bound.tex'))
   h=digest(p);x=dict(x,source=str(p),line='1')
  if x['id']!='MS158':"""))
change('build.py',('def meta(x):',r'''prior['F004']='Graph coloring is a classical zero-error coding tool. Distinguish the late menu, observation rights and exact study counts.\n[Decoder side information](https://scl.ece.ucsb.edu/sites/default/files/publications/d03_3_0.pdf#page=2)'
def meta(x):'''),('st,nt=judges[x[\'id\']];','''y=next(t for t in archive if t['id']==x['id'])
  if y['source']!=x['source']:x.update(companion=x['source'],source=y['source'],line='1')
  st,nt=judges[x['id']];'''),('if i==10:tag','if i==10:tag') if False else ('or i==10:tag','or i in (10,17):tag'),("if k in custom:body=","if k in custom:body="),("save('sources.csv',list(manifest.values()))","""for x in archive:
 if x['id'] in ['MS082','MS083','MS084','MS085','MS089','MS090','MS091','MS144']:
  manifest[x['source']].update(sha256=x['review'],comparison='corrected primary text')
save('sources.csv',list(manifest.values()))"""))
change('printbook.py',('300 reading entries','301 reading entries'),('J01–J16','J01–J17'),('16 new reading','17 new reading'),('The reader has separate tabs','Seven former links to style.tex and one blueprint wrapper now point to the body texts. The reader has separate tabs'))
change('web.py',('300 reading','301 reading'),('39,922','39,923'),('16 additions','17 additions'),('All 300','All 301'),("301':300","301':301"),('count(),16','count(),17'),("results':16","results':17"),('39922','39923'),('slice(0,16)','slice(0,17)'))
change('validate.py',("'Selections',300","'Selections',301"),("'Findings',16","'Findings',17"))
change('Evidence.md',('16 newly','17 newly'),('The 107 assessments','The 107 assessments') if False else ('The anchors are not proof certificates.','The anchors are not proof certificates. Seven style files and the blueprint wrapper now link to their manuscript bodies. The original locations are preserved in the earlier archive. The late-reader study uses the [zero-error side information framework](https://scl.ece.ucsb.edu/sites/default/files/publications/d03_3_0.pdf#page=2).'))
