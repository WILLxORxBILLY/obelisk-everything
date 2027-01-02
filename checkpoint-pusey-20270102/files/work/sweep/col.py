import sys,os,glob,json
sys.argv=[sys.argv[0]]+sys.argv[1:]
import importlib.util
spec=importlib.util.spec_from_file_location('ex','/tmp/claude-0/s/503938981348/scratchpad/work/sweep/ex.py'); ex=importlib.util.module_from_spec(spec); spec.loader.exec_module(ex)
# group all event dumps by inner session_id, dedupe by uuid, print stats
D=ex.D; G={}
for f in glob.glob(D+'*'):
    try: 
        t=open(f).read(200)
        if 'other-session' not in t: continue
        d=ex.load(f)
    except Exception as e: continue
    c=d['ccr']
    if not isinstance(c.get('data'),list): continue
    sid=None
    for ev in c['data']:
        for k in ('user','assistant','result'):
            if k in ev:
                sid=sid or ev[k].get('internal_anthropic_catchall',{}).get('session_id')
    if not c['data']: continue
    g=G.setdefault(sid,{'ev':{},'files':[]})
    g['files'].append((c['data'][0]['created_at'],c.get('has_more'),c.get('first_id'),len(c['data']),os.path.basename(f)))
    for ev in c['data']:
        k=[x for x in ev if x!='created_at'][0]
        g['ev'][ev[k].get('uuid') or ev['created_at']+k]=ev
for sid,g in G.items():
    evs=sorted(g['ev'].values(),key=lambda e:e['created_at'])
    out=open('/tmp/claude-0/s/503938981348/scratchpad/work/sweep/S_%s.txt'%(sid[:8] if not sid.startswith('cse') else sid[-10:]),'w')
    for ev in evs:
        for k,t in ex.texts(ev):
            if k!='RESULT' and t.strip(): out.write('\n[%s %s] %s\n'%(ev['created_at'][:19],k,t))
    out.close()
    print(sid[-10:] if sid.startswith('cse') else sid[:8],'events',len(evs),evs[0]['created_at'][:19],'->',evs[-1]['created_at'][:19],'bytes',os.path.getsize(out.name))
    o=sorted(g['files'])[0]; print('    oldest page:',o)
