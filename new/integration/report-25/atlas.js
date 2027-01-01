const $=id=>document.getElementById(id), put=(k,s)=>$(k).innerHTML=s;
const fmt=x=>BigInt(x).toLocaleString('en-US'),F=D.fixture,W=F.words,G=F.groups,idx=w=>W.indexOf(w);
function options(k,items){put(k,items.map(([i,v])=>'<option value="'+i+'">'+v+'</option>').join(''))}
const name=w=>w||'ε',sign=x=>x?'−':'+',fmtWord=w=>'<code>'+name(w)+'</code>';
const twice=(a,b)=>a+b,alt=D.core.collision
for(let k of ['factor','raw']) options(k,W.map((w,i)=>[i,name(w)]))
function show(first){
 let j=+$('factor').value,w=W[j],[i,s]=F.index[j],u=G[i],[l,r]=u.test
 if(first){
  const others=u.words.flat().filter(y=>y!==w)
  options('twin',(others.length?others:[w]).map(v=>[idx(v),name(v)]))
 }
 let a=+$('twin').value,y=W[a],t=F.index[a][1]
 put('track',[...(l+w+r)].map((c,k)=>'<div class="tile '+(k>=l.length&&k<l.length+w.length?'hit ':'')+(c==='E'?'station':'')+'">'+c+'<em>'+k+'</em></div>').join(''))
 put('response','<table><tr><th>Left</th><th>Block</th><th>Right</th><th>Sign</th></tr>'+[[w,s],[y,t]].map(([v,h])=>'<tr>'+[l,v,r].map(x=>'<td>'+fmtWord(x)+'</td>').join('')+'<td>'+sign(h)+'</td></tr>').join('')+'</table><p class="'+(s===t?'good':'warn')+'"><b>'+(w===y?'Only one spelling in this support.':s===t?'All permitted signed contexts agree.':'Same permissions. Opposite successful signs.')+'</b></p><span class="small">'+fmt(u.volume)+' completing context'+(u.volume===1?'':'s')+' in this support. This test uses '+(l+r).length+' exterior letters.</span>')
 const read=v=>D.core.positions.map(k=>v[k]||'·').join(' ')
 put('record','<b>Support '+i+'</b> has '+u.words[0].length+' positive and '+u.words[1].length+' negative spelling(s) in this test.<p>Last letters &nbsp;'+fmtWord(w.slice(-1))+' &nbsp;and&nbsp; '+fmtWord(y.slice(-1))+'</p><p>Historical taps at '+D.core.positions.join(', ')+'</p><div class="code">'+read(w)+' &nbsp; / &nbsp; '+read(y)+'</div><p class="small">Both panels require actual historical access. Dots mean absent.</p>')
}
function reset(){ $('factor').value=idx(alt[0]);show(true);$('twin').value=idx(alt[1]);show(false) }
$('factor').onchange=()=>show(true);$('twin').onchange=()=>show(false);$('find').onclick=reset;reset()
function chart(id,pts,key,logs){
 const a=pts[0][0],z=pts.at(-1)[0],X=v=>62+391*(v-a)/(z-a),Y=v=>222-194*(logs?Math.log10(v)/7:v/850)
 let o=''
 for(let t of logs?[1,10,100,1000,10000,100000,1000000,10000000]:[0,200,400,600,800]){
  o+='<path d="M62 '+Y(t)+'H459" stroke="#d7e1e1"/><text text-anchor="end" x="53" y="'+(Y(t)+4)+'">'+(t>=1e6?t/1e6+'m':t>=1e3?t/1e3+'k':t)+'</text>'
 }
 o+='<path d="M'+X(key)+' 16V222" stroke="#677e82" stroke-dasharray="4 4"/>'
 for(let [i,col]of [[2,'#b95625'],[1,'#007169']]){
  o+='<polyline stroke="'+col+'" stroke-width="2.4" fill="none" points="'+pts.map(p=>X(p[0])+','+Y(p[i])).join(' ')+'"/>'
  for(let p of pts)o+='<circle fill="'+col+'" cx="'+X(p[0])+'" cy="'+Y(p[i])+'" r="'+(p[0]===key?5:2.6)+'"><title>'+p[0]+' → '+fmt(p[i])+'</title></circle>'
 }
 for(let v=a;v<=z;v+=4)o+='<text text-anchor="middle" x="'+X(v)+'" y="242">'+v+'</text>'
 put(id,o+'<text text-anchor="middle" x="261" y="264">'+(logs?'Paid actors · log scale on y':'Permitted tests per label')+'</text>')
}
function bill(){
 const b=+$('b').value,p=F.panels[b],x=+$('raw').value,k=p.labels[x],[fall,calls]=p.panels[k],[i,h]=F.index[x]
 put('budget',b);put('prices',[[p.K,'Label-dependent'],[p.fixed,'Fixed panel'],[Math.ceil(Math.log2(p.K)),'Cut bits'],[calls.length,'Tests on this label']].map(([v,n])=>'<div><span class="num">'+v+'</span>'+n+'</div>').join(''))
 chart('curve',F.panels.map(p=>[p.B,p.K,p.fixed]),b,false)
 put('terms','Three lower bounds &nbsp; <b>'+[28,Math.ceil(584/(b+1)),Math.ceil(820/(2*b+1))].join(' &nbsp;·&nbsp; ')+'</b>. The largest is attained. A fixed panel reaches 28 after 299 tests.')
 put('label','Retained label '+k+' of 0–'+(p.K-1))
 put('tests',calls.map((j,t)=>'<button class="'+(i===j?'true':'')+'" data-i="'+t+'">'+j+' '+(j===i?sign(h):'–')+'</button>').join(''))
 function probe(t){
  let v=calls[t];[...$('tests').children].forEach((q,n)=>q.classList.toggle('sel',n===t))
  if(v===undefined){put('reply','No tests required for this label.');return}
  const [a,r]=G[v].test
  put('reply',name(a)+' [ '+name(W[x])+' ] '+name(r)+' → '+(v===i?sign(h):'denied'))
 }
 ;[...$('tests').children].forEach((q,n)=>q.onclick=()=>probe(n))
 probe(Math.max(0,calls.indexOf(i)))
 const hit=calls.find(q=>q===i)
 const decoded=hit===undefined?[fall]:G[hit].words[h].filter(w=>p.labels[idx(w)]===k)
 if(decoded.length!==1||decoded[0]!==W[x])throw Error('bad receipt')
 put('result',(calls.includes(i)?'Signed response on support '+i:'All denials')+' recover'+(calls.includes(i)?'s':'')+' '+fmtWord(decoded[0])+'.<br><span class="small">Fallback &nbsp;'+(fall===null?'unused':fmtWord(fall))+'</span>')
}
$('b').oninput=bill;$('raw').onchange=bill;$('raw').value=idx('AABC');bill()
let step=4;const walk=F.walk
function rank(j){if(!j)return 0;let r=rank(j-1);for(let [a,b,n]of walk[j][3]){if(a===walk[j][0].at(-1))return r;r+=n}throw Error('inverse')}
function cut(j){
 step=j;const [w,i,s,parents]=walk[j],r=rank(j)
 put('path',walk.map(([z],m)=>'<button class="'+(m===j?'dark':'')+'" data-i="'+m+'">'+m+' · '+(z.at(-1)||'ε')+'</button>').join(''))
 ;[...$('path').children].forEach((q,m)=>q.onclick=()=>cut(m))
 put('edge',fmtWord(w)+' &nbsp; · &nbsp; class '+i+' &nbsp; · &nbsp; rank '+r+' of '+s)
 let lo=0,prior='',k=0,detail=''
 put('incoming',parents.map(([a,b,n])=>'<div style="flex:'+n+';background:'+(a===w.at(-1)?'#037369':'#627e92')+'">'+a+'</div>').join(''))
 put('parents','<tr><th>Last</th><th>Incoming ranks</th><th>Source</th><th>Loss</th></tr>'+parents.map(([a,b,n])=>{
 let hit=lo<=r&&r<lo+n
 if(hit){prior=a;k=n;detail=' via '+a+' to class '+b+', rank '+(r-lo)}
 let z='<tr class="'+(hit?'good':'')+'"><td>'+a+'</td><td>['+lo+', '+(lo+n)+')</td><td>'+b+'</td><td>'+(s-n)+' / '+s+'</td></tr>';lo+=n;return z
 }).join(''))
 put('gain',j?'Decode'+detail+'. Squared gain on this edge is <b>'+k+'/'+s+'</b>. The full path retains <b>1/'+s+'</b>.':'The empty fragment has one spelling and no predecessor.')
 $('back').disabled=!j;$('next').disabled=j===9
}
$('back').onclick=()=>cut(step-1);$('next').onclick=()=>cut(step+1);cut(4)
function credit(){
 let t=+$('weight').value,n=28+16*t,m=(28-16*t)/n
 put('sign','<div class="num">'+t+' ×</div><p>Terminal block · 28 positive, 16 negative</p><div style="display:flex;height:23px"><span style="background:#007169;flex:28"></span><span style="background:#b95625;flex:'+(16*t)+'"></span></div><p>Weighted sign mean &nbsp; <b>'+m.toFixed(4)+'</b><br>Squared loss &nbsp; <b>'+(1-m*m).toFixed(4)+'</b></p><p class="small">Positive words each carry one credit. The two fibres still need 28 and 16 distinct reverse addresses. Equal counting gives loss 112/121.</p>')
}
$('weight').oninput=credit;credit()
const A=D.compile.positive
function sizes(){
 let n=+$('n').value,u=A[n-2],g=D.scale.find(v=>v.n===$('mix').value),m=D.compile.scale.find(v=>v.n===g.n).checks.at(-1)
 put('nn','n = '+n)
 chart('asym',A.map(v=>[+v.n,+v.B,+v.fixed]),n,true)
 put('series','<b class="good">'+u.B+' label-dependent</b> &nbsp; / &nbsp; <b class="warn">'+fmt(u.fixed)+' fixed</b><br>Both reach a floor of '+fmt(u.C)+' labels.')
 put('large','<b>'+g.n+' actors · '+g.P+' initially positive</b><p>Fragments</p><div class="long">'+fmt(g.H)+'</div><p>Live signed actions</p><div class="long">'+fmt(g.R)+'</div><p>Rollback floor with '+g.B+' tests</p><div class="long">'+fmt(g.C)+'</div><p class="small">The compiler uses '+fmt(g.groups)+' inventory groups and '+m.matchings+' matching intervals. Large cases use integer counts and sampled encode/decode checks.</p>')
}
options('mix',D.compile.scale.map(v=>[v.n,'n = '+v.n]));$('mix').value='24';$('mix').onchange=sizes;$('n').oninput=sizes;sizes()
