from pathlib import Path
p=Path('work/scans.py')
s=p.read_text().replace("role=d.get('role',y.get('type'))","role=d.get('role',y.get('role',y.get('type')))").replace("and b'\"session_meta\"' not in line","and b'\"session_meta\"' not in line and b'\"user_message\"' not in line and b'\"agent_message\"' not in line").replace("     if y.get('type')!='response_item'","""     if y.get('type')=='event_msg' and y.get('payload',{}).get('type') in ('user_message','agent_message'):
      a=y['payload']
      y['type']='response_item'
      y['payload']={'role':'user' if a['type']=='user_message' else 'assistant','content':a.get('message',''),'type':'message'}
     if y.get('type')!='response_item'""").replace('proc=None;new=[]','proc=None;new=[];uniq=set()').replace("    users+=role=='user'","    k=(role,digest(txt.encode()))\n    if k in uniq:continue\n    uniq.add(k)\n    users+=role=='user'")
p.write_text(s)
