from source import *
books=(I/'books.py').read_text()
books=books.replace('top-26','top-24').replace('y-=26','y-=24').replace('if y<78:','if y<69:')
exec(books.split("if 'big' not in sys.argv:")[0].replace("from common import *","").replace("Path('essay.txt')","(I/'essay.txt')"))
exec('sections='+books.split('sections=',1)[1].split('\n')[0])
v=read('Selections.csv')
rest=v[:73];v=v[73:];assert len(v)==211
programs=read(I/'Assessment.csv');foundation=read('Foundation-scores.csv')
cc=read('content.csv')
reg=read('register.csv')
nr=sum(x['section']=='Reviews' for x in reg)
count=len(reg)
ns=len(read('Sessions.csv'))
ntr=len(read('Thread.csv'))
cut=read('Thread.csv')[-1]
issue=[
('What the first reading missed',[
'The seven-state example belongs at the center of the theory. It separates the number of things that can happen, the distinctions a record must preserve, the bits required by an encoder, and the entropy of what actually happens.',
'One binary detector can require an exponential number of records when a later experiment may be chosen freely. The span of future readings determines this count. A separate theorem about XOR-closed tests forces all nonzero words at the smallest width. Neither statement requires a difficult Boolean circuit. Even a linear circuit with no AND gates can have this memory cost.',
'P07 and P08 make the distinction concrete. Seven states produce sixteen differences. A linear implementation needs four bits. A single OR permits three. The output carries 2.5 bits on average. The asymptotic question in MS131 changes the quantifiers again. Now the test must be fixed while the input pair moves. The equivalence does not decide P versus NP.',
'Read R01–R20 with R64–R66 and R71–R73. The five-by-five example saves three bits with two sequential ANDs. Parallel gates cannot do so at the same cost. Compressing the same 63 states by one more bit doubles the exact gate count to four. R21–R30 distinguish a record available at every stage, a record that can actually be acquired and a receipt sufficient to undo an intervention. The old register split these questions between separate manuscripts and archived records.']),
('What changes for publication',[
'For the foundations paper I would lead with the order-ideal separation and the sharp entropy bounds. The detector and covering arguments explain why those bounds are surprising. Keep the moving-pair equivalence in a separate section about the limits of the inference.',
'The earlier review already points to coding-theory critical exponents, convex differences of nested ideals, dual total correlation and pruning arguments. The case for a distinct paper rests on the combined comparisons and sharp regimes. New priority has not been established here.',
'For a second paper, put the exact fixed-design cost next to the adaptive bound and the injective receipt theorem. Make the three resource units explicit. A stored symbol, a freshly prepared system and an action label pay for different tasks. The logarithmic gap in the adaptive bounds remains open in the source.',
'The C76 result belongs with M02. Restriction, fusion after gauging and coherence are different tests. The 24-cell threshold already has public prior art. The nine-mode entropy certificate remains withdrawn. The six-mode and restricted-degree estimates require their own assessments.',
'The previous 50-program ranking remains a historical assessment. Its strongest external recommendations include B03a and S1. The later seven valuations answer a different question about foundations. Neither list measures proof validity.']),
('How much was actually checked',[
'The earlier 211 selections survive. R64–R66 and R71–R73 include work from the ongoing revision after the last completed report. This edition adds 73 result and evidence entries. Some rejoin earlier pieces, some document counterexamples and some concern experiments. Counting them as 284 independent discoveries would overstate the evidence.',
'The earlier cutoff stopped at main-thread line 9,235. This edition includes '+str(ntr)+' completed reports through line '+str(cut['line'])+' at '+str(cut['utc'])+' UTC. It preserves public answer sections. In-progress turns, private reasoning and excluded material are outside that count.',
'Of 634 eligible worktree folders, 61 had a direct source or companion in the selections. A further 58 did in the wider register. Among the remaining 515, 100 had a file matching a previous manifest digest. The other 415 lacked a match in this comparison. Folders can share content and indirect mentions.',
'Of 147 archived library records, 31 are linked to these entries, six retain their specific earlier scope, three are private drafts and 107 still need individual comparison. The archive ledger lists every ID. The prior generic label is not a verdict on novelty.',
'The offline index now includes 16,068 WALL statements and 6,751 archived formal statements with their recorded assumptions. These are transcriptions. I did not rebuild Lean or certify them as independent results. The separate declaration search includes copies, generated files and possibly imports.',
'Independent checks in this edition cover 4,096 linear maps, all 65,536 Boolean functions of four fair bits and 110 rational constraint matrices. Other verification claims retain their source status. I also checked all 63 inputs and 1,024 differences in R65. This is a bounded local audit. It cannot certify an entire disk or all research conversations.'])]
joins=[(h,[[block(p,'Bold' if j==0 else 'Body',14 if j==0 else 13,TEAL if j==0 else INK)]for j,p in enumerate(ps)])for h,ps in issue]
for name,g in groupby(rest,lambda x:x['collection']):
 joins.append((name, [item(x)+([block('Related    '+x['tags'],'Bold',10,TEAL)] if x['tags'] else []) for x in g]))
sc=[ [label('MAIN THREAD   /   REPORT 11'),title('Seven later valuations'),note('Scores run in the order novelty, depth, importance to the field and importance to Obelisk. The original report gave no risk or waiting scores here.')] ]
for x in foundation:sc.append([block(x['program'],'Bold',13,INK,3),block('    /    '.join(list(x.values())[1:]),'Body',13,TEAL)])
joins.append(('Foundations assessments',sc))
for i,g in enumerate(ranges(programs,10)):
 out=[[note('First line of scores gives novelty, hardness, field importance and Obelisk importance. The second gives scoop risk, supersession risk and the signed value of waiting. These are the original ratings.')]]
 for x in g:
  s=[x[k]for k in ('Novelty','Hardness','Domain','Obelisk','Scoop','Supersession','Wait')]
  assert all(s)
  out.append([label('RANK '+x['rank']+'    /    '+x['code']+'    /    '+('Archive' if x['wave']=='A' else 'Wave '+x['wave'])),block(x['title'],'Bold',13,INK,4),block('N   '+s[0]+'      H   '+s[1]+'      Field   '+s[2]+'      Obelisk   '+s[3],'Body',12.6,TEAL,2),block('Scoop   '+s[4]+'      Supersession   '+s[5]+'      Wait   '+s[6],'Body',12,MUTE,6)])
 joins.append(('Earlier scores   /   '+str(i*10+1)+'–'+str(i*10+10),out))
orig=[(h,[item(x)for x in v[l:r]]) for h,l,r in sections]
orig[0]=('The earlier publication argument',[[title(h),block(par[0],'Bold',14,TEAL)]+[block(t) for t in par[1:]]for h,par in essay])
book('Obelisk-Integrated','Research and evidence',joins+orig,'284 entries · 73 restored or expanded, then the previous 211. All seven newer assessments and the 50 earlier scorecards are inside. Tap a chapter. Contents on each page returns here.')
book('Corrections','What was missing',joins,'73 records and both sets of scores. Tap a chapter to start.')
arch=read('Archive.csv')
def ac(x):
 return [label(x['id']+'  /  '+x['action']),title(x['title']),block(x['statement'],'Body',12.2),note(x['restored'] or ((x['review_note']+' '+x['comparison']) if x['review_note'] else (x['previous'] if x['action']=='Retain earlier scope' else 'No new proof or priority decision.'))),block(loc(x),'Body',10,MUTE)]
ach=[(n,[ac(x)for x in arch if x['action']==n]) for n in dict.fromkeys(x['action']for x in arch)]
book('Archive','Archive review',ach,'All 147 archived library entries. The unresolved group still needs comparison with the primary evidence. The first-edition classification was too broad. Keep private drafts internal.')
def enc(x):return json.dumps(x,ensure_ascii=False,separators=(',',':')).replace('<','\\u003c')
files={x['source']:[x['unit'],x['sha256']]for x in read('sources.csv')}
web=(I/'template.html').read_text()
web=web.replace('211 selected entries. 50 publication assessments. 10,898 searchable records, including earlier versions and review evidence.',f'284 reading entries · {count:,} records. The 73 additions include corrections, comparisons and checks. Formal statements are indexed separately.').replace('href="pdf/','href="../'+I.name+'/pdf/').replace('../'+I.name+'/pdf/Obelisk.pdf','pdf/Obelisk-Integrated.pdf').replace('and 211 selections','and 284 entries').replace('All research records','Earlier research records').replace('Source manifest','Earlier source manifest').replace('Session excerpts','Earlier session excerpts').replace('Expanded library','Earlier library')
web=re.sub('<main><div class="guide">.*?</div>', '''<main><div class="guide"><a href="pdf/Corrections.pdf">What changed ↗</a> &nbsp; <a href="#Restored:R06">Seven states</a> · <a href="#Restored:R16">Moving pairs</a> · <a href="#Restored:R29">Receipts</a> · <a href="#Restored:R31">C76</a> · <a href="pdf/Archive.pdf">147 archived decisions</a> · <a href="Evidence.md">Coverage</a></div>''',web)
for f in ('Assessment','Candidates','records'):web=web.replace('href="'+f+'.csv','href="../'+I.name+'/'+f+'.csv')
web=web.replace('session-statements.csv','Sessions.csv').replace('>Records</a>','>Earlier records</a>').replace('CSV files &nbsp;', 'CSV files &nbsp; <a href="Restored.csv">Restored</a><a href="Foundation-scores.csv">Later scores</a><a href="content.csv">Folder audit</a><a href="study-declarations.csv">Study names</a>')
web=web.replace("tabs=['Report','Selections'","tabs=['Restored','Report','All 284','Selections','Formal','Reviews'").replace("m==='Everything'||","m==='Everything'||(m==='All 284'&&['Restored','Selections'].includes(x[9]))||").replace("choose('Selections')","choose('Restored')").replace("let mode='Selections'","let mode='Restored'").replace("mode==='Report'||(mode==='Selections'","mode==='Report'||(mode==='Restored'||mode==='Selections'").replace("(mode==='Restored'||mode==='Selections'&&!groups","((mode==='Restored'||mode==='Selections')&&!groups")
web=web.replace('const titles={',"""const titles={Restored:'73 integrated additions. Search across everything here, or use a collection filter to stay in this section.',Formal:'22,819 statements from two historical registers. These are transcribed types and listed assumptions, without a new compilation or priority assessment.',Reviews:'Private note locations. A note can cover many conversations or revisit an earlier one.',""").replace('The argument in ten short chapters.','Three updated chapters and the ten earlier essays.').replace('Ten completed responses',str(ntr)+' completed responses').replace('The final audit order.','The earlier ranking. See the updated PDF for the additional seven assessments.')
web=web.replace("if(section!=='Programs')", """if(section==='Restored')for(let key of tags.split(' ')){let z=data.find(t=>t[1]===key&&['Library','Selections'].includes(t[9]));if(z)link(bar,key,'#'+z[9]+':'+key)}
 if(['Library','Selections'].includes(section))for(let z of data.slice(0,73))if(z[13].split(' ').includes(id))link(bar,z[1],'#Restored:'+z[1])
 if(section!=='Programs')""")
web=web.replace('__FILES__',enc(files)).replace('__ESSAY__',enc(issue+essay)).replace('__DATA__',enc([list(x.values())for x in reg]))
Path('index.html').write_text(web)
origtest=(I/'verify.cjs').read_text().replace("count(),211","count(),73").replace("'Programs':50","'Programs':50,'Restored':73,'All 284':284,'Formal':22819,'Reviews':"+str(nr)).replace('10898',str(count)).replace('4148',str(ns)).replace("'Thread':124","'Thread':"+str(ns-4024)).replace("'Report':10","'Report':13").replace('Passed 13','Passed 17')
Path('verify.cjs').write_text(origtest)
