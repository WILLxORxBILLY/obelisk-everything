;(()=>{
const {graphs:g,blocks:blocks,radial:r,price}=D.five, G=g.banks[2].graph
const n=id=>+$(id).value, put=(id,s)=>$(id).textContent=s, lab=(x,y,s)=>text(x,y,s,'em',14,'start')
const panel=(id,h,s,desc)=>svg(id,520,h,s,desc)
const bind=(list,f)=>{for(let id of list.split(' '))$(id).oninput=f;f()}
const mark=(x,y,t,p,q)=>line(x,y,t,p,q,2)
const avg=a=>(a[0]+a[1])/(2*g.scale)
let state='u',hist=[]
function showMap(){
 let s='',coords={u:[184,45],v:[336,45]}
 for(let b=0;b<2;b++)for(let j=0;j<2;j++)for(let i=0;i<2;i++)coords[b+'LR'[j]+i]=[120+280*j,152+98*b+46*i]
 // Place the two side components in columns, the banks in rows.
 for(let j=0;j<2;j++){
    let x=123+274*j
    s+=rect(x-105,105,210,206,'#eef5f2',13)+text(x,125,'Side '+'LR'[j],'em',14)
    for(let b=0;b<2;b++){
       const mid=166+88*b
       s+=rect(x-95,mid-26,190,57,'#ffffff',9)+text(x,mid-5,'Bank '+b,'',11)
       for(let i=0;i<2;i++)coords[b+'LR'[j]+i]=[x-58+116*i,mid+4]
    }
 }
 for(let q of ['u','v']){
    const [x,y]=coords[q],xx=q==='u'?65:339
    s+=path('M'+x+' 68 Q '+xx+' 71 '+xx+' 144',gray,1.5)+text((x+xx)/2,83,'x','em',14)
 }
 s+=line(208,45,312,45,gray,1.6)+text(260,35,'a0 / a1','',13)
 for(let [k,[x,y]] of Object.entries(coords)){
   let top=k.length===1,asked=k.startsWith('0L')?'A':k.startsWith('1R')?'B':'',here=k===state,gate=!top&&(k[1]==='R')===(k[2]==='1')
   if(here)s+=dot(x,y,27,'#f5ce6a')
   s+=dot(x,y,20,asked==='A'?green:asked==='B'?rust:ink)
   s+=text(x,y+5,top?k:k[2]+(gate?'*':''),'',15).replace('<text ','<text style="fill:white" ')
   if(asked)s+=text(x+(k[2]==='0'?30:-30),y+12,asked,'em',12)
 }
 let targets={}
 for(let [a,t] of Object.entries(G[state]))(targets[t]??=[]).push(a)
 for(let [target,letters] of Object.entries(targets)){
    let [x,y]=coords[target]
    if(target!==state) s+=dot(x,y-21,4,blue,'white')
 }
 panel('map5',339,s+text(260,334,'* Gate enabled     ·     Blue dot = distinct legal destination','',13),'Two top states and eight states in two side components')
 for(let a of $('commands5').children)a.disabled=!(a.textContent in G[state])
 put('location5','State '+state+'   ·   '+(state.startsWith('0L')?'A = |0⟩':state.startsWith('1R')?'B = |+⟩':'no stop obligation')+'\nWord  '+(hist.slice(-12).join(' ')||'empty')+(hist.length>12?'  (last 12)':''))
}
for(let a of ['a0','a1','x','c0','c1','g00','g01','g10','g11']){
 let b=document.createElement('button');b.textContent=a;b.onclick=()=>{if(a in G[state]){hist.push(a);state=G[state][a];showMap()}};$('commands5').appendChild(b)
}
$('restart5').onclick=()=>{state='u';hist=[];showMap()};showMap()
function fold(){
 let bank=$('case5').value==='bank',rows=bank?g.banks[2].stages:g.nineStages
 $('round5').max=rows.length-1
 let k=n('round5'),o=rows[k],s=lab(50,27,'Obligation profiles')
 for(let i of [0,6,12,18,24])s+=line(50,265-i*9,502,265-i*9,light)+text(37,269-i*9,i,'',12,'end')
 rows.forEach((v,i)=>{
  let x=105+110*i
  s+=rect(x-33,265-v.size*9,34,v.size*9,v.bad.length?rust:green,2)+rect(x+3,265-v.scc*9,30,v.scc*9,blue,2)
  s+=text(x-16,257-v.size*9,v.size,'em',13)+text(x+18,257-v.scc*9,v.scc,'em',13)+text(x,291,'Pass '+(i+1),k===i?'hot':'',14)
  if(k===i)s+=line(x-32,299,x+32,299,rust,2)
 })
 panel('fold5',339,s+dot(65,326,4,green)+text(80,330,'Profiles','',13,'start')+dot(183,326,4,blue)+text(196,330,'Components','',13,'start')+dot(348,326,4,rust)+text(360,330,'Conflict','',13,'start'),'Profile counts after successive folds')
 put('pass5',k+1)
 put('obligation5',o.size+' profiles  ·  '+o.scc+' components\n'+(o.bad.length?'Incompatible  '+o.bad[0].join(' '):o.added.length?'Added  '+o.added.map(v=>'{'+v.join(' ')+'}').join('  '):'Stable  ·  no conflicting profile'))
 put('explain5',bank?'No folded profile mixes A with B. Small positive error permits subexponential growth. Exact intersections still force exponential dimension.':'The common exit forces p and q together. A later reset folds p₀, p₁, q₀ and q₁ into one profile. The p₀ and q₁ tests conflict even though each original component passes separately.')
}
bind('case5 round5',fold)
for(let k in g.banks)$('bankN5').add(new Option(k+' banks',k))
function growth(){
 let k=n('bankN5'),o=g.banks[k],t=n('bankT5'),sum=0,r=avg(o.rate)
 let v=o.widths.map(row=>Math.log2(sum+=row[2]))
 let peak=Math.ceil(v[40]/10)*10,X=i=>48+i*11.2,Y=x=>249-211*x/peak,s=lab(48,20,'log₂ dimension')
 for(let y=0;y<=peak;y+=10)s+=line(48,Y(y),496,Y(y),light)+text(38,Y(y)+4,y,'',12,'end')
 for(let i of [0,10,20,30,40])s+=text(X(i),269,i)
 s+=path(map(41,i=>(i?'L':'M')+X(i)+' '+Y(v[i])),green,2.5)+line(48,Y(0),496,Y(40*r),blue,2)
 s+=line(X(t),38,X(t),249,gray,1,'5 4')+dot(X(t),Y(v[t]),5)+dot(X(t),Y(t*r),5,blue)
 panel('growth5',299,s+text(265,295,'Horizon T','',14),'Constructed dimension and asymptotic term')
 put('horizon5',t);put('width5','Base '+o.base+'  ·  '+r.toFixed(8)+' bits per step\n'+o.widths.slice(0,t+1).reduce((a,b)=>a+b[2],0).toLocaleString('en-US')+' slots through T  ·  zero seed entropy')
}
function balance(){
 let k=n('bankN5'),t=n('share5')/1000,X=i=>50+438*i,Y=x=>249-x*(210/k),q=2/(k+1),s=lab(50,20,'Forced one-step factor')
 for(let i=0;i<=k;i++)s+=line(50,Y(i),488,Y(i),light)+text(39,Y(i)+4,i,'',12,'end')
 for(let a of [0,.25,.5,.75,1])s+=text(X(a),269,a)
 s+=line(50,Y(2),488,Y(1),green,2.4)+line(50,Y(0),488,Y(k),rust,2.4)
 s+=line(X(t),35,X(t),249,gray,1,'3 4')+dot(X(q),Y(k*q),7,'white',ink)+dot(X(t),Y(Math.max(2-t,k*t)),4,blue)
 panel('balance5',299,s+dot(125,289,4)+text(181,294,'2 − w / s','',14)+dot(308,289,4,rust)+text(360,294,'k w / s','',14),'Intersection inequalities and the balanced minimum')
 put('cut5','w / s = '+t.toFixed(3)+'  ·  factor ≥ '+Math.max(2-t,k*t).toFixed(3)+'\nExact balance at 2/'+(k+1)+'  ·  minimum '+g.banks[k].base)
}
$('best5').onclick=()=>{$('share5').value=Math.round(2000/(n('bankN5')+1));balance()}
bind('bankT5',growth);bind('share5',balance)
$('bankN5').onchange=()=>{growth();$('best5').click()}
const number=z=>z.split('/').reduce((a,b)=>+a/+b),show=z=>'('+z.map(a=>number(a).toFixed(5)).join(', ')+')'
for(let w of Object.keys(blocks).sort((a,b)=>a.length-b.length||a.localeCompare(b)))$('prefix5').add(new Option(w,w))
$('prefix5').value='1011'
bind('prefix5 block5',()=>{
 let k=n('block5')-1,w=$('prefix5').value,v=blocks[w].vectors,s=''
 for(let i=0;i<4;i++){
   s+=text(115+83*i,23,'Block '+(i+1),'em',13)
   s+=text(34,65+54*i,'Path '+(i+1),'',13)
   for(let j=0;j<4;j++){
     let x=115+83*j,y=60+i*54
     s+=rect(x-38,y-21,76,42,i===j?'#f7d78a':j===k?'#bae4da':light)+text(x,y+5,i===j?'Tape':'Code','em',14)
   }
   s+=text(455,65+i*54,i===k?'θ':'ω',i===k?'hot':'em',17)
 }
 panel('tape5',276,s+text(260,266,'Equal weights     ·     highlighted column answers','',14),'One full tape per path and one correction per stopping block')
 put('fix5','ω   '+show(v[1])+'    θ   '+show(v[2])+'\n(3ω + θ)/4   =   '+show(v[0])+'   ·   exact')
})
bind('radius5',()=>{
 let i=n('radius5'),v=r.radial.map(avg),X=i=>47+4.35*i,Y=v=>256-217*v,s=lab(47,20,'Rate · bits per reset')
 for(let y of [0,.25,.5,.75,1])s+=line(47,Y(y),482,Y(y),light)+text(37,Y(y)+4,y,'',13,'end')
 for(let j of [0,25,50,75,100])s+=text(X(j),276,j/100)
 s+=path(map(101,j=>(j?'L':'M')+X(j)+' '+Y(v[j])),green,2.6)+line(482,Y(v[100]),482,Y(1),rust,2,'4 3')+dot(482,Y(1),6,rust)+dot(X(i),Y(v[i]),5)
 s+=text(392,44,'Exact at purity','hot',14)+text(379,99,'Holevo limit','em',14)
 panel('radial5',306,s+text(262,302,'Bloch length r','',13),'Continuous Holevo curve and pure support discontinuity')
 put('r5',(i/100).toFixed(2));put('jump5','Exact = '+(i===100?1:v[i]).toFixed(9)+'    ·    Holevo = '+v[i].toFixed(9)+'\n'+(i===100?'Pure rays  ·  span dimension 2':'Faithful targets  ·  the two rates coincide'))
})
let selected=[true,false,false,true]
function price5(){
 let z=n('dist5'),val=t=>Math.max(422.09,718.4-2.343*t),X=i=>55+2.9*i,Y=v=>252-(v-400)*.62
 let s=lab(55,22,'D − 0.270 bits  ·  microbits')
 for(let y of [400,500,600,700])s+=line(55,Y(y),490,Y(y),light)+text(45,Y(y)+4,y,'',13,'end')
 for(let x of [0,30,60,90,120,150])s+=text(X(x),271,x)
 s+=line(55,Y(541.306944),490,Y(541.306944),blue,1.5,'5 4')+text(332,Y(541.306944)-11,'Mean budget','em',13)
 s+=line(55,Y(422.09),490,Y(422.09),rust,1.6)+path(map(151,j=>(j?'L':'M')+X(j)+' '+Y(val(j))),green,2.5)+dot(X(z),Y(val(z)),6)
 panel('tangent5',301,s+text(269,298,'Trace distance × 10⁶','',14),'Certified signwise lower envelope against the averaged budget')
 put('distTag5',z+' × 10⁻⁶');put('priceText5','D ≥ '+(.27+val(z)/1e6).toFixed(9)+' bits\nAligned mean disturbance must exceed 0.0000755')
}
function terms(){
 let count=selected.filter(Boolean).length,v=(count*718.4+(4-count)*422.09)/4,s=lab(25,21,'Assumed mean-preserving selectors')
 let X=x=>37+(x-410)*1.41
 for(let i=0;i<4;i++){
    let x=75+i*122,a=selected[i]
    s+=rect(x-50,41,100,75,a?'#f9e1d2':light)+text(x,67,['++','+−','−+','−−'][i],'em',16)+text(x,96,a?'Fixed':'Free',a?'hot':'em',14)
    $('pair5'+i).setAttribute('aria-pressed',String(a))
 }
 s+=lab(25,156,'Uniform cost − 1.270 bits  ·  microbits')
 s+=line(X(410),202,X(725),202,gray,2)+dot(X(541.306944),202,5,blue)+text(X(541.306944),233,'Upper','em',13)+dot(X(v),202,6,rust)+text(X(v),185,'Test','hot',13)
 panel('terms5',251,s,'Mean-preservation constraints and comparison with achievable upper cost')
 put('exclusion5',count+' fixed  ·  cost ≥ '+(1.27+v/1e6).toFixed(9)+'\n'+(count>=2?'Excluded at competitive cost':'Inconclusive at this level'))
}
for(let i=0;i<4;i++){
 let b=document.createElement('button');b.textContent=['++','+−','−+','−−'][i];b.id='pair5'+i;b.onclick=()=>{selected[i]=!selected[i];terms()};$('signs5').appendChild(b)
}
bind('dist5',price5);terms()
})()
;(()=>{
function scale(){
 let rows=D.five.stretched.rows[$('eps5').value],i=+$('size5').value,sel=rows[i],frac=t=>t.split('/').reduce((x,y)=>+x/+y)
 let X=t=>61+Math.log2(t)*15,Y=v=>251-(Math.log2(v)+12)*7.2
 let s=text(60,22,'Bits of memory · log₂ dimension','em',14,'start')
 for(let j of [-10,-5,0,5,10,15])s+=line(60,Y(2**j),492,Y(2**j),light)+text(50,Y(2**j)+4,'2^'+j,'',12,'end')
 for(let j of [2,7,12,17,22,27])s+=text(X(2**j),266,'2^'+j,'',12)
 for(let [f,col] of [[v=>v.top,green],[v=>frac(v.bottom),rust]]){
    s+=path(map(rows.length,j=>(j?'L':'M')+X(rows[j].T)+' '+Y(f(rows[j]))),col,2.6)+dot(X(sel.T),Y(f(sel)),5,col)
 }
 s+=line(X(sel.T),40,X(sel.T),244,gray,1,'4 4')
 svg('scale5',520,297,s+text(270,292,'Horizon T','',14),'Two certified memory bounds growing on the square root scale')
 $('scaleRead5').textContent='T = '+sel.T.toLocaleString('en-US')+'   ·   '+(Math.floor(frac(sel.bottom)*1e6)/1e6).toFixed(6)+' ≤ log₂ D ≤ '+sel.top+'\nBank log '+sel.K+'  ·  samples '+sel.q+'  ·  plan index '+sel.seed+' bits'
}
function sample(){
 let t=+$('hit5').value,v=$('side5').value==='L'?0:1
 let a=['a'+v,'x','c1','c'+v,'g10','c1','c'+v,'g01'],s=text(22,26,'Input step','em',14,'start')
 for(let j=0;j<8;j++){
    let x=51+j*59,g=j===4||j===7,sam=j+1===t
    s+=text(x,58,j+1,'',13)+rect(x-25,75,50,47,sam?'#f8db9b':g?'#c1dbfc':light)+text(x,104,a[j],'em',14)
    if(sam)s+=line(x,123,x,156,rust,2)+dot(x,160,5,rust)+text(x,185,'Saved','hot',13)
 }
 s+=dot(46,224,5,'#c1dbfc')+text(64,229,'Gate','',14,'start')+dot(190,224,5,'#f8db9b')+text(208,229,'Sampled position','',14,'start')
 svg('sample5',520,251,s,'Eight legal letters with one sampled position')
 $('hitNum5').textContent=t
 $('hitMsg5').textContent=t===4||t===7?'Hit on gate '+(t+1)+'  ·  stored position '+v+' implies '+'LR'[v]+'\nLater bank choices can be ignored.':'Neither gate follows this sample.\nAt the second miss the device freezes.'
}
$('eps5').oninput=$('size5').oninput=scale
$('side5').oninput=$('hit5').oninput=sample
scale();sample()
})()
