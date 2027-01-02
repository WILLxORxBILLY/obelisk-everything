import csv,re,os,collections,json
csv.field_size_limit(10**9)
rows=list(csv.reader(open('dd.tsv'),delimiter='\t'))
LIM=480_000
def area(l):
  L=l.lower()
  if L.endswith('.obl'): return None
  if 'grand150/src' in L or 'grandread/history' in L: return 'S-sessions'
  if l.startswith('1-') : return 'A-obl'
  if l.startswith('5-'): return 'B-recovery-exports'
  if l.startswith('7-'): return 'C-observatory'
  if l.startswith('2-'): return 'D-core'
  if l.startswith('3-'): return 'E-studies'
  if l.startswith('4-'): return 'F-outside'
  if re.search(r'transcript|session|conversation|dialogue|turns',L): return 'G-older-talk'
  if re.search(r'canon|origin|handoff|this-mac|v5|v4|v3',L): return 'H-older-docs'
  return 'I-older-rest'
g=collections.defaultdict(list)
drop=collections.Counter()
for n,l,disk,date,sz,u in rows:
  a=area(l)
  if a is None: drop['obl']+=int(u); continue
  t=open(f'dd/{n}').read()
  if a=='S-sessions':
    # keep user turns (U) and final answers (A); progress commentary (C) is set aside
    src=open(disk,encoding='utf8',errors='replace').read()
    ms=list(re.finditer(r'(?m)^(\d+) (\S+) ([A-Z]) ',src)); keep=[]
    for i,m in enumerate(ms):
      e=ms[i+1].start() if i+1<len(ms) else len(src)
      if m[3]=='C': drop['C']+=e-m.start(); continue
      keep.append(f"[L{src.count(chr(10),0,m.start())+1}] {src[m.start():e].strip()}")
    t='\n\n'.join(keep)
    if 'history' in l.lower() and re.search(r'/\d+$',l): 
      drop['history-dup']+=len(t); continue
  if len(t)<120: drop['tiny']+=len(t); continue
  g[a].append((l,date,t))
os.system('rm -rf packs'); os.makedirs('packs'); idx=[]
for a,fs in sorted(g.items()):
  k=0;buf='';mem=[]
  def flush():
    global k_
    if buf: open(f'packs/{a}-{k:03d}.txt','w').write(buf); idx.append((f'{a}-{k:03d}',len(buf),len(mem)))
  for l,d,t in fs:
    parts=[t[i:i+LIM] for i in range(0,len(t),LIM)]
    for j,p in enumerate(parts):
      h=f"\n\n=====FILE {l} | archive-date {d or 'n/a'} | part {j+1}/{len(parts)}\n"
      if len(buf)+len(p)>LIM*1.1: flush(); k+=1; buf='';mem=[]
      buf+=h+p; mem.append(l)
  flush()
  print(a,len(fs),sum(len(t) for _,_,t in fs)/1e6,k+1)
print(drop); csv.writer(open('packs.csv','w')).writerows(idx)
