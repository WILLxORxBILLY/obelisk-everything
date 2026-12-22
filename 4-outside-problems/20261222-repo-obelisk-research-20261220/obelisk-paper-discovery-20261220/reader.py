from assemble import *
def target(s):
 return s if s.startswith('https://') else Path(s).as_uri() if s.startswith('/') else ''
def markdown(s):
 return s.replace('\\','\\\\').replace('[','\\[').replace(']','\\]').replace('*','\\*').replace('\n',' ')
def js(s):return json.dumps(s,ensure_ascii=False,separators=(',',':')).replace('<','\\u003c').replace('\u2028','\\u2028').replace('\u2029','\\u2029')
def pack(r):
 return [r[k] for k in fields]
def put(kind,i,t,a,b,c,d,l='',e=''):
 if blocked(' '.join([t,a,b,c])):
  a='Excerpt omitted from this screen.';t='Source reference';c=''
 sup.append([i,t,a,b,c,d,str(l),e,kind])
sup=[]
out=['# Obelisk research catalogue','[Open the searchable reader](index.html) · [Evidence and revisions](Reconciliation.md) · [Coverage](Coverage.md) · [CSV](Papers.csv)','Each entry identifies a source or result. Editions, companion arguments and earlier claims can overlap. Labels describe the cited evidence. The branch section transcribes the article abstracts.']
for k,rs in groups.items():
 out.append('## '+k+' ('+str(len(rs))+')')
 for r in rs:
  i,t,a,b,c,d,l,e,_=pack(r)
  src='[Source · '+str(l)+']('+target(d)+')'
  if e:src+=' · [Companion]('+target(e)+')'
  out.extend(['### '+i+' · '+markdown(t), '**'+markdown(b)+'** · '+src,markdown(a) if k!='Branch editions' else '~~~tex\n'+a+'\n~~~',markdown(c)])
Path('Catalogue.md').write_text('\n\n'.join(out)+'\n')
for x in works:put('Study texts',*pack({**x,'collection':''})[:-1])
for i,x in enumerate(read('named.csv'),1):put('Named claims','N'+str(i),x['title'],x['excerpt'],x['kind'],x['work']+' • automatic heading or paragraph',x['source'],x['line'])
for x in read('formal.csv'):put('Formal files',*pack({**x,'collection':''})[:-1])
for i,x in enumerate(read('formal-declarations.csv'),1):put('Formal declarations','D'+str(i),x['name'],x['declaration'],x['audit'],x['id']+' • parent file audit only',x['source'],x['line'])
for i,x in enumerate(more,1):
 git=x['kind']=='Git'
 loc='Git object '+x['ref']+' • '+x['source'] if git else 'Additional candidate text • automatic extraction'
 a=x['statement']
 if re.search('(?i)transcript|/turns/|^Turn [0-9]|pasted text|verbatim|/composer-pastes|/record/messages|^response annotations',x['source']+' '+x['title']):a='Conversation locator. Consult the source for the full context.'
 put('Additional texts','X'+str(i),x['title'],a,x['kind'],loc,x['ref'].split(' @ ')[0] if git else x['source'],x['line'])
for i,x in enumerate(read('study-folders.csv'),1):
 put('Study locations','F'+str(i),Path(x['group']).name,x['title'] or 'No excerpt selected here. Inspect this location for nontext files, code, duplicate text or other leads.',x['documents']+' indexed texts',x['id']+' • '+x['group'],x['group'],'',x['path'])
for i,x in enumerate(read('leads.csv'),1):
 put('Repository leads','L'+str(i),Path(x['path']).name,x['repo']+' / '+x['path'],'Path lead only',x['via']+' • Git blob '+x['sha']+' • a moving branch link may change',x['url'])
for i,x in enumerate(gh,1):
 a=next((a for a,_ in x['sentences'] if len(a)>65 and not blocked(a)),'')
 put('Remote notes','GH'+str(i),x['title'],clean(a,500),'Source extract',x['repo']+' / '+x['path'],x['url'])
for i,(repo,num,k,title,desc,url) in enumerate(json.load(open('reviews.json')),1):
 put('Review history','R'+str(i),title,repo+' #'+str(num),k,'Issue or pull request. Follow the link for discussion and current status.',url)
for i,x in enumerate(read(O/'register.csv'),1):
 put('Earlier register','Old '+x['id'],x['title'],x['statement'],x['evidence'],x['collection']+' · '+x['scope'],x['source'],x['line'],x['companion'])
Path('library.js').write_text('window.library='+js(sup)+';\n')
html=Path('template.html').read_text().replace('/*INDEX*/',js([pack(r) for r in main])).replace('/*COUNT*/',f'{len(sup):,}')
Path('index.html').write_text(html)
print(Counter(x[-1] for x in sup),len(sup))
