const $=id=>document.getElementById(id),page=$('page'),esc=x=>String(x).replaceAll('&','&amp;').replaceAll('<','&lt;').replaceAll('>','&gt;').replaceAll('"','&quot;')
const names={J:'Joint records',O:'Otherness',P:'Prior art',C:'Clock',B:'One bit',X:'Copy'},rows=D.ledger.rows,files=Object.entries(D.files)
const ref=id=>'<a class="ref" href="#turn/'+id+'">'+id+'</a>'
const cite=t=>t.replace(/\b[JOCBPX]\d{3}\b/g,x=>D.turns[x]?ref(x):x)
const related=(k,x)=>'<a href="#file/'+k+'"><b>'+esc(x.title)+'</b><br><small>'+esc(x.paths[0].split('/').slice(-3).join('/'))+'　·　'+(x.direct.length?'Direct and companion references ':'Companion for ')+x.turns.join(' ')+'</small></a>'
function render(body){
 let math=[]
 const take=(s,display)=>{let token='ZZFORM'+math.length+'ZZ';try{math.push(katex.renderToString(s.trim(),{displayMode:display,throwOnError:true,strict:false,trust:false,output:'html'}))}catch{math.push('<code class="katex-error">'+esc(s)+'</code>')}return token}
 let md=body.replace(/\$\$([\s\S]*?)\$\$|\\\[([\s\S]*?)\\\]/g,(_,a,b)=>take(a??b,true)).replace(/\$([^$\n]+?)\$|\\\((.+?)\\\)/g,(_,a,b)=>take(a??b,false))
 md=md.replace(/<(?!https?:\/\/)/g,'&lt;')
 let html=marked.parse(md)
 let box=document.createElement('article');box.innerHTML=html
 let walker=document.createTreeWalker(box,NodeFilter.SHOW_TEXT),a=[]
 while(walker.nextNode())a.push(walker.currentNode)
 for(let t of a)if(!t.parentElement.closest('code,pre,a')){let s=esc(t.textContent);s=cite(s).replace(/ZZFORM(\d+)ZZ/g,(_,i)=>math[i]);let tmp=document.createElement('template');tmp.innerHTML=s;t.replaceWith(tmp.content)}
 for(let e of box.querySelectorAll('a'))if(!/^(https?:|file:|#|codex:|[.a-zA-Z0-9_-])/.test(e.getAttribute('href')||'')||/^javascript:/i.test(e.getAttribute('href')))e.removeAttribute('href')
 return box
}
function book(k){
 let x=D.docs[k]||Object.values(D.docs)[0]
 page.innerHTML='<div class="caps">'+x.part+'　 /　 '+x.title+'</div>'
 let el=render(x.body);page.append(el)
 let hs=[...el.querySelectorAll('h2,h3')]
 if(hs.length){let summary=document.createElement('details');summary.className='list';summary.innerHTML='<summary>In this chapter　·　'+hs.length+' sections</summary>'+hs.map((h,i)=>'<a href="#book/'+k+'/'+i+'">'+esc(h.textContent)+'</a>').join('');el.querySelector('h1')?.after(summary)}
 page.insertAdjacentHTML('beforeend','<hr><a href="'+x.path+'">Markdown source</a>　 ·　<a href="#turns">Explore the source turns</a>')
 return hs
}
function turn(id){
 let x=rows.find(z=>z.id==id),ts=D.turns[id],pos=rows.indexOf(x),F=files.filter(([k,f])=>f.turns.includes(id)).sort((a,b)=>+b[1].direct.includes(id)-a[1].direct.includes(id))
 page.innerHTML='<div class="caps">'+names[id[0]]+'　 /　'+id+'　 /　'+x.status+'</div><h1>'+esc(x.question)+'</h1><article><p>'+esc(x.result)+'</p><p><b>Given </b>'+esc(x.record)+'</p><p><b>Test </b>'+esc(x.test)+'</p></article><div class="bar">'+[rows[pos-1],rows[pos+1]].filter(Boolean).map(r=>ref(r.id)).join(' ')+'　<a href="#book/'+id[0]+'">Detailed volume</a>　<a href="#book/Proof'+id[0]+'">Restored proofs</a>　<a href="#passages/'+id+'">Original passages</a>　<a href="#book/Audit'+id[0]+'">Earlier audit</a>　<a href="#book/Full'+id[0]+'">Full derivation</a>　<a href="#turns">All turns</a></div><details class="list"><summary>Reduction and computational evidence</summary>'+x.topics.map(t=>'<a href="#turns/'+t+'">'+D.ledger.titles[t]+'</a>').join('')+'<p>'+x.same+' entries share this initial question profile. The profile first reaches its final group at depth '+x.depth+'. '+(x.witness?'One separating example is '+ref(x.witness)+'.':'')+' These are editorial tags. <a href="receipts/'+x.receipt+'.json">Receipt at step '+x.step+'</a></p></details><details class="list rows" '+(F.length&&F.length<=10?'open':'')+'><summary>'+F.length+' proof sources and companion files</summary>'+F.map(z=>related(...z)).join('')+'</details><h2>Source transcript</h2><small>'+ts.length+' messages　·　'+x.time+'　·　<a href="codex://threads/'+D.meta.threads[id[0]].id+'">Original session</a></small>'
 const der=D.outline.filter(u=>u.refs.includes(id)),mods=Object.entries(D.models).filter(([p,u])=>u.turns.includes(id))
 page.querySelector('.bar').insertAdjacentHTML('afterend','<div class="sets"><details class="list" open><summary>'+der.length+' chapter sections citing this turn or its range</summary>'+der.map(u=>'<div><a href="#book/'+u.k+'/'+u.j+'">'+esc(D.docs[u.k].title)+'　·　'+esc(u.h)+'</a></div>').join('')+'</details>'+(mods.length?'<details class="list"><summary>'+mods.length+' original readers and models</summary>'+mods.map(([p,u])=>modelCard(p,u)).join('')+'</details>':'')+'</div>')
 for(let z of ts){
  let el=document.createElement(z.role=='C'?'details':'section');el.className='list'
  let title=({U:'Request',C:'Progress',A:'Answer'})[z.role]+'　·　'+z.o+'　·　'+z.time.slice(11,19)+' UTC'
  el.innerHTML=(z.role=='C'?'<summary>'+title+'</summary>':'<div class="caps">'+title+'</div>')+'<div class="source">'+esc(z.text)+'</div>';page.append(el)
  if(z.role==='A'){
   let btn=document.createElement('button');btn.textContent='Typeset answer';let raw=el.querySelector('.source')
   el.insertBefore(btn,raw)
   btn.onclick=()=>{
    if(raw.hidden){raw.hidden=false;el.querySelector('article')?.remove();btn.textContent='Typeset answer';return}
    let prose=original(z.text)
    for(let q of prose.querySelectorAll('img,iframe,object,embed,link,script'))q.remove()
    raw.hidden=true;el.append(prose);btn.textContent='Show original text'
   };btn.click()
  }
 }
}
function source(k,line){
 let f=D.files[k];page.innerHTML='<div class="caps">Source file　 /　'+k+'</div><h1>'+esc(f.title)+'</h1><p>'+f.turns.map(ref).join(' ')+'</p><small>'+esc(f.paths.join(' · '))+'</small><p><a href="'+f.stored+'">Open original file</a>　 ·　<a href="#library">Library</a></p>'
 if(f.body&&k.endsWith('.md')&&!line){let box=document.createElement('details');box.open=true;box.className='list';box.innerHTML='<summary>Read manuscript with equations</summary>';box.append(original(f.body));page.append(box)}
 if(f.body){let a=f.body.split('\n'),n=Number(line||1)-1;page.insertAdjacentHTML('beforeend','<pre>'+esc(a.slice(0,n).join('\n'))+'\n<span class="hit" id="line">'+esc(a[n])+'</span>\n'+esc(a.slice(n+1).join('\n'))+'</pre>');if(line)$('line').scrollIntoView({block:'center'})}
}
function list(which,topic){
 let turns=which==='turns',lean=which==='decls',sects=which==='sections',a=turns?rows:lean?D.index.decls:sects?D.index.sections:files
 page.innerHTML='<div class="caps">Research archive　 /　 '+a.length.toLocaleString()+' entries</div><h1>'+(turns?'Turn by turn':lean?'Lean declarations':sects?'Manuscript sections':'Proof library')+'</h1><p>'+(turns?'Search every user message, progress update and answer in the snapshot.':lean?'Search declaration names and statement excerpts. Select a result for the source and surrounding proof. The index is textual and can include repeated declarations across files.':sects?'Choose a heading to go to the original text.':'Search manuscripts, proof sources and their text. PDF files are indexed by name. <a href="#sections">Browse manuscript headings</a>. Companion files supplement the explicit links.')+'</p><div class="bar"><input id="find" type="search" placeholder="Search words or turn ID" aria-label="Search"><select id="thread" aria-label="Session"><option value="">All sessions</option>'+Object.entries(names).map(([k,t])=>'<option value="'+k+'">'+t+'</option>').join('')+'</select></div>'+(turns?'<select id="topic" aria-label="Topic"><option value="">All questions</option>'+Object.entries(D.ledger.titles).map(([k,t])=>'<option value="'+k+'">'+t+'</option>').join('')+'</select>':'')+'<p id="count" class="note"></p><div id="items"></div><button id="more">Show more</button>'
 let terms=a.map(e=>(turns?e.id+' '+e.question+' '+e.result+' '+D.turns[e.id].map(z=>z.text).join('\n'):lean||sects?e.join(' '):e[1].paths.join(' ')+' '+e[1].turns.join(' ')+' '+e[1].title+' '+(e[1].body||'')).toLowerCase())
 if(topic&&turns)$('topic').value=topic
 let max=80
 function update(){
 let q=$('find').value.toLowerCase().trim(),k=$('thread').value,t=$('topic')?.value
 let out=a.filter((e,i)=>terms[i].includes(q)&&(!t||e.topics.includes(t))&&(!k||(turns?[e.id]:lean||sects?e[sects?3:5].split(' '):e[1].turns).some(id=>id[0]==k)))
 $('count').textContent=out.length.toLocaleString()+' results';$('more').hidden=out.length<=max
 $('items').innerHTML=out.slice(0,max).map(e=>turns?'<a href="#turn/'+e.id+'"><small>'+e.id+'　·　'+names[e.id[0]]+'　·　'+e.bodies+' messages</small><br><b>'+esc(e.question)+'</b><p>'+esc(e.result)+'</p></a>':lean?'<a href="#file/'+e[0]+'/'+e[1]+'"><small>'+e[5]+'　·　Line '+e[1]+'</small><br><b>'+esc(e[3])+'</b><code>'+esc(e[4])+'</code></a>':sects?'<a href="#file/'+e[0]+'/'+e[1]+'"><small>'+e[3]+'　·　Line '+e[1]+'</small><br><b>'+esc(e[2])+'</b></a>':related(...e)).join('')
 }
 $('more').onclick=()=>{max+=80;update()};for(let z of ['find','thread','topic'])if($(z))$(z).oninput=()=>{max=80;update()};update()
}
const extURL=p=>'file://'+p.split('/').map(encodeURIComponent).join('/')
function modelCard(p,u){
 return '<div class="panel"><small>'+esc(u.type)+'　·　'+esc(p.split('/').slice(-3).join('/'))+'</small><a class="title" href="'+extURL(p)+'">'+esc(u.label.replaceAll('*','')||p.split('/').pop())+'</a>'+u.turns.map(ref).join(' ')+'</div>'
}
function directory(view,topic){
 let model=view==='models'
 let list=model?Object.entries(D.models):D.outline
 page.innerHTML='<div class="caps">Index　 /　 '+list.length+' entries</div><h1>'+(model?'Original models and readers':'Derivations across the book')+'</h1><p>'+(model?'Existing local pages, three-dimensional objects, notebooks and media linked from the six sessions. Links open the original files.':'Search inside the arguments by term, symbol or turn ID. Select a heading to read the proof in context. Turn links include ranges cited by each section.')+'</p><div class="bar"><input id="find" type="search" placeholder="Search the index" aria-label="Search index"><select id="thread" aria-label="Session"><option value="">All sessions</option>'+Object.entries(names).map(([k,t])=>'<option value="'+k+'">'+t+'</option>').join('')+'</select></div><small id="count"></small><div class="cards" id="items"></div><button id="more">Show more</button>'
 let max=36
 function update(){
  const k=$('thread').value,q=$('find').value.toLowerCase().trim()
  let result=list.filter(u=>{
   let ids=model?u[1].turns:u.refs
   if(k&&!ids.some(t=>t[0]===k))return false
   if(!q)return true
   return (ids.join(' ')+' '+(model?u[0]+' '+u[1].label:D.docs[u.k].title+' '+u.h+' '+D.docs[u.k].body.slice(u.start,u.end))).toLowerCase().includes(q)
  })
  $('count').textContent=result.length+' results';$('more').hidden=result.length<=max
  $('items').innerHTML=result.slice(0,max).map(u=>model?modelCard(...u):'<div class="panel"><small>'+esc(u.part)+'　/　'+esc(D.docs[u.k].title)+'</small><a class="title" href="#book/'+u.k+'/'+u.j+'">'+esc(u.h)+'</a>'+u.refs.map(ref).join(' ')+'</div>').join('')
 }
 $('more').onclick=()=>{max+=36;update()};$('find').oninput=$('thread').oninput=()=>{max=36;update()};update()
}
function compareModel(k,t,s,N) {
 const labels=Array.from({length:k},(_,i)=>i%2**t),pairs=[],C=k*(k-1)/2
 for(let i=0;i<k;i++)for(let j=i+1;j<k;j++)pairs.push([i,j,labels[i]!==labels[j]])
 const hidden=pairs.filter(x=>!x[2]).length
 let fib=[2n,3n];while(fib.length<=N)fib.push(fib[fib.length-1]+fib[fib.length-2])
 const m=Math.ceil(Math.log2(k)),cost=[1+N*3+3,(N+2)**2,fib[N].toString(),(2n**BigInt(N+1)).toString()]
 return {C,hidden,labels,pairs,complete:Math.ceil(m/(s-1)),tree:m,cost}
}
function lab(){
 page.innerHTML='<div class="caps">Executable models　 /　 IV</div><h1>What survives a comparison?</h1><article>Choose how many roles were lost and how many binary partitions the same origin may be asked to answer. The drawing shows one optimal assignment. Every line is an independent unknown bit of the relative restoration.</article><div id="sliders" class="bar"></div><div id="chart"></div><h2>Which commands are allowed?</h2><p>Compare exact reversible machines. The first two rows start with two visible bits. The last two start with one.</p><div id="times"></div><div id="costs"></div>'
 function slider(id,txt,lo,hi,start,box){$(box).insertAdjacentHTML('beforeend','<label>'+txt+'　<b id="v'+id+'">'+start+'</b><br><input aria-label="'+txt+'" type="range" id="'+id+'" min="'+lo+'" max="'+hi+'" value="'+start+'"></label>')}
 slider('roles','Missing roles',2,16,11,'sliders');slider('cuts','Cuts',0,4,2,'sliders');slider('copies','Copies',2,10,5,'sliders');slider('time','Horizon',0,50,7,'times')
 function refresh(){
  const [k,t,s,N]=['roles','cuts','copies','time'].map(id=>{let v=Number($(id).value);$('v'+id).textContent=v;return v})
  const {C,hidden,labels,pairs,complete,tree,cost}=compareModel(k,t,s,N)
  const pt=i=>{let a=2*Math.PI*i/k;return [280+211*Math.sin(a),257-211*Math.cos(a)]}
  let svg='<svg viewBox="0 0 560 514" style="display:block;max-width:550px;margin:auto;width:100%" role="img" aria-label="'+hidden+' pairs hidden out of '+C+'">'
  for(let [i,j,seen] of pairs.sort((a,b)=>Number(b[2])-Number(a[2]))){let [x,y]=pt(i),[u,v]=pt(j);svg+='<line x1="'+x+'" y1="'+y+'" x2="'+u+'" y2="'+v+'" stroke="'+(seen?'#649b93':'#ad4320')+'" stroke-width="'+(seen?'1.4':'3.3')+'" opacity="'+(seen?'.48':'1')+'"/>'}
  labels.forEach((v,i)=>{let [x,y]=pt(i);svg+='<circle cx="'+x+'" cy="'+y+'" r="22" fill="#173639"/><text x="'+x+'" y="'+(y+4)+'" fill="white" font-family="monospace" font-size="13" text-anchor="middle">'+(t?v.toString(2).padStart(t,'0'):'–')+'</text>'})
  $('chart').innerHTML='<p><b style="color:#ad4320">'+hidden+' hidden bits</b>　·　'+(C-hidden)+' observed　·　'+(1n<<BigInt(hidden)).toLocaleString()+' possible relative graphs</p>'+svg+'</svg><small>Each site displays its side choices. Thick rust lines join sites that no cut separates. Thin green lines have been read.</small><p>With '+s+' copies, a complete meeting network needs <b>'+complete+'</b> sweeps. A tree needs <b>'+tree+'</b>. The common origin still has '+C+' free bits.　<a href="#book/Cuts">Cut proof</a>　·　<a href="#book/Network">Network proof</a></p>'
  $('costs').innerHTML='<table><tr><th>Permitted commands</th><th>Slots</th></tr>'+['Reset both together','Independent resets and waits','Reset to zero or swap','Reset to zero or reset to one'].map((v,i)=>'<tr><td>'+v+'</td><td>'+BigInt(cost[i]).toLocaleString()+'</td></tr>').join('')+'</table><a href="#book/Growth">Derive the costs</a>'
 }
 for(let id of ['roles','cuts','copies','time'])$(id).oninput=refresh
 refresh()
}
const answerMap=new Map(Object.entries(D.turns).flatMap(([id,z])=>z.filter(x=>x.role==='A').map(x=>[id+'/'+x.o,Array.from(x.text)])))
const passage=u=>answerMap.get(u.id+'/'+u.o).slice(u.a,u.b).join('')
function original(text){
 let prose=render(text.replace(/!\[([^\]]*)\]\([^)]+\)/g,'[$1]').replace(/\]\(<?(\/Users\/will\/[^>\n)]+)>?\)/g,(_,p)=>'](file://'+encodeURI(D.relocated[p]||p)+')'))
 for(let q of prose.querySelectorAll('img,iframe,object,embed,link,script,style,form'))q.remove()
 return prose
}
function passages(scope){
 page.innerHTML='<div class="caps">Historical proofs　 /　 original answers</div><h1>Follow an argument</h1><p>Search complete answer passages, including notation. Open a passage for its original reasoning. Select its turn for the question, corrections, proof files and models. Check historical claims against later results.</p><div class="bar"><input id="find" aria-label="Search original arguments" placeholder="Formula, phrase or turn"><select id="thread"><option value="">All sessions</option>'+Object.entries(names).map(([k,n])=>'<option value="'+k+'">'+n+'</option>').join('')+'</select></div><p id="count"></p><div id="items"></div><button id="more">Show more</button>'
 let cap=36,terms=D.excerpts.map(u=>(u.id+' '+passage(u)).toLowerCase())
 if(scope)$('find').value=scope
 function show(){
  let q=$('find').value.trim().toLowerCase(),t=$('thread').value
  let xs=D.excerpts.filter((u,i)=>(!t||t===u.id[0])&&terms[i].includes(q))
  $('count').textContent=xs.length.toLocaleString()+' passages';$('more').hidden=xs.length<=cap
  $('items').innerHTML=xs.slice(0,cap).map((u,i)=>'<div class="panel"><small>'+ref(u.id)+'　·　'+u.count+' words　·　<a href="#book/Proof'+u.id[0]+'">Restored derivation</a></small><details class="list"><summary>'+esc(u.label||'Original text')+'</summary></details></div>').join('')
  for(let [i,node] of [...$('items').querySelectorAll('details')].entries())node.ontoggle=()=>{if(node.open&&!node.querySelector('article'))node.append(original(passage(xs[i])))}
 }
 $('more').onclick=()=>{cap+=36;show()};$('find').oninput=$('thread').onchange=()=>{cap=36;show()};show()
}

function cliqueModel(t,depth,words){
 let k=2**t+1,visible=[],hidden=[],edges=k*(k-1)/2
 for(let i=0;i<k;i++)for(let j=0;j<i;j++)((words[i]^words[j])&((1<<depth)-1)?visible:hidden).push([i,j])
 return {k,visible,hidden,edges,atoms:2**(edges-1),fibre:hidden.length?2**(hidden.length-1):0}
}
function collision(){
 page.innerHTML='<div class="caps">Mathematical model　 /　 COPY · OTHERNESS</div><h1>Two laws, one observation</h1><article><p>One preparation chooses a graph of even parity. The other chooses odd parity. Each is uniform within its class. Each question gives a cut, revealing the edges whose endpoints are on different sides. The same graph remains in use.</p><div class="bar"><label>Free clique <select id="size"><option value="1">3 roles</option><option value="2" selected>5 roles</option><option value="3">9 roles</option></select></label><label>Questions <select id="depth"></select></label><button id="reset">Restore balanced cuts</button></div><div id="diagram"></div><div id="wordcontrols"></div><p id="explain"></p><p><a href="#book/MainSupport">Read the extremal proof</a>　·　<a href="#lab">Network and memory model</a></p></article>'
 let words=[]
 function init(){
  let t=Number($('size').value)
  words=Array.from({length:2**t+1},(_,i)=>i)
  $('depth').innerHTML=Array.from({length:t+2},(_,i)=>'<option value="'+i+'" '+(i==t?'selected':'')+'>'+i+'</option>').join('')
  draw()
 }
 function draw(){
  let t=Number($('size').value),d=Number($('depth').value),m=cliqueModel(t,d,words),coord=words.map((w,i)=>[240+176*Math.sin(2*Math.PI*i/m.k),220-176*Math.cos(2*Math.PI*i/m.k)])
  let svg='<svg viewBox="0 0 480 440" style="width:100%;max-width:520px;display:block;margin:auto" role="img" aria-label="Visible edges in green, hidden edges dashed in orange">'
  for(let [group,c,attr] of [[m.visible,'#226962','stroke-width="1.6"'],[m.hidden,'#bd4417','stroke-dasharray="7 4" stroke-width="4"']])for(let [u,v] of group)svg+='<line x1="'+coord[u][0]+'" y1="'+coord[u][1]+'" x2="'+coord[v][0]+'" y2="'+coord[v][1]+'" stroke="'+c+'" '+attr+'/>'
  coord.forEach(([x,y],i)=>{svg+='<g transform="translate('+x+','+y+')"><circle r="21" fill="#123639"/><text fill="white" font-size="16" text-anchor="middle" y="6">'+(i+1)+'</text></g>'})
  $('diagram').innerHTML=svg+'</svg><p><b style="color:#226962">'+m.visible.length+' revealed</b> · <b style="color:#bd4417">'+m.hidden.length+' hidden</b> · '+m.atoms.toLocaleString()+' graphs per law</p>'
  $('wordcontrols').innerHTML=d?'<small>Change a role’s side on any question. Each row is one cut.</small>'+Array.from({length:d},(_,j)=>'<div style="margin:6px 0">Q'+(j+1)+'　'+words.map((w,i)=>'<button style="padding:6px;margin:2px;background:'+((w>>j)&1?'#15685f':'#e2ede5')+';color:'+((w>>j)&1?'white':'#123639')+'" data-i="'+i+'" data-j="'+j+'" aria-pressed="'+Boolean((w>>j)&1)+'">'+(i+1)+'</button>').join('')+'</div>').join(''):''
  for(let btn of $('wordcontrols').querySelectorAll('button'))btn.onclick=()=>{words[+btn.dataset.i]^=1<<Number(btn.dataset.j);draw()}
  $('explain').textContent=m.fibre?'Both laws give exactly '+m.fibre.toLocaleString()+' completions of each observed word. Flipping the unseen edge '+m.hidden[0].map(i=>i+1).join('–')+' pairs the even and odd completions.':'Every edge is visible. Computing parity identifies the preparation with certainty.'
 }
 $('size').onchange=$('reset').onclick=init;$('depth').onchange=draw;init()
}

function archives(){
 page.innerHTML='<div class="caps">Proofs from the session packages</div><h1>Archive contents</h1><p>The earlier library lacked these file hashes. This includes older versions and diagrams. The turn identifiers indicate which answer cited the package. Select the title to read the recovered text or open the local model. Unpacked code has not been executed.</p><div class="bar"><input id="afind" aria-label="Search archive" placeholder="Topic, file, turn or formula"><select id="atype"><option value="">All formats</option>'+['md','tex','lean','pdf','svg','glb','html'].map(x=>'<option value=".'+x+'">'+x+'</option>').join('')+'</select></div><p id="acount"></p><div id="aitems"></div>'
 function show(){
 let q=$('afind').value.toLowerCase(),type=$('atype').value
 let f=D.archives.map((x,i)=>[x,i,D.files[x.sha256.slice(0,12)+x.extension]]).filter(([x,i,z])=>(!type||x.extension===type)&&[x.turns,x.member,z?.body||''].join(' ').toLowerCase().includes(q))
 $('acount').textContent=f.length+' matches'
 $('aitems').innerHTML=f.map(([x,i,z])=>'<div class="panel"><small>'+i+' · '+esc(x.member)+' · '+x.turns.split(' ').map(ref).join(' ')+'</small><a class="title" href="'+(z?'#file/'+x.sha256.slice(0,12)+x.extension:x.file?(x.file.startsWith('/')?extURL(x.file):x.file):extURL(x.archive))+'">'+esc(z?.title||x.member.split('/').pop())+'</a><small>'+(x.file?esc(x.origin):'ZIP only · opens source archive')+'</small></div>').join('')
 }
 $('afind').oninput=$('atype').onchange=show;show()
}

function go(){
 let [view='book',k,n]=(location.hash.slice(1)||'book/NewWhole').split('/')
 let last='';$('contents').innerHTML=Object.entries(D.docs).map(([a,b])=>{let t=b.part!==last?'<strong>'+b.part+'</strong>':'';last=b.part;return t+'<a class="'+(a===k?'active':'')+'" href="#book/'+a+'">'+b.title+'</a>'}).join('')
 $('toc').open=innerWidth>850;scrollTo(0,0)
 if(view==='archives')archives();else if(view==='collision')collision();else if(view==='passages')passages(k);else if(view==='book'){let hs=book(k);if(n)hs[n]?.scrollIntoView();let a=document.querySelector('aside a.active');if(a&&innerWidth>850)a.scrollIntoView({block:'nearest'})}else if(view==='turn')turn(k);else if(view==='file')source(k,n);else if(view==='lab')lab();else if(view==='derive'||view==='models')directory(view,k);else list(view,k)
 document.title=(page.querySelector('h1')?.textContent||'Research')+' · Obelisk'
}
onhashchange=go;go()
