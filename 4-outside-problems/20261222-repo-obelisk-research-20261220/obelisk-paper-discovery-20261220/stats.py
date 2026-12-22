from works import *
if __name__=='__main__':
 rows=read('remote.csv')+read('branch-delta.csv');g=read('git-text.csv');seen={x['sha'] for x in g}
 print(len(g),len(rows),Counter(x['repo'].split('/')[-1] for x in rows if x['sha'] not in seen).most_common())
 uniq={}
 for x in rows:
  if x['sha'] not in seen and re.search(r'(?i)\.(?:tex|typ|docx|pdf)$|/(?:paper|draft|manuscript|theorems?|preprint|memoir|monograph|article|novelty|abstract|thesis|publication|research.program|open.problems?).*\.md$',x['path']) and not re.search(r'(?i)vendor|books/|\.lake|node_modules|arxiv|references/|zotero|/docs/mathlib|3rdparty|other_works|/archive/papers/\d',x['path']):uniq[x['sha']]=x
 print('new publications',len(uniq));print(Counter(x['repo'].split('/')[-1] for x in uniq.values()))
 for x in list(uniq.values())[:34]:print(x['repo'].split('/')[-1],x['path'][-78:])
