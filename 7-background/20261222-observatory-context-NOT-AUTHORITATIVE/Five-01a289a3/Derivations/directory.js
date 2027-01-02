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
