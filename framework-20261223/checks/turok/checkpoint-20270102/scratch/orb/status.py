import json, glob, collections, os
d=os.path.join(os.path.dirname(os.path.abspath(__file__)),'main2')
for p in ['d6+d6+d6+d6+e7+e7','d4+d4+d4+d4+d8+d8+d10']:
    done=glob.glob(f'{d}/{p}.*.done'); cls=lab=0
    for f in done:
        j=json.load(open(f[:-5]+'.json')); cls+=j['classes']; lab+=j['labelled_codes']
    print(f'{p}: parts done {len(done)}/400; classes so far {cls}; labelled codes so far {lab:.0f}')
