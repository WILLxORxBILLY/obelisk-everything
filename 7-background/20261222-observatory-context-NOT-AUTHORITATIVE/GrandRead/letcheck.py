from inventory import *
files=sorted((P.home()/'.letta/transcripts').rglob('transcript.jsonl'))
lst={x['file']:i for i,x in enumerate(json.load(open('../GrandFinal/letta.json')))}
d={};bodies=collections.defaultdict(list)
pat=[re.compile(x,re.I)for x in [r'\bobelisk\w*\b|\.obl\b|r[uü]lio|obeliskal',r'joint.record|finite.contact|shared.setpoint|otherness|participation law|three.mode|metric.free|onset coefficient|sharp onset|eta3|palomar|reciprocal feedback|two.field feedback|babbling|setpoint geometry|tome wall|third.profile',r'proof|theorem|quantum|geometry|wave function|observable|counterexample|rank.one|hilbert|axiom|derived|algebra|inference|breakthrough|theor[yie]',r'/Users/|folder|directory|.git/|machine|process|path|file list|workspace|disk|cleanup|deploy|log file|launchd|debug|stack trace']]
for j,p in enumerate(files):
 rows=[]
 for ix,l in enumerate(p.open(),1):
  a=json.loads(l)
  if a['kind']not in('user','assistant'):continue
  s=a.get('text','');h=sha(s);bodies[h].append((j,ix))
  rows.append([ix,a['kind'],h,len(s),[len(x.findall(s))for x in pat]])
 d[j]=[str(p),lst.get(str(p)),rows]
json.dump(d,open('letta-scan.json','w'))
print(len(files),sum(len(x[2])for x in d.values()),len(bodies))
