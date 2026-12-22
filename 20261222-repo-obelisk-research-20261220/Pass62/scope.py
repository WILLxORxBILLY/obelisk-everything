from review import *
a=json.load(open('lineage.json'))
for i in (3,55,56):
 t=a['records'][i-1];d=rows(t['id'])
 for v in d:v[-1]='[metadata only]'
 (Path('sessions')/(t['id']+'.js')).write_text('show('+json.dumps(d)+')')
 t['masked']=len(d)
Path('lineage.json').write_text(json.dumps(a,indent=1))
