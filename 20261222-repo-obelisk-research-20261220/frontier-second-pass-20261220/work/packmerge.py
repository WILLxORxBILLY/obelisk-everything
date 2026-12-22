from pathlib import Path as P
import csv,shutil
q=P('work/initial.csv')
if not q.exists():shutil.copy('HistoricalPackets.csv',q)
d={}
for p in [q,*sorted(P('work').glob('Pack[0-9]*.csv'))]:
 for r in csv.DictReader(p.open()):
  if r['blob'] not in d or r['valid']=='1':d[r['blob']]=r
with open('HistoricalPackets.csv','w') as f:
 w=csv.DictWriter(f,list(next(iter(d.values()))));w.writeheader();w.writerows(d.values())
z=[x for x in d.values() if x['valid']=='1'];print(len(d),len(z),sum(int(x['count']) for x in z))
P('work/packet-note.md').write_text(f'Among {len(d)} distinct source and evidence archive blobs from adjacent branches, {len(z)} downloaded with matching Git blob IDs. I listed {sum(int(x["count"]) for x in z):,} member appearances in memory. The other {len(d)-len(z)} were limited to path and identifier checks after transfer errors. [Packet ledger](HistoricalPackets.csv).')
