"""Check a share payload's user messages. Usage: payload_check.py SHARE.json CUTOFF_NODE_or_- OUT.json"""
import json,sys,datetime
share,cutoff,out=sys.argv[1],sys.argv[2],sys.argv[3]
d=json.load(open(share))
m=d['mapping']; chain=[]; n=d['current_node']
while n: chain.append(n); n=m[n].get('parent')
chain.reverse()
start = chain.index(cutoff)+1 if cutoff!='-' else 0
res=[]
for i,nid in enumerate(chain[start:]):
    msg=m[nid].get('message')
    if not msg or msg['author']['role']!='user': continue
    c=msg['content']; md=msg.get('metadata',{})
    parts=c.get('parts',[]) or []
    texts=[p for p in parts if isinstance(p,str)]
    imgs=[p for p in parts if isinstance(p,dict) and 'image' in p.get('content_type','')]
    other=[p.get('content_type') for p in parts if isinstance(p,dict) and 'image' not in p.get('content_type','')]
    att=md.get('attachments',[]) or []
    text=''.join(texts)
    res.append(dict(node=nid,index=start+i,create_time=msg.get('create_time'),content_type=c.get('content_type'),
        text=text,text_len=len(text),images=len(imgs),other_parts=other,
        attachments=[dict(name=a.get('name'),mime=a.get('mime_type') or a.get('mimeType'),size=a.get('size')) for a in att],
        hidden=bool(md.get('is_visually_hidden_from_conversation')), user_context=c.get('content_type')=='user_editable_context'))
json.dump(res,open(out,'w'),indent=1,ensure_ascii=False)
vis=[r for r in res if not r['hidden'] and not r['user_context']]
print('chain',len(chain),'after cutoff',len(chain)-start,'user msgs',len(res),'non-hidden',len(vis),
 'with text',sum(1 for r in vis if r['text'].strip()),'with images',sum(1 for r in vis if r['images']),
 'with attachments',sum(1 for r in vis if r['attachments']),'empty',sum(1 for r in vis if not r['text'].strip()))
for r in vis: print(r['index'],r['node'][:8],r['content_type'],r['text_len'],r['images'],[(a['name'],a['mime']) for a in r['attachments']],repr(r['text'][:50]))
