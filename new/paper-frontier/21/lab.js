const $=x=>document.querySelector(x),ink='#142f45',sub='#496475',teal='#00776a',amber='#b94821',ice='#e8f1f2',navy='#2d558e',light='#bbcbd1'
let expo=40,steps=31,mode=0,caseId=17,grade=6,edgeId=0,yaw=27,tilt=0,beta=62,rec=0,removed=false,rowId=0,svg,controls
const names=['01   Integer lift','02   Four faces','03   Common line','04   Odd sums','05   Reuse'],rad=Math.PI/180
function rect(x,y,w,h,c,r=0){svg+='<rect x="'+x+'" y="'+y+'" width="'+w+'" height="'+h+'" rx="'+r+'" fill="'+c+'"/>'}
function line(x,y,u,v,c=light,w=1,d=''){svg+='<line x1="'+x+'" y1="'+y+'" x2="'+u+'" y2="'+v+'" stroke="'+c+'" stroke-width="'+w+'" stroke-dasharray="'+d+'"/>'}
function dot(x,y,r,c){svg+='<circle cx="'+x+'" cy="'+y+'" r="'+r+'" fill="'+c+'"/>'}
function txt(x,y,s,n=16,c=ink,b=400,a='start',font='Arial,sans-serif'){svg+='<text x="'+x+'" y="'+y+'" font-family="'+font+'" font-size="'+n+'" font-weight="'+b+'" fill="'+c+'" text-anchor="'+a+'">'+s+'</text>'}
function label(x,y,s,c=sub){txt(x,y,s,14,c,700)}
function head(title,caption){txt(35,31,'OBELISK    /    21      +      '+names[mode].toUpperCase(),14,teal,700);txt(35,74,title,35,ink,500,'start','Georgia,serif');txt(35,105,caption,17,sub);line(35,125,1125,125)}
function note(s){$('#note').textContent=s}
function select(s,list,n,f){controls+='<label>'+s+'<select onchange="'+f+';draw()">'+list.map((x,i)=>'<option value="'+i+'" '+(i===n?'selected':'')+'>'+x+'</option>').join('')+'</select></label>'}
function slider(s,k,v,min,max){controls+='<label>'+s+' <input type="range" min="'+min+'" max="'+max+'" value="'+v+'" oninput="'+k+'=+this.value;draw(false)" onchange="draw()"></label>'}
function gradeControl(){select('Grade',D.grades,D.grades.indexOf(grade),'grade=D.grades[+this.value];edgeId=0')}
function lift(){
 head('When can the real angles be replaced?','The obstruction would be a rank drop after division by two. The two exact ranks agree in all 4,009 exceptional tests.')
 select('Pattern',D.cases.map((b,i)=>i+'  ·  '+(i<15?'core':'residual')+' fixed'),caseId,'caseId=+this.value')
 label(35,161,'FIXED');label(132,161,'HIGH BITS ON THE OPPOSITE SIDE');label(555,161,'COMMON RANK AFTER DIVISION BY TWO')
 for(let j=0;j<6;j++)txt(598+j*93,189,j+55,16,sub,700,'middle')
 let totals=Array(6).fill(0)
 D.dist.forEach((r,i)=>{
  let y=200+i*18+(i>=15?9:0),v=caseId===i
  if(v)rect(28,y-1,1098,19,'#ffe4cf')
  txt(36,y+13,(i<15?'C':'H')+'  /  '+String(i).padStart(2,'0'),14,v?amber:sub,v?700:400)
  D.cases[i].forEach((b,j)=>{let x=139+j*31;rect(x,y+2,25,13,b?navy:ice,2)})
  txt(492,y+13,r.reduce((a,b)=>a+b),14,ink,700,'end')
  r.forEach((n,j)=>{let x=555+j*93;totals[j]+=n
    rect(x,y,86,17,n===0?ice:n<5?'#c1e7dc':n<25?'#6cc5b5':teal,2)
    txt(x+43,y+13,n||'·',14,n>=25?'white':ink,600,'middle')})
 })
 label(35,619,'TOTAL');label(138,619,'Navy = 1     ·     Pale = 0');txt(492,619,'4,009',16,ink,700,'end')
 totals.forEach((n,i)=>txt(598+i*93,619,n,16,ink,700,'middle'))
 txt(35,655,'Pattern '+caseId+'    /    '+D.cases[caseId].join('')+'     ·     '+D.dist[caseId].reduce((a,b)=>a+b)+' tested orientations. Empty cells required no rank calculation.',16,amber,600)
 note('C and H name the core and residual sides. Every row is a symmetry class of nonzero periods. Counts reflect the elimination order. The criterion compares rational and binary ranks of the same integer matrix.')
}
function faces(){
 head('Three chords determine the fourth return','The grade tetrahedron records incidence. The unit directions at right illustrate the quaternion product independently.')
 gradeControl();slider('View','yaw',yaw,-60,60);slider('Middle direction','beta',beta,5,175);slider('Out of plane','tilt',tilt,-60,60)
 const T=D.tet[grade],c=Math.cos(yaw*rad),s=Math.sin(yaw*rad),view=([x,y,z])=>[285+94*(x*c+y*s),347+78*((y*c-x*s)*.55-z)]
 let pt=[[0,0,1.8],[-1.8,-1,-.6],[1.8,-1,-.6],[0,2,-.6]].map(view)
 label(35,158,'ACTUAL CLIQUE     /     ACTOR = XOR OF ENDPOINTS');line(561,150,561,550)
 for(let i=0;i<4;i++)for(let j=0;j<i;j++){
  let [x,y]=pt[i],[a,b]=pt[j],u=(x+a)/2,v=(y+b)/2,col=j?teal:navy
  line(x,y,a,b,col,j?4:2,j?'':'5 4');rect(u-19,v-11,38,22,'white',6);txt(u,v+5,T[i]^T[j],15,col,700,'middle')
 }
 pt.forEach(([x,y],i)=>{dot(x,y,22,i?teal:navy);txt(x,y+6,T[i],17,'white',700,'middle')})
 label(600,158,'UNIT IMAGINARY QUATERNIONS    /    LOCAL EXAMPLE')
 const vec=(a,h)=>[Math.cos(a*rad)*Math.cos(h*rad),Math.sin(a*rad)*Math.cos(h*rad),Math.sin(h*rad)]
 const U=vec(9,0),V=vec(beta,0),W=vec(137,tilt),proj=([x,y,z])=>[862+168*(x*c-y*s),356-168*(.69*(x*s+y*c)+.724*z)]
 svg+='<polygon points="'+Array.from({length:128},(_,j)=>proj(vec(j*360/128,0)).join(',')).join(' ')+'" fill="#e8f1f2" stroke="#94aebb"/>'
 for(let i=0;i<12;i++)line(862,356,...proj(vec(i*30,0)),light)
 ;[U,V,W].forEach((v,i)=>{let [x,y]=proj(v),col=[teal,navy,amber][i];line(862,356,x,y,col,4);dot(x,y,6,col);txt(x+(x>862?16:-16),y+6,'UVW'[i],17,col,700,'middle')})
 dot(862,356,5,ink)
 let scalar=-Math.sin((beta-9)*rad)*Math.sin(tilt*rad),flat=Math.abs(scalar)<1e-9
 label(600,529,'Re(UVW) = − det(U,V,W)    =    '+scalar.toFixed(5),flat?teal:amber)
 txt(35,565,'Base '+grade+'     ·     Radial edges set to identity in one local frame',16,navy,600)
 txt(600,565,flat?'Fourth face is pure.':'Fourth face has a nonzero scalar part.',17,flat?teal:amber,700)
 rect(32,590,1096,69,ice,6)
 txt(50,618,'Opposite comparison     |Re(UV)| = |Re((UVW) W⁻¹)| = '+Math.abs(Math.cos((beta-9)*rad)).toFixed(5),19,ink,600)
 txt(50,644,'When all four faces are pure this equality transports an absolute dot product between opposite pairs of faces.',16,sub)
 note('Move W out of the plane. The scalar triple product breaks purity of the opposite face. The left picture shows one tested clique per grade in representative 28. Its Euclidean embedding encodes no grade metric.')
}
function transport(){
 gradeControl()
 let edges=D.inc.filter(r=>r[1]===grade||r[2]===grade)
 function other(e){return grade^e[1]^e[2]}
 select('Destination',edges.map(e=>other(e)+'   ·   actor '+(e[1]^e[2])),edgeId,'edgeId=+this.value')
 let e=edges[edgeId],v=other(e),t=e[1]^e[2]
 head('A different witness can carry the same line','40 triangle names   /   135 grades   /   2,513 active edges. Each column shows the members carried by one incident edge.')
 label(34,157,'GRADE '+grade);label(172,157,'DESTINATION GRADES');label(851,157,'SELECTED EDGE    #'+e[0])
 let dx=654/edges.length
 edges.forEach((u,i)=>{
    let x=157+i*dx
    if(i===edgeId)rect(x-1,171,dx,445,'#ffe4cf',3)
    svg+='<text transform="translate('+(x+dx/2+4)+',205) rotate(-90)" font-family="Arial" font-size="13" fill="'+(i===edgeId?amber:sub)+'">'+other(u)+'</text>'
 })
 D.axis.forEach((a,j)=>{
    let y=211+10*j
    if(j%2===0)txt(36,y+8,'#'+a,11,sub)
    rect(104,y,34,8,D.at[grade].includes(a)?navy:ice,1)
    edges.forEach((u,i)=>rect(157+i*dx,y,dx-2,8,u[3].includes(a)?(i===edgeId?amber:teal):ice,1))
 })
 txt(850,203,grade+' → '+v,34,ink,600);txt(850,234,'Actor '+t+'    ·    '+e[3].length+' witnesses',18,teal,600)
 label(850,265,'NAME     ACTORS                RULE')
 e[3].forEach((a,i)=>{let y=289+i*Math.min(21,285/e[3].length);txt(850,y,'#'+a,14,sub);txt(902,y,D.T[a].join(' · '),14,ink,600);txt(1032,y,D.T[a].includes(t)?'rebase':'slide',14,amber)})
 let low=Math.min(...D.inc.map(x=>x[3].length)),hi=Math.max(...D.inc.map(x=>x[3].length))
 txt(850,621,'Global range    '+low+' – '+hi,16,teal,700)
 txt(35,653,'Rows follow the 40 names in axis40.py. Navy marks presence. Green marks carriage. Orange identifies the selected edge.',16,sub)
 note('The negated agreement test demands a single split at any grade. Its failure forces local equality. The matrix shows the separate coverage condition that turns this equality into one transported line on the whole graph.')
}
function sumrow(r,skip){
 let a={},sign=0
 r.forEach(([j,x,b,w],k)=>{if(skip===k)return;sign+=x*b;for(let [i,v]of w)a[i]=(a[i]||0)+x*v})
 return [sign,Object.values(a).filter(v=>v!==0).length]
}
function sums(){
 select('Witness',D.W.map(([h,s,r],i)=>h+' · '+(i%2?'B':'A')+' · '+r.length+' squares'),rec,'rec=+this.value;rowId=0')
 let [h,s,r]=D.W[rec];rowId=Math.min(rowId,r.length-1)
 select('Inspect square',r.map(([j,x])=>'#'+j+'  ×  '+x),rowId,'rowId=+this.value')
 controls+='<button onclick="removed=!removed;draw()">'+(removed?'Restore square':'Remove square')+'</button>'
 let ids=[...new Set(r.flatMap(v=>v[3].map(w=>w[0])))].sort((a,b)=>a-b),[b,n]=sumrow(r,removed?rowId:-1)
 head('An integer witness against real angles','Tag table '+h+'    /    twist '+(rec%2?'B':'A')+'    /    '+r.length+' signed squares    /    '+ids.length+' independent edge coordinates before constraints')
 let [j,x,rhs,w]=r[rowId],pw=740,ph=400,dx=pw/ids.length,dy=ph/r.length
 label(35,160,'SIGNED COEFFICIENTS    /    ROWS ARE SQUARES, COLUMNS ARE EDGES')
 rect(35,181,pw,ph,'#f1f5f6')
 rect(35,181+rowId*dy,pw,Math.max(dy,2),'#ffe3c7')
 r.forEach(([j,x,b,w],k)=>{for(let [i,v]of w){
    let small=dx>14?2:0
    rect(35+ids.indexOf(i)*dx+small,181+k*dy+small,Math.max(1,dx-2*small),Math.max(1,dy-2*small),removed&&k===rowId?light:(x*v>0?teal:navy),small)
    if(dx>32)txt(35+(ids.indexOf(i)+.5)*dx,186+(k+.5)*dy,x*v>0?'+'+x*v:x*v,16,'white',700,'middle')
 }})
 if(dx>32)ids.forEach((i,k)=>txt(35+(k+.5)*dx,605,i,13,sub,400,'middle'))
 label(816,160,'SQUARE #'+j+(removed?'    REMOVED':'    INCLUDED'),removed?amber:ink)
 txt(816,192,'Weight '+x+'    ·    right side '+rhs,17,ink)
 let V=w.map(([i,v],k)=>D.E[i].find(t=>D.E[w[(k+3)%4][0]].includes(t)))
 const p=[[851,238],[1065,238],[1065,344],[851,344]]
 w.forEach(([i,v],k)=>{let [a,b]=p[k],[u,t]=p[(k+1)%4];line(a,b,u,t,x*v>0?teal:navy,3);txt((a+u)/2+[0,33,0,-33][k],(b+t)/2+[20,5,-10,5][k],V[k]^V[(k+1)%4],14,sub,700,'middle')})
 p.forEach(([a,b],i)=>{dot(a,b,19,ink);txt(a,b+5,V[i],15,'white',600,'middle')})
 txt(958,295,'actor labels',14,sub,400,'middle')
 line(815,384,1123,384)
 label(815,414,'NONZERO EDGE SUMS');txt(815,454,n,34,n?amber:teal,700)
 label(815,486,'WEIGHTED RIGHT SIDE');txt(815,527,b+'   ≡   '+Math.abs(b%2)+'  mod 2',27,ink,600)
 txt(815,573,n?'Cancellation broken':'0 ≡ 1   ·   impossible',22,n?amber:teal,700)
 dot(43,641,7,teal);txt(59,647,'Positive',16);dot(160,641,7,navy);txt(175,647,'Negative',16)
 txt(300,647,'Highlighted row = selected square. The sign uses the full integer weight.',16,sub)
 note('The edge angles are arbitrary real numbers modulo two. Their integer coefficients cancel exactly. Removing any row exposes four terms. A broken witness makes no claim about feasibility of the remaining system.')
}
function audit(){
 for(let [h,s,r] of D.W){
   let [b,n]=sumrow(r,-1);if(n||!(b%2))return false
   for(let i=0;i<r.length;i++)if(sumrow(r,i)[1]!==4)return false
 }
 return D.inc.length===2513&&D.inc.every(([i,t,u,l])=>l.length>0&&l.every(a=>D.at[t].includes(a)&&D.at[u].includes(a)))
}
function draw(reset=true){
 svg='<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1160 680" role="img" aria-label="'+names[mode]+'"><title>'+names[mode]+'</title>';rect(0,0,1160,680,'white')
 controls='';[lift,faces,transport,sums,reuse][mode]()
 $('#plate').innerHTML=svg+'</svg>'
 if(reset)$('#tools').innerHTML=controls
 document.querySelectorAll('nav button').forEach((b,i)=>b.setAttribute('aria-pressed',i===mode))
}
$('nav').innerHTML=names.map((s,i)=>'<button onclick="mode='+i+';draw()">'+s+'</button>').join('')
$('#export').onclick=()=>{let a=document.createElement('a');a.href=URL.createObjectURL(new Blob([$('svg').outerHTML],{type:'image/svg+xml'}));a.download=names[mode]+'.svg';a.click();setTimeout(()=>URL.revokeObjectURL(a.href),3000)}
draw()
function reuse(){
 head('A large edge gain need not compound','The signed table at grade 6 is conjugated by a diagonal change of basis. Two separate matrices illustrate other possible growth rates.')
 slider('Basis exponent','expo',expo,0,40);slider('Repeats','steps',steps,1,64)
 let shear=n=>Math.log2((2+n*n+n*Math.sqrt(n*n+4))/2),counts=[n=>2*expo*(n%2),shear,n=>2*n],col=[teal,navy,amber]
 label(36,162,'LOG₂ CONDITION NUMBER');label(820,162,'AFTER '+steps+' REPETITIONS')
 let X=n=>70+n*11,Y=n=>550-n*2.75
 for(let n=0;n<=128;n+=16){line(70,Y(n),774,Y(n),light);txt(58,Y(n)+5,n,14,sub,400,'end')}
 for(let n=0;n<=64;n+=8)txt(X(n),577,n,14,sub,400,'middle')
 line(X(steps),190,X(steps),550,ink,1.5,'4 3')
 counts.forEach((f,i)=>{
    for(let j=1;j<=64;j++)line(X(j-1),Y(f(j-1)),X(j),Y(f(j)),col[i],i===0?1.5:3)
    dot(X(steps),Y(f(steps)),6,col[i]);label(820,210+121*i,['REBASED SIGNED TABLE','SHEAR CONTROL','DIAGONAL CONTROL'][i],col[i])
    txt(820,250+121*i,Number(f(steps).toFixed(4)),31,col[i],700)
    txt(820,278+121*i,['6 → 56 → 57 → 6','Unit shear raised to n','diag(2, ½) raised to n'][i],16,sub)
 })
 txt(430,605,'Repeated word or matrix power  n',16,ink,600,'middle')
 txt(36,649,'At the selected grade the index shifts by 7. The shift squares to identity. The green trace alternates between 0 and '+(2*expo)+'.',16,ink,500)
 note('Only the green curve uses Obelisk transitions. A change of basis multiplies the first coordinate at grade 6 by 2 to the selected exponent. The other two curves illustrate polynomial and exponential distortion. Theorem 21.3 gives no numerical rate and neither example is a proposed smaller controller.')
}
