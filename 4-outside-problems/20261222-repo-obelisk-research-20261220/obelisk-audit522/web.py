from source import *
reg=read('register.csv')
def enc(a):return json.dumps(a,ensure_ascii=False,separators=(',',':')).replace('<','\\u003c')
files={x['source']:[x['unit'],x['sha256']]for x in read('sources.csv')}
s=(I/'template.html').read_text()
t=s.splitlines()
t[6]=t[6].split('<p>')[0]+'<p>301 reading entries · 64 publication assessments · 39,923 records. Search by phrase, result ID, archive ID or folder number.</p></div>'
t[7]='<div class="books"><a href="pdf/Obelisk.pdf">Read the integrated report ↗</a><a href="pdf/Evidence.pdf">Checks</a><a href="pdf/Folders.pdf">415 folders</a><a href="pdf/Archive.pdf">107 archive decisions</a><a href="pdf/Assessments.pdf">64 assessments</a><a href="pdf/Evidence.pdf">Evidence notes</a><a href="../obelisk-integrated-20261220/pdf/Candidates.pdf">Historical flags</a></div></div></header>'
t[8]='<main><div class="guide">Explore <a href="#New results:J10">the 23,713 records</a> · <a href="#New results:J11">the reset cost</a> · <a href="#Archive audit:CONV-10">rank tests</a> · <a href="#Programs:F08">gate costs</a> · <a href="Evidence.md">Audit scope</a></div>'
t[13]='<div class="downloads">'+''.join(f'<a href="{p}.csv">{p}</a>'for p in 'Selections Matrix Folders Archive Files Logs sources register'.split())+'</div></main>'
t[17]="""const titles={'New results':'17 additions to the previous 284. Type here to search all records. Select a tab to narrow the search.',Folders:'415 folder screens with source samples, digest overlaps and limits. A repeated source may have different companions.','Archive audit':'All 107 previously pending IDs. A proved core may cover only one part of a manuscript.',Programs:'Revised 64-program ranking. Each entry includes all seven scores and its dossier.',Formal:'Historical statement transcriptions. This edition does not recertify the formal collection.', 'File leads':'Selected extracts and declaration names from the folder scan. Use Files.csv for the full path inventory.'};"""
s='\n'.join(t).replace("tabs=['Report','Selections'","tabs=['New results','All 301','Folders','Archive audit','File leads','Earlier ranking','Restored','Formal','Reviews','Selections'").replace("m==='Everything'||","m==='Everything'||(m==='All 301'&&['Selections','Restored','New results'].includes(x[9]))||").replace("choose('Selections')","choose('New results')").replace("let mode='Selections'","let mode='New results'").replace("mode==='Report'||(mode==='Selections'","mode==='Report'||(mode==='New results'").replace("Score reasons and comparisons","Evidence and comparisons")
s=s.replace("if(section!=='Programs')", """if(section==='New results'){link(bar,tags,'#Folders:'+tags)}
 if(section==='Folders')for(let z of data.slice(0,17))if(z[13]===id)link(bar,z[1],'#New results:'+z[1])
 if(section==='Archive audit')link(bar,'Earlier entry','#Library:'+id)
 if(section!=='Programs')""").replace("unit==='line'?'#L'+ln:''","unit==='line'?'#L'+ln:''")
Path('index.html').write_text(s.replace('__ESSAY__','[]').replace('__FILES__',enc(files)).replace('__DATA__',enc([list(x.values())for x in reg])))
v=(C/'verify.cjs').read_text().replace('count(),73','count(),17').replace("'Programs':50","'Programs':64,'Folders':415,'Archive audit':107,'New results':17,'File leads':5327").replace("'All 284':284","'All 301':301").replace('33993','39923').replace(",'Report':13",'').replace("get('next').click()","tab('Folders');get('next').click()").replace("get('reset').click();get('query')","get('reset').click();get('query')").replace("['Programs:S1'","['Folders:F393','23,713'],['New results:J11','Fibonacci'],['Archive audit:CONV-10','Hermitian'],['Programs:S1'").replace('Passed 17','Passed 20')
Path('verify.cjs').write_text(v)
