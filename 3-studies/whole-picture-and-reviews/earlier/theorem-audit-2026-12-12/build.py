from pathlib import Path
import csv,html,json,collections,os
here=Path(__file__).resolve().parent
os.chdir(here)
vis=Path.home()/'.codex/visualizations/2026/12'
answers=list(csv.DictReader(open('answers.tsv'),delimiter='\t'))
families=[]
links=collections.defaultdict(list)
md=['# Theorem families and source pointers','','The numbers are zero-based data-row indices in [answers.tsv](answers.tsv). Each points to a delivered answer by thread, file, line and SHA-256. Some answers contribute to two families. The status describes the named implication, not every lemma in the referenced package. Known core means an older argument applies to a specified part. Restricted and conditional retain the stated assumptions. Checked examples concerns finite calculations. Context rows are not proof evidence. [Source comparisons](Sources.md) give hypotheses and publication links.','']
last=None
for n,line in enumerate(open('families.txt'),1):
    tag,title,verdict,body,path,ids=line.rstrip('\n').split('|')
    if path.startswith('V1'):
        date,thread,*parts=path.split('/',2);folder=parts[0] if parts else ''
        path=str(next((vis/date[1:]).glob(thread+'*'))/folder)
    if not Path(path).exists():print('Missing',path)
    ids=list(map(int,ids.split()))
    name='F%02d'%n
    for i in ids:links[i].append(name)
    if last!=tag:md.extend(['## '+tag,'']);last=tag
    md.extend(['### '+name+' · ['+title+']('+path+')','', '**'+verdict+'** — '+body,'','Answer rows '+', '.join(map(str,ids)) if ids else 'Git record in [commits.tsv](commits.tsv).',''])
    families.append([name,tag,title,verdict,body,path,ids])
assert set(links)=={i for i,x in enumerate(answers) if not x['parent'] and x['first_in_window']=='1'}
with open('root-crosswalk.tsv','w') as f:
    w=csv.writer(f,delimiter='\t');w.writerow(['row','families','utc','thread','segment','line','sha256'])
    for i in sorted(links):
        w.writerow([i,','.join(links[i])]+[answers[i][x] for x in ['utc','thread','segment','line','sha256']])
Path('Families.md').write_text('\n'.join(md))
Path('Index.html').write_text(Path('reader.in').read_text().replace('FAMILY_RECORDS',json.dumps(families,ensure_ascii=False)))
print(len(families),'groups',len(links),'indexed distinct non-delegated outputs')
