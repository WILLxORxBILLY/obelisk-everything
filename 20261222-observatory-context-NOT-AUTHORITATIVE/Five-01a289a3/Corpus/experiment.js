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
