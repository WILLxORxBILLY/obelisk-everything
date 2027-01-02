from pathlib import Path as P
import subprocess,csv,concurrent.futures
s=P('work/rescue.py').read_text().replace("'/git/blobs/'+r['sha']","'/contents/'+r['path']+'?ref='+r['commit']").replace('timeout=78','timeout=52')
P('work/contentsread.py').write_text(s)
z={}
for p in [P('HistoricalPackets.csv'),*P('work').glob('Pack[0-5].csv')]:
 for r in csv.DictReader(p.open()):z[r['blob']]=max(int(r['valid']),z.get(r['blob'],0))
def go(pair):
 i,k=pair;subprocess.run(['python3','work/contentsread.py',str(i+6),k])
with concurrent.futures.ThreadPoolExecutor(4) as ex:list(ex.map(go,enumerate(k for k,v in z.items() if not v)))
