# These links document the grounds of recommendations. They do not promote an interpretation.
spec=Path.home()/'ArkenOS/qntm-oblsk/obelisk/spec'
for row in table(spec/'ORDER.tsv'):
 tag=row['item'];q=spec/tag/'text.md'
 new(tag,'register item',path=str(q),sha=file(q),layer=row['layer'],heading=q.read_text().splitlines()[0])
eventsFile=spec.parent.parent/'.arkenos/exports/elemental-foundations-transcript/transcript.txt'
source=eventsFile.read_bytes().splitlines()
for no in [239,249,1167,1455]:
 new('foundation'+str(no),'register source',path=str(eventsFile),line=no,sha=digest(source[no-1]))
new('withdrawn','withdrawal',[('author record','foundation1455')],scope=['F23','F24'])
index={
1:'reading.agent reading.pair reading.withdrawal reading.plan event4 event7 event8',
2:'F20 F21 F22 withdrawn bank40.contract bank61.contract',
3:'D6 D7 foundation239 foundation249 F18 F19 reading.pair right6',
4:'D6 D7 foundation239 foundation249 pair-test decision-test',
5:'F20 F21 F22 event4 event7 event8',
6:'F3 F12 right6 bank59.contract',
7:'D1 D2 D3 D7 reading.language reading.plan edition.engine',
8:'F8 bank57.contract bank58.contract t63P',
9:'D3 D4 D5 F9 F10 F17 fix69',
10:'F11 F12 F13 F14 F15 bank7',
11:'F12 F14 decision-test restore',
12:'D4 F13 F15 F16 F17 kernel host edition.reader',
13:'edition.engine kernel edition.reader reading.language',
14:'registry event9 continue restore',
15:'reading.withdrawal reading.agent withdrawn',
16:'D6 D7 F19 F20 F21 F22 foundation1167 pair-test',
17:'F5 F6 F7 F8 F18 F19 bank14.contract',
18:'D5 F9 F10 F11 F17 fix69 fix70',
19:'protocol t63P t63K',
20:'F22 edition.release bank59.contract restore continue'}
for i,scope in [(1,'Gemini'),(11,'SourceAudit'),(13,'Swift'),(17,'Phase'),(18,'Uniform'),(2,'Guard'),(19,'Inquiry')]:
 path={'Gemini':'/Users/will/.codex/attachments/0049127d-9128-4779-897d-d68dfc5b0ad0/Pasted text.txt','SourceAudit':'../obl-blueprint-20261220/implementation/Source-Audit.md','Swift':'/Users/will/Developer/obelisk-core-frozen/README.md','Phase':'../obl-settlement-20261220/foundations/phase/README.md','Uniform':'../obl-settlement-20261220/machine/Uniform.lean','Guard':'../obl-settlement-20261220/contacts/Theorem.md','Inquiry':'../obl-settlement-20261220/inquiry/receiver-notes.md'}[scope]
 new('basis.'+scope,'design source',path=path,sha=file(path));index[i]+=' basis.'+scope
for keyword,lane,rule in [('span','Grok',15),('nappe','Grok',17),('matched','Cursor',19),('produced','Cursor',14)]:
 terms=by(lane,lambda r:keyword.lower() in str(r).lower())
 if terms:index[rule]+=' '+' '.join(terms)
with open(D/'grounds.tsv','w') as dst:
 w=csv.writer(dst,delimiter='\t');w.writerow(['decision','topic','dependency_ids','status'])
 for line in (D/'Decisions.md').read_text().splitlines():
  if not re.match(r'^\| [0-9]{2} \|',line):continue
  no,label,txt=map(str.strip,line.split('|')[1:4]);deps=index[int(no)].split()
  key=new('decision'+no,'design recommendation',[('review basis',q) for q in deps],topic=label,text=txt,ratified=False)
  w.writerow([no,label,' '.join(deps),'proposed for review'])
 assert g.execute("select count(*) from object where kind='design recommendation'").fetchone()==(20,)

