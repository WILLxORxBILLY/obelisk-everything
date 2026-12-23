"""Print evidence records by id.  usage: python3 -I e_show.py ID [ID ...]   (or --grep WORDS to search quotes and claims)"""
import json, sys, re
E = json.load(open('/tmp/claude-0/s/359679107335/scratchpad/bw/d/evidence.json'))
a = sys.argv[1:]
if a and a[0] == '--grep':
    rx = re.compile(' '.join(a[1:]), re.I); n = 0
    for k, e in E.items():
        if rx.search(str(e.get('quote')) + ' ' + str(e.get('claim'))):
            print(k, '|', e.get('time') or e.get('date'), '|', e.get('speaker'), '|', e.get('file'), ':', e.get('line'), '\n    Q:', str(e.get('quote'))[:400].replace('\n', ' ')); n += 1
            if n >= 40: print('... (first 40 shown)'); break
else:
    for k in a:
        e = E.get(k)
        print(k, '| NOT IN INDEX' if not e else f"| {e.get('time') or e.get('date')} | {e.get('speaker')} | {e.get('file')} : {e.get('line')}\n    Q: {e.get('quote')}\n    C: {e.get('claim')}")
