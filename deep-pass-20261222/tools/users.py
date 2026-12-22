import re,glob,os,json,collections,sys
B=sys.argv[1]; out=[]; seen={}
rx=re.compile(r'(?m)^(\d+) (\S+) ([A-Z]+) ')
roles=collections.Counter()
for d in('Grand150/src','GrandRead/history'):
  for f in sorted(glob.glob(f'{B}/{d}/*'),key=lambda p:(len(os.path.basename(p)),p)):
    t=open(f,encoding='utf8',errors='replace').read(); m=list(rx.finditer(t))
    for i,x in enumerate(m):
      roles[x[3]]+=1
      if x[3]!='U': continue
      body=t[x.end():m[i+1].start() if i+1<len(m) else len(t)].strip()
      k=re.sub(r'\s+',' ',body)
      if k in seen: seen[k]['also'].append(f'{d}/{os.path.basename(f)}#{x[2]}'); continue
      e=dict(file=f'{d}/{os.path.basename(f)}',loc=x[2],line=t.count('\n',0,x.start())+1,text=body,also=[]); seen[k]=e; out.append(e)
print(roles,len(out),sum(len(e['text']) for e in out))
json.dump(out,open(sys.argv[2],'w'),indent=0)
c=collections.Counter(e['file'] for e in out)
print(c.most_common(200))
L=sorted(out,key=lambda e:-len(e['text']))[:25]
for e in L: print(len(e['text']),e['file'],e['loc'],repr(e['text'][:120]))
