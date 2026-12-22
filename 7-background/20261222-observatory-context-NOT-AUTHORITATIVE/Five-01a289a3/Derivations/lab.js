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
