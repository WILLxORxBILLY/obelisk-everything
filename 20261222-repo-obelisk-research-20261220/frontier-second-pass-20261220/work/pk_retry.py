import sys,subprocess,os,csv
from pathlib import Path as P
s=P('work/chunk.py').read_text()
s=s[:s.index('for r in [r for')] + """for r in [r for r in table('AdjacentLeads.csv') if r['sha']==sys.argv[2]]:
""" +s[s.index(" if not r['path']"):]
P('work/rescue.py').write_text(s)
keys={x['blob'] for p in [P('HistoricalPackets.csv'),*P('work').glob('Pack[0-2].csv')] for x in csv.DictReader(p.open()) if x['valid']=='0'}
keys.discard('7354019f5531ead4df2798aaf7648cf2eddb46ba')
procs=[subprocess.Popen(['python3','work/rescue.py',str(i+3),k],env=dict(os.environ,GODEBUG='http2client=0')) for i,k in enumerate(keys)]
for p in procs:p.wait()
