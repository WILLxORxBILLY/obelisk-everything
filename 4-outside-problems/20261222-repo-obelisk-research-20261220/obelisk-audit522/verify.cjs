const {JSDOM,VirtualConsole}=require('jsdom'),assert=require('node:assert/strict'),fs=require('node:fs'),url=require('node:url'),path=require('node:path');
const errors=[],v=new VirtualConsole();v.on('jsdomError',e=>errors.push(e.message))
const dom=new JSDOM(fs.readFileSync('index.html','utf8'),{runScripts:'dangerously',url:url.pathToFileURL(path.resolve('index.html')).href,virtualConsole:v,beforeParse(w){w.HTMLElement.prototype.scrollIntoView=()=>{}}});
let w=dom.window,d=w.document,get=s=>d.getElementById(s),count=()=>+get('count').textContent.split(' of ')[1],buttons=[...get('nav').children],tab=t=>buttons.find(x=>x.textContent==t).click()
assert.equal(count(),17)
tab('Folders');get('next').click();assert(get("count").textContent.startsWith('21–'));get('prev').click()
for(let [t,n] of Object.entries({'Programs':64,'Folders':415,'Archive audit':107,'New results':17,'File leads':5327,'Restored':73,'All 301':301,'Formal':22819,'Reviews':196,'Selections':211,'Latest 44':44,'Manuscripts':18,'Library':269,'Candidate flags':162,'Corrections':16,'Study bank':62,'Proof receipts':124,'Sessions':4155,'Thread':131,'Everything':39923,'Source records':5872})){tab(t);assert.equal(count(),n,t)}
get('reset').click();get('query').value='N12';get('query').oninput();assert(get('cards').firstChild.textContent.includes('smaller answer'))
for(let [key,title] of [['Folders:F393','23,713'],['New results:J11','Fibonacci'],['Archive audit:CONV-10','Hermitian'],['Programs:S1','resolvability'],['Programs:S7','damped'],['Selections:S7','rigidity'],['Selections:X11','second entropy'],['Selections:N12','smaller answer']]){
 w.location.hash=key;w.onhashchange();assert.equal(count(),1);assert(get('cards').textContent.includes(title));get('reset').click()
}
tab('Programs');get('waves').value='1';get('waves').onchange();assert.equal(count(),24)
tab('Everything');get('groups').value='Manuscripts';get('groups').onchange();assert.equal(count(),18)
for(let a of d.querySelectorAll('a'))if(a.href.startsWith('file:'))assert(fs.existsSync(url.fileURLToPath(a.href)),a.href)
assert.deepEqual(errors,[]);console.log('Passed 20 sections, ID collisions, direct navigation, rank filters, reset, paging, file links and text search.');dom.window.close()
