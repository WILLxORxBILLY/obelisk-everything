const get=x=>document.getElementById(x);
const items=JSON.parse(get('entries').textContent);
let offset=0,chosen=34;
const create=(tag,content,cl='')=>{const e=document.createElement(tag);e.className=cl;e.textContent=content;return e};
for(const l of [...new Set(items.map(t=>t.lane))].sort())get('lane').add(new Option(l,l));
function inspect(t){
 const d=get('detail');d.replaceChildren();d.scrollTop=0;
 const field=(s,v)=>d.append(create('div',s,'field'),create('div',v,'answer'));
 d.append(create('div','#'+t.id+'  /  '+t.lane+'  /  '+t.status,'eyebrow'));
 field('Captured passage',t.claim);field('Registry interpretation',t.description);
 field('Source and Unicode slice',t.ref);field('Message digest',t.digest);
 if(t.program){
  const l=create('a',t.path);l.href='../house-29203/network/meaning/'+t.path;
  d.append(create('div','Executable source','field'),l);
  field('Source digest',t.program.sha256);
  field('Receipt · '+t.program.judgments+' requested judgments',t.program.receipt);
  field('Hermes snapshot',t.overlap?'Source and receipt match':'No matching receipt in the earlier cut');
  field('Later native replay','Receipt ID matched in the separate 224-program ledger');
  field('Formal run table','No exact source digest in this snapshot');
 }else field('Executable source','No dedicated program in this register');
 if(/^[a-f0-9-]{36}$/.test(t.thread)){const l=create('a','Open source thread ↗');l.href='codex://threads/'+t.thread;d.append(l)}
}
function show(){
 const term=get('term').value.toLowerCase().trim(),lane=get('lane').value,state=get('state').value;
 const list=items.filter(t=>(!term||[t.id,t.path,t.claim,t.description,t.ref,t.program?.sha256,t.program?.receipt].join(' ').toLowerCase().includes(term))&&(!lane||t.lane===lane)&&(!state||(state==='hermes'?t.overlap:state===(!t.program?'none':t.status==='partial'?'partial':'scoped'))));
 const step=8;offset=Math.max(0,Math.min(offset,step*Math.floor((list.length-1)/step)));
 const page=list.slice(offset,offset+step);
 if(!page.some(t=>t.id===chosen))chosen=page[0]?.id;
 get('found').textContent=page.length?(offset+1)+'–'+(offset+page.length)+' of '+list.length:'No matches';
 get('prev').disabled=offset===0;get('next').disabled=offset+step>=list.length;
 get('rows').replaceChildren();get('detail').replaceChildren();
 for(const t of page){
  const b=create('button','');b.setAttribute('aria-pressed',String(chosen===t.id));
  b.append(create('small','#'+t.id+'  /  '+t.lane+'  /  '+(t.path?t.status:'no program')),create('span',t.path?.split('/').pop()||t.claim.slice(0,60)));
  b.onclick=()=>{chosen=t.id;show();if(matchMedia('(max-width:700px)').matches)get('detail').scrollIntoView({block:'start'})};
  get('rows').append(b);if(t.id===chosen)inspect(t);
 }
}
function reset(){get('term').value='';get('lane').value='';get('state').value='';offset=32;chosen=34;show()}
for(const k of ['term','lane','state'])get(k).oninput=()=>{offset=0;chosen=null;show()};
get('prev').onclick=()=>{offset-=8;show()};get('next').onclick=()=>{offset+=8;show()};get('reset').onclick=reset;
reset();
const links=[...document.querySelectorAll('nav a')];
const sections=[...document.querySelectorAll('main section')];
function mark(){let id=sections.filter(s=>s.getBoundingClientRect().top<120).pop()?.id;for(const a of links)a.classList.toggle('active',a.hash==='#'+id)}
addEventListener('scroll',mark,{passive:true});mark();
