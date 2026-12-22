from source import *
norm=lambda s:re.sub(r'\s+',' ',re.sub(r'(?m)^> ?', '',s)).strip()
out={}
for k,r in json.load(open('../GrandFinal/pastes.json')).items():
 b=P(r['file']).read_bytes();assert sha(b)==r['digest']
 wholetext=norm(b.decode());v=[]
 for n,(l,role,s)in enumerate(whole(k),1):
  t=norm(s)
  v.append([n,l,role,'full'if t and t in wholetext else 'edge'if len(t)>100 and (t[:100]in wholetext or t[-100:]in wholetext)else 'no match'])
 out[k]=dict(digest=sha(b),positions=v,counts=collections.Counter(x[-1]for x in v))
 print(k,out[k]['counts'])
P('pastes.json').write_text(json.dumps(out,indent=1))
