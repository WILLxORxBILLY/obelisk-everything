const inputs={chain:['01','12','23','34','45'],shortcut:['01','12','23','34','45','14'],fork:['01','12','25','03','34','45']}
const pts=[[65,160],[238,85],[486,85],[238,235],[486,235],[656,160]]
const ids=['W','1','2','3','4','C']
let actors=30,shape='chain'
function route(k=0){
 const net=Array.from({length:6},()=>Array(6).fill(0))
 for(let [i,j] of inputs[shape])net[i][j]=net[j][i]=1
 let prev=[-1],queue=[0]
 for(let i of queue)for(let j=1;j<=5;j++)if(net[i][j]&&(j===5||bit(actors,j))&&prev[j]===undefined){queue.push(j);prev[j]=i}
 let rest=[],ok=prev[5]!==undefined
 if(ok)for(let j=prev[5];j;j=prev[j])rest.push(j)
 k=Math.max(0,Math.min(k,rest.length))
 for(let a of rest.slice(0,k)){
   if(!net[a][5])throw Error('miss')
   for(let i=0;i<5;i++)net[i][5]=net[5][i]=net[i][5]^net[i][a]
 }
 let h=text(24,30,'POSITIVE EDGES    /    '+shape.toUpperCase(),dim,14)+text(695,30,`W–C reply    ${net[0][5]}`,net[0][5]?coral:teal,16,'end',700)
 let pt=shape==='fork'?pts:pts.map((_,i)=>[61+119*i,i%2?207:116])
 for(let i=0;i<6;i++)for(let j=i+1;j<6;j++)if(net[i][j]){
   let [x,y]=pt[i],[u,v]=pt[j],on=bit(actors|33,i)&&bit(actors|33,j),hot=j===5
   if(shape!=='fork'&&j-i>1){
     let y0=i===0?46:270+5*i
     h+=`<path d="M${x} ${y} C${x} ${y0},${x+50} ${y0},${x+75} ${y0} L${u-75} ${y0} Q${u} ${y0} ${u} ${v}" fill="none" stroke="${on?hot?coral:teal:'#456171'}" stroke-width="3"/>`
   }else h+=line(x,y,u,v,on?hot?coral:teal:'#456171',3)
 }
 pt.forEach(([x,y],i)=>{
   const on=bit(actors|33,i)
   h+=circle(x,y,26,on?ink:'#3c5363',i===5?coral:on?teal:'#5a7480',3)+text(x,y+6,ids[i],on?cream:dim,18,'middle',700)
 })
 h+=text(24,314,'Positive links to C are orange. Gray actors are excluded.',dim,15)
 html('graph',svg(720,340,h))
 html('pool',[1,2,3,4].map(i=>`<button data-actor="${i}" aria-pressed="${!!bit(actors,i)}" class="${bit(actors,i)?'active':''}">${i}</button>`).join(''))
 put('bound',ok?`Earliest hit after ${rest.length} writes`:'No path to C')
 put('proof',ok?'A write shortens a shortest path by at most one edge. Use the internal actors in reverse path order on C to attain the bound.':'No authorized sequence can join these components. The refusal is safe throughout this menu.')
 put('route',ok?rest.map(a=>a+' → C').join('   ·   '):'Permanent while this menu holds')
 $('advance').max=rest.length;$('advance').value=k;$('back').disabled=!k;$('next').disabled=k===rest.length
 put('length',k+' / '+rest.length)
 for(let z of Object.keys(inputs))$(z).classList.toggle('active',z===shape)
 return [ok,rest.length,net[0][5]]
}
for(let z of Object.keys(inputs))$(z).onclick=()=>{shape=z;actors=30;route()}
$('pool').onclick=e=>{if(e.target.dataset.actor){actors^=1<<e.target.dataset.actor;route()}}
$('back').onclick=()=>route(+$('advance').value-1)
$('next').onclick=()=>route(+$('advance').value+1)
$('advance').oninput=()=>route(+$('advance').value)
$('savepath').onclick=()=>save('graph')
route()
window.demo={set:(bank,k,m,i)=>{$('bank').value=bank;select(k);move(m,i)},get:()=>[word,mask,s.edges.filter(([i,j])=>bit(mask,i)!==bit(mask,j)).length],route:(id,a,i)=>{shape=id;actors=a;return route(i)}}
