import json,re,sys
d=json.load(open(sys.argv[1])); r=open(sys.argv[2]).read()
urls=[x['url'] for x in d['visited']]
print("entries",len(urls),"total",d['total_requests'])
print("missing visited:",[x['url'] for x in d['visited'] if not x.get('visited')])
ru=set(u.rstrip('.,);') for u in re.findall(r'https?://[^\s)`\'"]+',r))
def norm(u): return u.replace('https://','').replace('http://','').replace('www.','').rstrip('/')
su={norm(u) for u in urls}
print("RESULTS URLs not in sources.json:")
for u in sorted(ru):
    if norm(u) not in su: print("  ",u)
used=[x for x in d['visited'] if x['used_for'] not in ('none','not seen','redirect','permalink check') and not x['used_for'].startswith('not seen')]
print("sources.json 'used' URLs not in RESULTS:")
rn=norm(r) if False else r.replace('www.','')
for x in used:
    u=x['url']
    if norm(u).split(' ')[0] not in rn: print("  ",u[:110],'|',x['used_for'][:60])
