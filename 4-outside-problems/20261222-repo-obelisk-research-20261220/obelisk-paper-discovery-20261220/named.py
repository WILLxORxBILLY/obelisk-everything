from works import *
import html
keep=[];count=Counter()
for x in read('works.csv'):
 p=Path(x['source']);q=str(p)
 if x['status'] not in ('Study excerpt','Typeset source') or re.search(r'(?i)/briefs?/|/assignments?/|/instructions/|/transcripts?/|/inputs?/|user[-_]input|/referees?/prompts/|/chat/|/requests?/|/task[s]?/|session.dump|/turns?/|/turn[-_]?\d|/prompts?/|/prompt[._]|/context/|/external[-_]|/target[-_]prompts|/references/|arxiv|/reference/|/[.]agents/|/source-prompt/',q):continue
 try:s=p.read_text(errors='replace')
 except OSError:continue
 rx=re.compile(r'(?im)^(?:(?:#{1,6}\s+|\*\*|__|\s{0,2}[-+] \*\*)(?:\d+[.]?\s+)?(?:(?:main|sharp|corrected|partial|open|conditional|first|second|exact|strong|counter|formal|key|new|principal|general|working|negative|positive|proved|verified) )?(?:theorem|proposition|corollary|conjecture|counterexample|hypothesis|lemma|obstruction|no.go|falsifier|research question|open (?:question|problem|case)|finding|result|proof of [^\n]{1,9} theorem)\b|#{1,6}(?: .{2,90})?\b(?:theorem|conjecture|hypothesis|counterexample|proposition|lemma)\s*(?:\*\*)?\s*$|\\begin\{(?:theorem|lemma|proposition|conjecture|hypothesis|corollary|counterexample|question|claim)\*?\})[^\n]{0,400}')
 for m in rx.finditer(s):
  a=m[0].strip('*# _').strip()
  if re.search(r'(?i)proof (?:method|status)|theorem\s+(?:file|inventory|index|names|count|list)|verification command|:(?:\\|//)|source scope|\\input',a):continue
  raw=s[m.start():m.start()+1750].split('\n##')[0]
  if raw.startswith('\\begin'):raw=re.split(r'\\end\{',raw)[0]
  else:raw=re.split(r'(?i)\n(?:\*\*(?:proof|theorem|lemma|result|corollary|proposition)|#{1,5} |---\n|[Pp]roof[.:])',raw)[0]
  v=clean(raw,875)
  if len(v)<42 or blocked(v) or 'user message' in v.lower() or 'role=' in v:continue
  k=re.search('(?i)theorem|lemma|corollary|proposition|conjecture|hypothesis|counterexample|no.go|obstruction|falsifier|research question|open (?:question|problem|case)|finding|result|claim|question',a)
  tag=k[0].lower() if k else 'other'
  count[tag]+=1
  title=a.strip()[:149] if len(a)>17 else a+' · '+x['title'][:84]
  keep.append([x['id'],tag,title,v,q,s.count('\n',0,m.start())+1])
save('named.csv',keep,'work kind title excerpt source line')
print(len(keep),len(set(y[0] for y in keep)),count)
