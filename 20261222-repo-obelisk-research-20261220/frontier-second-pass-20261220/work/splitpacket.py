from pathlib import Path as P
import subprocess,os,time,sys,csv
code=P('work/packets.py').read_text().replace("for r in table('AdjacentLeads.csv'):","for r in [r for r in table('AdjacentLeads.csv') if r['path'].endswith('.tar.gz') and (r['branch'].startswith('product/') or r['branch'].startswith('backup/') and r['path'].endswith('source.tar.gz'))][int(sys.argv[1])::3]:").replace("rows('HistoricalPackets',","rows('work/Pack'+sys.argv[1],").replace("rows('PacketLeads',","rows('work/Titles'+sys.argv[1],").replace('timeout=75','timeout=78')
P('work/chunk.py').write_text(code)
pool=[subprocess.Popen(['python3','work/chunk.py',str(i)]) for i in range(3)]
for x in pool:x.wait()
