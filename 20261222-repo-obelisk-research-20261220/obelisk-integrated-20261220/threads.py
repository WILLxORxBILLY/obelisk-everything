import json,os
from pathlib import Path
d=Path.home()/'.codex/sessions/2026/12/20'
def messages(p):
 for i,l in enumerate(p.open(),1):
  r=json.loads(l); x=r['payload']
  if r['type']=='event_msg' and x.get('type') in ['user_message','turn_aborted','task_complete','thread_rolled_back']:
   yield i,r['timestamp'][11:16],x['type'],x.get('message',x.get('last_agent_message')) or ''
if __name__=='__main__':
 for p in sorted(d.glob('*jsonl')):
  if p.stat().st_size<150000:continue
  m=json.loads(next(p.open()))['payload']
  if isinstance(m.get('source'),dict) and 'subagent' in m['source']:continue
  a=[t.replace('\n',' ') for i,ts,k,t in messages(p) if k=='user_message']
  if p.name[19:21]>='07' or '01a2939b' in p.name:print(p.name[19:38],m.get('forked_from_id',''),len(a),a[0][:78] if a else '',a[-1][:70] if a else '')
root=next(d.glob('*01a2939b-863f*'));main=next(d.glob('*01a29494-d45e*'))
def users(p):
 for i,l in enumerate(p.open(),1):
  r=json.loads(l);x=r['payload']
  if r['type']=='response_item' and x.get('role')=='user':
   yield i,' '.join(t.get('text','') for t in x['content'])
