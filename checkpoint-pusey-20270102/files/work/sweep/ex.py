import sys,json,re,glob,os
D='/root/.claude/projects/-home-user-obelisk-everything/48b1453c-383d-573b-8433-594dca46c0db/tool-results/'
def load(f):
    t=open(f).read()
    i=t.index('{"ccr"'); j=t.rindex('</other-session')
    return json.loads(t[i:j].strip())
def texts(ev):
    for k in ('user','assistant','result','system'):
        if k in ev:
            e=ev[k]; c=e.get('internal_anthropic_catchall',e)
            if k=='result': yield 'RESULT',str(c.get('result') or c.get('subtype')or'')[:6000]; continue
            m=c.get('message',{}); ct=m.get('content')
            if isinstance(ct,str): yield k.upper(),ct; continue
            for b in ct or []:
                if b.get('type')=='text': yield k.upper(),b['text']
                elif b.get('type')=='tool_use' and '-t' in sys.argv: yield 'TOOL',json.dumps(b.get('input'))[:1500]
                elif b.get('type')=='tool_result' and '-r' in sys.argv: yield 'TR',json.dumps(b.get('content'))[:1500]
if __name__=='__main__':
    fs=[a for a in sys.argv[1:] if not a.startswith('-')]
    for f in fs:
        d=load(f if '/' in f else D+f)
        c=d['ccr']
        print('##',os.path.basename(f),'n',len(c['data']),'more',c.get('has_more'),'first',c.get('first_id'),'last',c.get('last_id'))
        for ev in c['data']:
            for k,t in texts(ev):
                if t.strip(): print('\n[%s %s]'%(ev['created_at'][:19],k), t)
