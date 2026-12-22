const answerMap=new Map(Object.entries(D.turns).flatMap(([id,z])=>z.filter(x=>x.role==='A').map(x=>[id+'/'+x.o,Array.from(x.text)])))
const passage=u=>answerMap.get(u.id+'/'+u.o).slice(u.a,u.b).join('')
function original(text){
 let prose=render(text.replace(/!\[([^\]]*)\]\([^)]+\)/g,'[$1]').replace(/\]\(<?(\/Users\/will\/[^>\n)]+)>?\)/g,(_,p)=>'](file://'+encodeURI(p)+')'))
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
