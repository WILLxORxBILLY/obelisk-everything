import csv,os,re,json
from pathlib import Path
def csvread(n):return list(csv.DictReader(open(n,encoding='utf-8-sig')))
def write(n,r):
 with open(n,'w',encoding='utf-8-sig') as f:
  w=csv.DictWriter(f,fieldnames=r[0].keys());w.writeheader();w.writerows(r)
r=csvread('SourceChecks.csv')
rules={a:(b,c,d) for a,b,c,d in (l.split(' ',3) for l in Path('work/decisions').read_text().strip().splitlines())}
assert set(rules)=={x['local id'] for x in r if x['manuscript']=='True' or x['shortlist']=='True'}
assert sum(x['manuscript']=='True' for x in r)==18 and sum(x['shortlist']=='True' for x in r)==57
others={}
for s in '''3 Memory D04 D05 D14 D37 D38 D42 D58 H08 H09 H10 H12 RX06 RX07 RX08
3 11 D10 D12 D13 D17 D43 D44 D45 D46 D47 D48 D49 D57 D66 D69 D70 D71 D72 D73 D74 X07 X08 RX22 RX24 RX25 RX30
3 10 D19 D22 D31 D32 D65 H05 RX31 RX32
3 05-14 D06 D16 D21 D24 D26 D53 D59 RX16 RX18 RX23 RX26 RX27 RX28 RX29 RX35 RX36
2 16a D23 D54 D55 D61 H01 H02 H03 X04
2 09 D62
2 13 RX02 RX03 RX11 RX21
1 NPT D40
2 12-15 D07 D28 D33 D34
2 16b H04 H06
2 Topology D20 H07 H11
A Memory X05 X06 E01 E02 E03
A 02 D25
A 11 D41 D60 D67 D68'''.splitlines():
 wave,topic,*ids=s.split()
 for id in ids:others[id]=(topic,wave)
out=[]
for x in r:
 k=x['local id']
 if k in rules:t,w,d=rules[k];depth='publication review'
 else:
  t,w=others.get(k,('background','A'));depth='register screen'
  d='Retain as a related lead. No independent priority award.' if w!='A' else 'Keep as background, a negative control or a boundary case.'
  if k.startswith('H'):d='Open problem. Do not count as a theorem.'
  if k.startswith('X'):d='Preserve as a qualification or counterexample.'
  if k.startswith('E'):d='Empirical evidence only. No theorem credit.'
  if k=='D23':t='S3';w='1';d='Promoted. Distinguish the sharp restricted multiplier from the unrestricted converse.';depth='publication review'
  if k=='D40':t='S2';d='Attach to the pinching problem. Sorted conditional spectra have classical antecedents.';depth='publication review'
 out.append({'id':k,'scope':depth,'route':t,'bucket':w,'decision':d,**x})
write('Decisions.csv',out)
p=csvread('../obelisk-paper-discovery-20261220/Papers.csv')
assert len(p)==269
a=[]
for x in p:
 k=x['id'];m=re.fullmatch(r'MS0(\d\d)',k)
 s='Catalogue screen';t='Archive pending a distinct theorem';w='A'
 if m and int(m[1]) in range(1,21):
  t,w,_=rules['M'+{'19':'05','20':'08'}.get(m[1],m[1])];s='Manuscript dossier or corresponding edition'
 elif k.startswith('BR'):t,w,_=rules['M'+str([1,2,2,3,4,7,5,6,7,8,8,9,9][int(k[2:])-1]).zfill(2)];s='Branch source verified, see versions'
 elif k in 'MS153 P01 CONV-19'.split():s='Promoted';t='S10' if k.startswith('MS') else 'S1';w='1'
 elif k in 'MS145 MS147 MS148 MS149 MS150'.split():t='Extra';s='Targeted field screen';w='2' if k in ('MS149','MS150') else 'A'
 else:
  for rg,target,b in [('hypercontract|Harper|Clifford entropy|Clifford degree|Majorana memory|shared cut|fermionic memory|weak retention|fermionic magic|self-convolution','16 and S3','2'),('sheet|rings at|temporal observability|dynamic observability|averaged.faces','10 and Versions','2'),('pulse|hemi|half.circle|angular|polarity|folding','12–15','3'),('gaug|braid|cocycle|associator','Topology','3'),('acquisition|full.pair|coactivity','04','2'),('stabilizer|Pauli|binary linear constraint','02','2'),('memory|charge|otherness|comparison|wave function|trace|closure|reversible|continuation|reconstruction|boundary|foundations','Architecture','3')]:
   if re.search(rg,x['title'],re.I):t=target;w=b;break
 if k=='BR13':w='2';t='S12'
 if k=='BR09':w='2';t='Forks'
 if k in ['MS149','MS150']:w='1';t={'MS149':'S14','MS150':'S15'}[k];s='Promoted'
 if k=='MS042':w='1';t='S3';s='Promoted'
 if k=='MS116':w='2';t='08'
 if k in ['CONV-20','MS146']:t='Earlier restricted case of S10';w='A'
 a.append({'id':k,'route':t,'bucket':w,'depth':s,**x})
write('Expanded.csv',a)
print('ledger',len(out),len(a),[x['id'] for x in out if x['route']=='background'])
