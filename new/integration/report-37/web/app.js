const $=id=>document.getElementById(id), put=(id,s)=>$(id).innerHTML=s
const on=(ids,k)=>ids.forEach((id,i)=>$(id).classList.toggle("on",i===k))
const red='#b84421',teal='#08776c',navy='#19394d',gray='#e2e9ea'
const svg=(h,s)=>'<svg viewBox="0 0 580 '+h+'" role="img">'+s+'</svg>'
const text=(x,y,t,a='start',c='')=>'<text x="'+x+'" y="'+y+'" text-anchor="'+a+'" class="'+c+'">'+t+'</text>'
const line=(x,y,u,v,c=gray,w=1)=>'<path d="M'+x+','+y+'L'+u+','+v+'" stroke="'+c+'" stroke-width="'+w+'"/>'
const rect=(x,y,w,h,c)=>'<rect x="'+x+'" y="'+y+'" width="'+w+'" height="'+h+'" fill="'+c+'"/>'
const dot=(x,y,r,c)=>'<circle cx="'+x+'" cy="'+y+'" r="'+r+'" fill="'+c+'"/>'
let vals=[19.84,14.22,5.915],rows=['square · 8','ambient · 9','all · 8 to 28'],ids=['eight','nine','all']
function bounds(r){
 $('rank').value=r
 let j=r==8?0:r==9?1:2,a=vals[j],b=(1-8/r)*100,m=D['proof-32-'+[8,9,28][j]],s=''
 on(ids,r>28?-1:j)
 put('limit',r>28?'Excluded':'&gt; '+a+'%')
 let X=v=>117+v*17
 for(let i=0;i<=25;i+=5)s+=line(X(i),24,X(i),252)+text(X(i),273,i+'%','middle')
 for(let i=0;i<3;i++){
   let y=56+74*i
   s+=text(6,y+5,rows[i])+rect(117,y-11,vals[i]*17,22,i==j?red:'#d99d89')+text(X(vals[i])+7,y+5,vals[i]+'%','start','sm')
 }
 s+=text(6,250,'real ceiling')+line(117,245,X(Math.min(25,b)),245,teal,4)+dot(X(Math.min(25,b)),245,5,teal)+text(X(Math.min(23,b))+6,236,b.toFixed(2)+'%','start','sm')
 put('bounds',svg(292,s))
 put('box','<h2>Rank '+r+'</h2>'+(r>28?'Excluded by the exterior test, including rank 32.':(a>b?'The two requirements for a real sender are incompatible.':'The two inequalities leave room for a real sender.')+'<p>Every sender requires more than '+a+'%. Real senders can supply at most '+b.toFixed(3)+'%.</p>'+m.terms+' positive terms in '+m.blocks+' blocks.'))
 put('exact','λ = '+m.price+'<br>constant = '+m.cost+'<br>tail = '+m.tail+'<br>2λη ≥ −constant − tail')
}
ids.forEach((id,i)=>$(id).onclick=()=>bounds([8,9,28][i]))
$('rank').oninput=e=>bounds(+e.target.value)
bounds(8)
const names=Array.from({length:9},(_,i)=>'CIX'[Math.floor(i/3)]+'CIX'[i%3])
let tab
function value(){
 let n=+$('cell').value,i=Math.floor(n/9),j=n%9
 put('value',names[i]+' · '+names[j]+'<br>centered entry = '+(Number(tab.cov[i][j])/Number(tab.unit)**2).toExponential(8))
}
function heat(i){
 on(['older','fresh','s26','s28'],i)
 tab=D.split[['32-8','joined','26-20','28-24'][i]]
 let s='',v=tab.cov.flat().map(t=>Number(t)/Number(tab.unit)**2),m=Math.max(...v.map(Math.abs))
 for(let j=0;j<9;j++)s+=text(89+j*43,25,names[j],'middle')+text(52,61+j*43,names[j],'end')
 v.forEach((t,k)=>{
  let a=t?.2+.8*Math.log1p(1000*Math.abs(t)/m)/Math.log1p(1000):1
  s+='<g opacity="'+a+'" data-n="'+k+'"><title>'+t.toExponential(7)+'</title>'+rect(69+k%9*43,35+Math.floor(k/9)*43,41,41,t?(t>0?teal:red):gray)+'</g>'
 })
 ;['Positive','Zero','Negative'].forEach((t,j)=>{s+=rect(466,162+j*30,13,13,[teal,gray,red][j])+text(484,174+j*30,t)})
 put('heat',svg(431,s))
 $('heat').querySelectorAll('g').forEach(g=>g.onclick=()=>{$('cell').value=g.dataset.n;value()})
 put('cov','<h2>Centered rank '+tab.rank+'</h2>'+(+tab.rank>1?'Impossible for one tensor, even after averaging over exchange.':'All entries vanish exactly. The product test passes. This is a moment table.'))
 value()
}
;['older','fresh','s26','s28'].forEach((id,i)=>$(id).onclick=()=>heat(i))
$('cell').oninput=value
heat(0)
let box='26-20'
function gram(){
 const k=+$('terms').value,G=D.fifth.control[box].gram,v=D.fifth.v.map(BigInt)
 on(['first','other'],box=='26-20'?0:1)
 let p=0n,V=[],S=[]
 for(let i=0;i<5;i++){
  let t=0n
  for(let j=0;j<=i;j++)t+=v[i]*v[j]*BigInt(G[i][j])*(i==j?1n:2n)
  V.push(Number(t));p+=t;S.push(p)
 }
 const m=Math.max(...V.concat(S.map(Number)).map(Math.abs)),Y=x=>159-116*Number(x)/m
 let s=text(15,15,'Increment and running total   /   10¹⁸')
 for(let j=-2;j<=2;j++){
  let t=m*j/2;s+=line(77,Y(t),554,Y(t),j?gray:navy)+text(70,Y(t)+5,(t/1e18).toFixed(2),'end','sm')
 }
 for(let i=0;i<5;i++){
  let x=129+91*i,y=Y(V[i])
  s+=rect(x-26,Math.min(159,y),52,Math.abs(y-159),i>=k?gray:V[i]>0?teal:red)+text(x,303,'N'+(i+1),'middle')
  if(i<k)s+=line(i?x-91:77,i?Y(S[i-1]):159,x,Y(S[i]),navy,3)+dot(x,Y(S[i]),5,navy)
 }
 if(k==5){s+=text(16,341,"Final sum · zoom 100×")+line(360,318,360,358,navy,2)+rect(360+116*100*Number(S[4])/m,327,-116*100*Number(S[4])/m,20,red)+text(377,342,(Number(S[4])/1e18).toFixed(6))}
 put('gram',svg(369,s));put('bank',box.replace('-',' × ')+' · '+k+' networks')
 put('sign','<b class="'+(S[k-1]<0?'warn':'')+'">'+(S[k-1]<0?'Negative':'Positive')+'</b><div class="wide">'+S[k-1]+'</div>')
 put('path','N'+k+' · wire indices ['+D.fifth.rows[k-1].join(', ')+']')
}
$('first').onclick=()=>{box='26-20';gram()};$('other').onclick=()=>{box='28-24';gram()}
$('terms').oninput=gram;$('single').onclick=()=>{$('terms').value=1;gram()};$('joint').onclick=()=>{$('terms').value=5;gram()};gram()
function exchange(){
 let a=+$('left').value,b=+$('right').value,n=9*a+b,f=D.force,s=''
 for(let i=0;i<2;i++){
  let x=30+i*282,j=i?b:a
  s+=text(x+101,24,'Factor '+(i+1)+'   /   '+names[j],'middle','val')
  ;[...names[j],'X','I'].forEach((v,l)=>{
   let y=68+l*67,c=[teal,red,navy,'#735a9f'][l]
   s+=text(x+5,y+5,'ABEQ'[l])
   let P=[[x+55,y-19],[x+55,y+19],[x+163,y-19],[x+163,y+19]]
   for(let [t,u] of [[[0,1],[2,3]],[[0,2],[1,3]],[[0,3],[1,2]]]['CIX'.indexOf(v)])s+=line(...P[t],...P[u],c,3)
   P.forEach(t=>s+=dot(...t,5,c));s+=text(x+201,y+5,v)
  })
 }
 put('paths',svg(310,s))
 put('answer','<h2>Address '+f.target[n]+'</h2>Case '+n+' · shadow '+f.records[n]+' · relative sign '+f.tags[n]+'<p>Coefficient in the 26-level cut</p><div class="wide">'+f.prices[n]+'</div>')
}
for(let id of ['left','right']){names.forEach((n,i)=>$(id).add(new Option(n,i)));$(id).onchange=exchange}
$('reset').onclick=()=>{$('left').value=1;$('right').value=1;exchange()}
$('flip').onclick=()=>{let i=+$('right').value;$('right').value=i%3*3+Math.floor(i/3);exchange()}
$('reset').click()
function spectral(){
 let k=+$('order').value,s=text(12,24,'One bond · distinct eigenvalues')
 const x=t=>232+t*2.92
 s+=line(78,63,558,63,navy)+line(x(0),39,x(0),86,navy)
 for(let v of D.spectrum.eigen256)s+=dot(x(v/256),63,5,v<0?red:teal)
 for(let t of [-50,0,50,100])s+=text(x(t),103,String(t),'middle')
 s+=text(12,154,'Necessary ceiling · average energy per pair')
 let X=n=>64+475*Math.log(n/2)/Math.log(50),Y=n=>203+316/n
 for(let v of [0,-1,-2])s+=text(48,209-v*63.2,String(v),'end')+line(60,203-v*63.2,550,203-v*63.2,v?gray:navy)
 for(let i=2;i<100;i++)s+=line(X(i),Y(i),X(i+1),Y(i+1),red,3)
 for(let i of [2,5,10,20,50,100])s+=text(X(i),393,String(i),'middle')
 s+=dot(X(k),Y(k),6,navy)+text(298,420,'Copy number k · log axis','middle','sm')
 put('bond',svg(430,s))
 put('test','<p><b>k = '+k+'</b> &nbsp; · &nbsp; '+k*(k-1)/2+' bonds</p>Necessary energy &lt; −5/'+k+' (about '+(-5/k).toPrecision(4)+').<p>'+(k==2?'The two-copy minimum is −10855/256. It passes this necessary test.':'The determinant trial passes through k = 1,120,768.')+'</p>With exact input swap, a mixture survives through k = 1,024. Its symmetric word reading is negative where a physical solution requires zero.')
}
$('order').oninput=spectral;spectral()
