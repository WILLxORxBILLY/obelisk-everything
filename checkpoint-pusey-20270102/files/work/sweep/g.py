import json,glob,sys
ids=set(sys.argv[1:])
for f in glob.glob('claims/*.jsonl')+glob.glob('missing-pass/*.jsonl')+glob.glob('prior-tests/*.jsonl'):
    for l in open(f):
        try:d=json.loads(l)
        except: continue
        if d.get('id') in ids: print(json.dumps(d,ensure_ascii=False)[:1500]);print()
