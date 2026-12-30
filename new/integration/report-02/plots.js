function plate(){
 const rows=[['Restored · hold',1,1,1],['Restored · reuse',2,2,2],['4 × 2 cycle',6,8,8],['Pulse · T ≥ 2',5,8,6],['Tetrahedron',4,4,2],['Bloch · static',3,4,3],['Bloch · orthogonal',3,4,4]]
 let s=''
 rows.forEach(([label,...v],i)=>{
   let y=4+i*39
   s+=text(3,y+20,label,'em',14,'start')
   v.forEach((x,j)=>s+=rect(150,y+j*10,x*42,8,[blue,rust,green][j],2)+text(159+x*42,y+j*10+8,x,'em',11))
 })
 svg('rankPlot',520,280,s,'Exact rank and static dimension by experiment')
 const delta=D.physical.delta
 s=''
 ;[['Static information',delta],['Tied rows · 4D',1+delta],['Coupled · 48D',hi]].forEach(([l,v],n)=>{
   s+=text(2,26+n*40,l,'em',14,'start')+rect(148,12+n*40,v*167,18,[blue,rust,green][n])+text(156+v*167,26+n*40,v.toFixed(7),'em',14,'start')
 })
 svg('infoPlot',516,128,s,'Uniform Holevo costs in bits')
 $('eta').textContent='Unused sign · required > 1/225 bit  /  measured '+D.physical.eta.toFixed(9)+' bit'
 const xy=(i,r)=>[125+r*Math.cos(i*Math.PI/2),90+r*Math.sin(i*Math.PI/2)]
 s=''
 for(let [dx,col,rad,label] of [[0,green,67,'Permutation · bounded'],[260,rust,42,'Contraction · unbounded']]){
   for(let r of [67,rad])s+=path(map(5,i=>{let [x,y]=xy(i,r);return (i?'L':'M')+(x+dx)+' '+y}),r==rad?col:gray,2)
   for(let i=0;i<4;i++){let [x,y]=xy(i,rad);s+=dot(x+dx,y,6,col)}
   s+=text(125+dx,95,dx?'¾':'1','em',21)+text(125+dx,184,label,'em',14)
 }
 svg('permPlot',514,198,s,'Schematic of a permutation and a strict contraction')
}
function tableChange(){
 let x=+$('table').value,s='',v=[2+x,2-x,2-x,2+x]
 $('disp').textContent=x.toFixed(2)
 ;['00','01','10','11'].forEach((l,i)=>{
  let y=36+i*34
  s+=text(48,y+5,l,'em',15)+text(110,y+5,i==1||i==2?'−':'+','em',15)
  ;[4-v[i],v[i]].forEach((q,j)=>s+=rect(149+165*j,y-15,150,30,light)+rect(149+165*j,y-15,37.5*q,30,j?'#8ed4bf':'#f5c797')+text(224+165*j,y+5,q.toFixed(2),'em',14))
 })
 ;['UV','x','K = 0','K = 1'].forEach((l,i)=>s+=text([48,110,224,389][i],14,l,'em',13))
 svg('cyclePlot',510,160,s,'Four pasts, two stops, opposite signed changes')
 $('readings').textContent='UK = 4   ·   VK = 4   ·   (U ⊕ V)K = '+(4-2*x).toFixed(2)+'   ·   repair rank 1'
}
function traceChange(){
 let e=+$('tolerance').value/1000,b=.9-2*e,s=''
 $('tol').textContent=e.toFixed(3)
 for(let i=0;i<4;i++)s+=rect(10+i*130*b,36,130*b-3,41,'#88cdbf')+text(10+(i+.5)*130*b,61,b.toFixed(3),'em',15)
 s+=line(400,24,400,91,rust,2)+text(400,16,'Qutrit budget · 3','hot',14)
 for(let i=0;i<=4;i++)s+=text(10+130*i,107,i,'em',13)
 svg('tracePlot',545,118,s,'Four outcome trace demands and a qutrit budget')
 $('traces').textContent='Total trace ≥ '+(4*b).toFixed(3)+'. '+(e<.075?'Dimension four is forced.':'This witness alone no longer excludes three.')+' Each outcome uses a different allowed letter against the same decoder.'
}
function growthChange(){
 let n=+$('timeT').value,values=D.physical.exact.growth,s='',X=x=>48+Math.log2(x)*48,Y=y=>223-15*Math.log2(y)
 for(let y=1;y<=8192;y*=4)s+=line(48,Y(y),480,Y(y),light)+text(40,Y(y)+4,y,'',12,'end')
 for(let x=1;x<=512;x*=2)s+=text(X(x),245,x,'',12)
 for(let k=1;k<=4;k++){
   let col=k<=2?rust:green
   s+='<path d="'+values.map((v,i)=>(i?'L':'M')+X(v[0])+' '+Y(v[k])).join('')+'" fill="none" stroke="'+col+'" stroke-width="2.4" stroke-dasharray="'+(k%2?'5 4':'none')+'"/>'
   s+=dot(X(n),Y(values[n-1][k]),4,col)
 }
 s+=line(X(n),22,X(n),225,ink,1,'3 4')
 svg('growthPlot',510,258,s,'Bounds on classical and quantum dimension, logarithmic axes')
 let [,l,u,q,w]=values[n-1]
 $('timeN').textContent='T = '+n
 $('sizes').textContent='Classical '+l+' … '+u+' states   /   Quantum '+q+' … '+w+' dimensions'
}
function residual(){
 let s=''
 for(let v=0;v<=6;v+=2)s+=line(26,165-v*23,497,165-v*23,light)+text(14,169-v*23,v)
 D.physical.clock.forEach(([n,w,e],k)=>{
  let x=47+k*43,y=e*1e15*23
  s+=rect(x-10,165-y,20,y,green,2)+text(x,185,n,'',12)+text(x,157-y,(e*1e15).toFixed(1),'em',11)
 })
 svg('residPlot',516,212,s+text(259,206,'Horizon T','',13),'Numerical clock errors in units of 1e-15')
}
let historyWord='101'
function rotor(){
 let [u,v,k]=$('cell').value.split('').map(Number),s='',f=1
 for(let e of historyWord){[u,v,k]=[v,u^v,k^(Number(e)*u)];f*=.75}
 let chosen=4*u+2*v+k
 for(let n=0;n<8;n++){
    let x=68+125*(n>>1),y=49+77*(n%2)
    s+=rect(x-47,y-25,94,50,n==chosen?'#80d6bd':light,7)+text(x,y+6,n.toString(2).padStart(3,'0'),'em',19)
 }
 s+=text(255,182,'(U, V, K)  →  (V, U ⊕ V, K ⊕ eU)','em',16)
 svg('rotorPlot',513,201,s,'Noiseless state after the selected control sequence')
 $('signal').textContent='Word '+(historyWord||'∅')+'  ·  P(K = 1) = '+((1-(1-2*k)*f)/2).toFixed(7)
 for(let id of ['hold','pulse'])$(id).disabled=historyWord.length>=40
}
for(let n=0;n<8;n++)$('cell').add(new Option(n.toString(2).padStart(3,'0')))
$('cell').value='100'
$('cell').onchange=rotor
$('hold').onclick=()=>{historyWord+='0';rotor()}
$('pulse').onclick=()=>{historyWord+='1';rotor()}
$('clear').onclick=()=>{historyWord='';rotor()}
$('timeT').oninput=growthChange
$('table').oninput=tableChange
$('tolerance').oninput=traceChange
plate();tableChange();traceChange();residual();growthChange();rotor()
