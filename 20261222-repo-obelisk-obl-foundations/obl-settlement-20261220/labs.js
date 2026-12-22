const el=id=>document.getElementById(id);
const esc=x=>String(x).replaceAll('&','&amp;').replaceAll('<','&lt;').replaceAll('>','&gt;').replaceAll('"','&quot;');
function options(id,entries){el(id).replaceChildren(...entries.map(([val,label])=>new Option(label,val)))}
const P=data.programs,C=data.cases;
function command(){
 const i=+el('program').value,j=+el('command').value;
 const [path,digest,mod,all]=P[i], [line,cmd,goal,ln,w]=all[j];
 el('verdict').innerHTML='<p class="mono">p'+i+'#'+j+' · '+esc(path)+' · line '+line+'</p><pre>'+esc(cmd)+'</pre><div class="label">Kernel checked · '+mod+' · line '+ln+'</div><pre>'+esc(goal)+'</pre><p class="mono">S'+digest+'.j'+j+'</p><a href="../house-29203/network/meaning/'+encodeURI(path)+'#L'+line+'">Source ↗</a> &nbsp; <a href="bridge/'+mod+'.lean#L'+ln+'">Lean declaration ↗</a><details><summary>Witness and counterexample data</summary><pre>'+esc(JSON.stringify(w,null,2))+'</pre></details>';
}
function program(){
 const i=+el('program').value;
 options('command',P[i][3].map(([line,q],j)=>[j,j+' · '+q.slice(0,125)]));
 command()
}
function selectCase(){
 if(el('result').selectedIndex===-1){el('detail').textContent='No matches. The program browser below is independent.';return}
 const i=+el('result').value,[lane,msg,interp,status,uid,a,b,p,work]=C[i];
 el('detail').innerHTML='<p class="mono">'+esc(uid)+' · ['+a+', '+b+')</p><p>'+esc(msg)+'</p><div class="label">Original interpretation · '+esc(status)+'</div><p>'+esc(interp)+'</p>'+(work?'<div class="label">Current disposition</div><p>'+esc(work[0])+'</p><div class="label">Remaining obligation</div><p>'+esc(work[1])+'</p>':'')+(p===null?'<b class="warn">No program attached. The browser below stays independent.</b>':'<b>Linked scope</b> &nbsp; '+esc(P[p][0]));
 if(p!==null){el('program').value=p;program()}
}
function filter(){
 const q=el('query').value.trim().toLowerCase(),ft=el('filter').value;
 const rows=C.map((c,i)=>[i,c]).filter(([i,c])=>(ft==='all'||ft==='open'&&c[8]||ft==='none'&&c[7]===null||ft==='partial'&&c[8]&&c[7]!==null)&&(!q||(/^\d+$/.test(q)?Number(q)===i:c.flat().join(' ').toLowerCase().includes(q))));
 options('result',rows.map(([i,c])=>[i,i+' · '+c[0]+' / '+c[1].slice(0,125)]));
 el('num').textContent=rows.length+' interpretations';selectCase()
}
options('program',P.map(([p,h,m,j],i)=>[i,'p'+i+' · '+p+' ('+j.length+')']));
el('program').onchange=program;el('command').onchange=command;el('result').onchange=selectCase;el('filter').onchange=filter;el('query').oninput=filter;
el('clear').onclick=()=>{el('query').value='';el('filter').value='all';filter()};filter();
const edges=[];
for(let a=0;a<5;a++)for(let b=a+1;b<5;b++)edges.push([a,b]);
const adjacent=w=>[0,4,7,9].reduce((m,e,i)=>m|((w>>e&1)<<i),0);
let slots,tree,historyRows,world,task;
function pair(x,y){
 let bit=0;
 edges.forEach(([a,b],i)=>bit^=(world>>i)&(((x>>a)&(y>>b))^((x>>b)&(y>>a)))&1);
 return bit
}
function paint(){
 let paths='',dots='';
 for(let i=0;i<5;i++){
  const x=60+125*i;
  for(let j=i+1;j<5;j++){
   const open=pair(slots[i],slots[j]),d=j-i;
   if(d===1)paths+='<path d="M'+x+' 155h125" stroke="'+(open?'#147460':'#c9d2c8')+'" stroke-width="5" '+(open?'':'stroke-dasharray="6 6"')+'/>';
   else if(open)paths+='<path d="M'+x+' 155q'+62.5*d+' '+(-67*d)+' '+125*d+' 0" fill="none" stroke="#bb7f50" stroke-width="2.8"/>';
  }
  let lit=Array.isArray(tree)&&(i===tree[0]||i===tree[0]+1);
  dots+='<circle cx="'+x+'" cy="155" r="20" fill="'+(lit?'#bd5935':'#143b37')+'"/><text x="'+x+'" y="162" text-anchor="middle" font-size="20" fill="white">'+i+'</text><text x="'+x+'" y="205" text-anchor="middle" font-size="17" fill="#143b37">'+[0,1,2,3,4].filter(j=>slots[i]>>j&1).join('⊕')+'</text>';
 }
 el('diagram').innerHTML=paths+dots;
 el('path').innerHTML=historyRows.map(([i,b])=>'<span class="chip">'+i+' → '+b+'</span>').join('')||'<span class="aside">No requests issued</span>';
 const target=world>>2&1;
 el('forward').disabled=el('finish').disabled=!Array.isArray(tree);
 el('reply').textContent=tree===null?'No winning tree within five requests':Array.isArray(tree)?'Next request at '+tree[0]+' and '+(tree[0]+1):'Returned '+tree+' · target '+target+(tree===target?' · correct':' · missed');
 el('reply').className=typeof tree==='number'&&tree!==target?'value warn':'value';
}
function reset(){
 slots=[1,2,4,8,16];tree=data.policies[task];world=+el('world').value;historyRows=[];paint()
}
function advance(){
 if(!Array.isArray(tree))return;
 const i=tree[0],x=slots[i],y=slots[i+1],r=pair(x,y);
 historyRows.push([i,r]);
 if(r&&el('mode').value==='yes'){slots[i]=x^y;slots[i+1]=x}
 tree=tree[1+r];paint()
}
function loadTask(){
 task=+el('task').value;const sample=data.tasks[task],m=adjacent(sample[0]),r=data.scores[task];
 let worlds=sample.concat(Array.from({length:1024},(_,i)=>i).filter(w=>!sample.includes(w)&&adjacent(w)===m));
 options('world',worlds.map((w,i)=>[w,'w'+w+(i<8?' · declared':' · additional')]));
 el('status').innerHTML='<b>Mask '+m+'</b> &nbsp; Minimum adaptive depth '+(data.depth[task]||'∞')+' · '+r.recovering_fixed_words+' winning fixed words at depth five';
 el('notes').textContent=r.training?'Correct on all 8 declared cases and '+r.held_out.correct+' of 56 additional cases in active mode.':r.obstructing_pairs.length?'At least one opposite-label pair survives five requests.':'Every opposite-label pair separates by depth five. A common tree still fails.';
 el('native').hidden=!r.training;el('native').href='inquiry/native/task'+('0'+task).slice(-2)+'.obl';reset()
}
options('task',data.tasks.map((w,i)=>[i,'#'+i+' · '+(data.policies[i]?'solved':'failed')]));
el('task').value='63';el('task').onchange=loadTask;el('world').onchange=el('mode').onchange=reset;
el('reset').onclick=reset;el('forward').onclick=advance;el('finish').onclick=()=>{while(Array.isArray(tree))advance()};
data.matrix.forEach((d,i)=>{const b=document.createElement('button');b.textContent=i+' · '+(d||'∞');b.onclick=()=>{el('task').value=i*6;loadTask()};el('masks').appendChild(b)});
loadTask();
const anchors=[...document.querySelectorAll('nav a')];
function highlight(){
 let current=anchors[0];for(const a of anchors)if(el(a.hash.slice(1)).getBoundingClientRect().top<120)current=a;
 if(current.classList.contains('active'))return;
 anchors.forEach(a=>a.classList.toggle('active',a===current));
 const bar=current.parentElement;
 if(innerWidth>820)bar.scrollTop=Math.max(0,current.offsetTop-bar.offsetHeight*.6);else bar.scrollLeft=Math.max(0,current.offsetLeft-25)
}
addEventListener('scroll',highlight,{passive:true});highlight();

function reference(){
 const th=Number(el('angle').value)*Math.PI/180, C=Math.cos(th),S=Math.sin(th);
 const sign=[Number(el('lift').value),-1,1][el('experiment').selectedIndex];
 const x=el('cohere').selectedIndex?0:sign;
 function pt(a,b,c){return [260+112*(a*C-b*S),150-112*(.925*c-.38*(a*S+b*C))]}
 const dot=pt(x,0,0);
 let picture='<circle cx="260" cy="150" r="112" fill="#eff4ed" stroke="#83a69d"/>';
 for(let i=0;i<3;i++){
  let points=[];
  for(let k=0;k<=120;k++){
   const t=k*Math.PI/60,v=[Math.cos(t),Math.sin(t)];v.splice(i,0,0);points.push(pt(...v).join(','))
  }
  const v=[0,0,0];v[i]=1.18;const pos=pt(...v);
  picture+='<polyline points="'+points.join(' ')+'" stroke="#abc7bb" stroke-width="1" fill="none"/><path stroke="#6d9388" stroke-dasharray="3 3" d="M260 150L'+pos.join(' ')+'"/><text x="'+pos[0]+'" y="'+(pos[1]+5)+'" text-anchor="middle" fill="#37584d" font-size="14">'+'XYZ'[i]+'</text>'
 }
 picture+='<path d="M260 150L'+dot.join(' ')+'" stroke="#aa4827" stroke-width="4"/><circle cx="'+dot[0]+'" cy="'+dot[1]+'" r="8" fill="#aa4827"/>';
 el('bloch').innerHTML=picture;
 const m=el('axis').value==='X'?x:0;
 el('distribution').textContent=m===0?'P(0) = ½     ·     P(1) = ½':m===1?'P(0) = 1     ·     P(1) = 0':'P(0) = 0     ·     P(1) = 1';
 el('state').textContent='Bloch vector ('+x+', 0, 0)   ·   ρ = ½ [[1, '+x+'], ['+x+', 1]]'
}
for(const id of ['angle','lift','experiment','axis','cohere'])el(id).oninput=reference;
reference()
