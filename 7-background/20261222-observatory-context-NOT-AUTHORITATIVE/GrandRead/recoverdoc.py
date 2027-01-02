from sweep import *
x=json.load(open('downloads/docs.json'))
r=next(a for a in x if a['status']=='PdfStreamError')
q=next(a for a in x if '2601.20927v1.pdf'in a['path'])
b=fetch(r['path']);whole=fetch(q['path'])
assert whole.startswith(b)and len(whole)>len(b)
P('downloads/recovered-doc.json').write_text(json.dumps(dict(fragment=r,full=q,prefix=len(b),total=len(whole)),indent=2))
print(q['status'],q.get('p'))
