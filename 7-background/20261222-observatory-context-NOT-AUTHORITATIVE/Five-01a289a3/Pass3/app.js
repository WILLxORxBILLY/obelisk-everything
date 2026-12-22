const $=id=>document.getElementById(id),page=$('page'),esc=x=>String(x).replaceAll('&','&amp;').replaceAll('<','&lt;').replaceAll('>','&gt;').replaceAll('"','&quot;')
const names={J:'Joint records',O:'Otherness',P:'Prior art',C:'Clock',B:'One bit',X:'Copy'},rows=D.ledger.rows,files=Object.entries(D.files)
const ref=id=>'<a class="ref" href="#turn/'+id+'">'+id+'</a>'
const cite=t=>t.replace(/\b[JOCBPX]\d{3}\b/g,x=>D.turns[x]?ref(x):x)
const related=(k,x)=>'<a href="#file/'+k+'"><b>'+esc(x.title)+'</b><br><small>'+esc(x.paths[0].split('/').slice(-3).join('/'))+'　·　'+(x.direct.length?'Linked from ':'Companion for ')+x.turns.join(' ')+'</small></a>'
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
 let x=rows.find(z=>z.id==id),ts=D.turns[id],pos=rows.indexOf(x),F=files.filter(([k,f])=>f.turns.includes(id))
 page.innerHTML='<div class="caps">'+names[id[0]]+'　 /　'+id+'　 /　'+x.status+'</div><h1>'+esc(x.question)+'</h1><article><p>'+esc(x.result)+'</p><p><b>Given </b>'+esc(x.record)+'</p><p><b>Test </b>'+esc(x.test)+'</p></article><div class="bar">'+[rows[pos-1],rows[pos+1]].filter(Boolean).map(r=>ref(r.id)).join(' ')+'　<a href="#book/'+id[0]+'">Read audit</a>　<a href="#book/Full'+id[0]+'">Full derivation</a>　<a href="#turns">All turns</a></div><details class="list"><summary>Reduction and computational evidence</summary>'+x.topics.map(t=>'<a href="#turns/'+t+'">'+D.ledger.titles[t]+'</a>').join('')+'<p>'+x.same+' entries share this initial question profile. The profile first reaches its final group at depth '+x.depth+'. '+(x.witness?'One separating example is '+ref(x.witness)+'.':'')+' These are editorial tags. <a href="receipts/'+x.receipt+'.json">Receipt at step '+x.step+'</a></p></details><details class="list rows" '+(F.length?'open':'')+'><summary>'+F.length+' proof sources and companion files</summary>'+F.map(z=>related(...z)).join('')+'</details><h2>Source transcript</h2><small>'+ts.length+' messages　·　'+x.time+'　·　<a href="codex://threads/'+D.meta.threads[id[0]].id+'">Original session</a></small>'
 for(let z of ts){
  let el=document.createElement(z.role=='C'?'details':'section');el.className='list'
  let title=({U:'Request',C:'Progress',A:'Answer'})[z.role]+'　·　'+z.o+'　·　'+z.time.slice(11,19)+' UTC'
  el.innerHTML=(z.role=='C'?'<summary>'+title+'</summary>':'<div class="caps">'+title+'</div>')+'<div class="source">'+esc(z.text)+'</div>';page.append(el)
  if(z.role==='A'){
   let btn=document.createElement('button');btn.textContent='Typeset answer';let raw=el.querySelector('.source')
   el.insertBefore(btn,raw)
   btn.onclick=()=>{
    if(raw.hidden){raw.hidden=false;el.querySelector('article')?.remove();btn.textContent='Typeset answer';return}
    let prose=render(z.text.replace(/!\[([^\]]*)\]\([^)]+\)/g,'[$1]'))
    for(let q of prose.querySelectorAll('img,iframe,object,embed,link,script'))q.remove()
    raw.hidden=true;el.append(prose);btn.textContent='Show original text'
   }
  }
 }
}
function source(k,line){
 let f=D.files[k];page.innerHTML='<div class="caps">Source file　 /　'+k+'</div><h1>'+esc(f.title)+'</h1><p>'+f.turns.map(ref).join(' ')+'</p><small>'+esc(f.paths.join(' · '))+'</small><p><a href="'+f.stored+'">Open original file</a>　 ·　<a href="#library">Library</a></p>'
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
function go(){
 let [view='book',k,n]=(location.hash.slice(1)||'book/Foundations').split('/')
 let last='';$('contents').innerHTML=Object.entries(D.docs).map(([a,b])=>{let t=b.part!==last?'<strong>'+b.part+'</strong>':'';last=b.part;return t+'<a class="'+(a===k?'active':'')+'" href="#book/'+a+'">'+b.title+'</a>'}).join('')
 $('toc').open=innerWidth>850;scrollTo(0,0)
 if(view==='book'){let hs=book(k);if(n)hs[n]?.scrollIntoView()}else if(view==='turn')turn(k);else if(view==='file')source(k,n);else list(view,k)
 document.title=(page.querySelector('h1')?.textContent||'Research')+' · Obelisk'
}
onhashchange=go;go()
