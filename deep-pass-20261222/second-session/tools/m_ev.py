# Compact list of one card's evidence: id | date | claim (cut).  usage: m_ev.py CARDKEY [width]
import json, sys, glob
w = int(sys.argv[2]) if len(sys.argv) > 2 else 105
for p in glob.glob('/tmp/claude-0/s/359679107335/scratchpad/bw/m/cards/' + sys.argv[1] + '*.evidence.jsonl'):
    for l in open(p, encoding='utf8'):
        e = json.loads(l)
        print(e['id'][-3:], '|', str(e.get('date'))[:10], '|', str(e.get('claim'))[:w])
