from sweep import *
for n,a,b in [('48','202612181754','202612201754'),('control','202612161754','202612181754')]:
 query='('+ ' OR '.join('cat:'+c for c in cats)+') AND submittedDate:['+a+' TO '+b+']'
 url='https://export.arxiv.org/api/query?'+u.urlencode({'search_query':query,'max_results':5})
 t,status=get(url);Path('work/window'+n+'.xml').write_text(t);print(status,url,re.findall(r'<opensearch:totalResults>(.*?)<',t));time.sleep(4)
