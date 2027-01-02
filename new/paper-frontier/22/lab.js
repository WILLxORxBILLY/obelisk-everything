const $=x=>document.querySelector(x),ink='#142f45',sub='#496475',teal='#00776a',amber='#b94821',ice='#e8f1f2',navy='#2d558e',light='#bbcbd1'
function rect(x,y,w,h,c,r=0){svg+='<rect x="'+x+'" y="'+y+'" width="'+w+'" height="'+h+'" rx="'+r+'" fill="'+c+'"/>'}
function line(x,y,u,v,c=light,w=1,d=''){svg+='<line x1="'+x+'" y1="'+y+'" x2="'+u+'" y2="'+v+'" stroke="'+c+'" stroke-width="'+w+'" stroke-dasharray="'+d+'"/>'}
function dot(x,y,r,c){svg+='<circle cx="'+x+'" cy="'+y+'" r="'+r+'" fill="'+c+'"/>'}
function txt(x,y,s,n=16,c=ink,b=400,a='start',font='Arial,sans-serif'){svg+='<text x="'+x+'" y="'+y+'" font-family="'+font+'" font-size="'+n+'" font-weight="'+b+'" fill="'+c+'" text-anchor="'+a+'">'+s+'</text>'}
function label(x,y,s,c=sub){txt(x,y,s,14,c,700)}
function head(title,caption){txt(35,31,'OBELISK    /    22      +      '+names[mode].toUpperCase(),14,teal,700);txt(35,74,title,35,ink,500,'start','Georgia,serif');txt(35,105,caption,17,sub);line(35,125,1125,125)}
function note(s){$('#note').textContent=s}
function select(s,list,n,f){controls+='<label>'+s+'<select onchange="'+f+';draw()">'+list.map((x,i)=>'<option value="'+i+'" '+(i===n?'selected':'')+'>'+x+'</option>').join('')+'</select></label>'}
function slider(s,k,v,min,max){controls+='<label>'+s+' <input type="range" min="'+min+'" max="'+max+'" value="'+v+'" oninput="'+k+'=+this.value;draw(false)" onchange="draw()"></label>'}
const names=['01  Signed boundary','02  Kernel ranks','03  Station reads','04  Decoding']
let svg,controls,mode=0,fid=0,fault=0,sel=1,tid=0,wave=25,side=0
function incidence(){
 select('Square',D.rows.map((a,i)=>String(i+1).padStart(2,'0')+'  ·  '+a.slice(2).join(' → ')),fid,'fid=+this.value')
 select('Edit',['Original','Delete','Reverse weight'],fault,'fault=+this.value')
 let w=D.rows.map((a,i)=>i===fid?[1,0,-1][fault]:1),s=D.cols.map(l=>l.reduce((a,b,i)=>a+w[i]*b,0))
 let sum=D.rows.reduce((a,b,i)=>a+w[i]*b[0],0),n=s.filter(Boolean).length
 head('Where the determinant signs cancel','Each row is one lifted square. Each column is an edge between two lifted grades, oriented toward the larger grade.')
 let x=62,y=184
 label(35,157,'39 WEIGHTS     ×     77 ORIENTED EDGES');label(807,157,'SQUARE '+(fid+1)+'     /     WEIGHT '+D.rows[fid][0]*w[fid])
 for(let i=0;i<39;i++){
   if(i===fid)rect(32,y+i*10-1,729,11,'#ffdec9')
   if(i%5===0||i===38)txt(54,y+i*10+8,i+1,12,ink,500,'end')
 }
 D.cols.forEach((c,j)=>{
   let a=x+9*j
   if(j%10===0||j===76)txt(a+4,177,j+1,12,sub,400,'middle')
   if(c[fid])rect(a,y-3,8,396,'#f9decc')
   c.forEach((v,i)=>{if(v)rect(a,y+10*i,8,9,!w[i]?light:w[i]*v>0?teal:navy)})
   rect(a,589,8,12,s[j]?amber:ice)
 })
 label(36,601,'Σ')
 let [v,j,...f]=D.rows[fid],pt=[[871,207],[1052,207],[1052,355],[871,355]]
 pt.forEach(([a,b],k)=>{let [c,d]=pt[(k+1)%4],l=f[k]<f[(k+1)%4]?1:-1,col=w[fid]?(w[fid]*l*v>0?teal:navy):light
    line(a,b,c,d,col,3)
    txt((a+c)/2+[0,36,0,-36][k],(b+d)/2+[25,6,-12,6][k],f[k]^f[(k+1)%4],14,col,600,'middle')})
 pt.forEach(([a,b],k)=>{dot(a,b,28,ink);txt(a,b+5,f[k]+'·'+(j^(k%2)),15,'white',700,'middle')})
 txt(811,416,'Nodes show grade · sheet. Edges show XOR.',15,sub)
 label(810,463,'SIGNED WEIGHT');label(981,463,'OPEN COLUMNS')
 txt(812,513,sum,43,ink,600);txt(983,513,n,43,n?amber:teal,600)
 txt(810,561,n?'Cancellation broken':'1 = (−1)ʳ   ⇒   r even',23,n?amber:teal,600)
 txt(810,595,n?'Residual magnitude '+Math.max(...s.map(Math.abs)):'All 156 contributions accounted for',16,sub)
 dot(43,636,6,teal);txt(58,641,'+1',16);dot(120,636,6,navy);txt(135,641,'−1',16)
 txt(200,641,'Highlighted row and columns belong to the selected square.',16,sub)
 note('The reversal control changes four integer sums by two and leaves all binary edge parities intact. The proof works over the integers before taking the sign. A failed edited certificate says nothing about existence.')
 return [sum,n]
}
const cases=[[[2]],[[1,1]],[[1],[1]],[[2,2]],[[3,1]],[[1,1],[1,1]]]
function ranks(){
 select('Block sizes per positive label',cases.map(a=>a.map(u=>u.join(' + ')).join('   /   ')),sel,'sel=+this.value')
 head('A kernel can see a hidden Jordan block','Each spectral label has a distinct opposite. The chart gives one sign of each pair. The opposite sign has identical ranks.')
 let l=cases[sel],total=2*l.flat().reduce((a,b)=>a+b),fail=false
 label(35,161,'BLOCKS AT ONE SIGN');label(360,161,'DIMENSION OF THE KERNEL OF THE k-TH POWER')
 for(let k=0;k<=4;k++){line(400+152*k,196,400+152*k,457,ice,2);txt(400+152*k,484,k,16,sub,600,'middle')}
 for(let n=0;n<=4;n++){let y=451-60*n;line(390,y,1050,y,light);txt(377,y+5,n,15,sub,400,'end')}
 l.forEach((u,i)=>{
    let col=[teal,navy][i],y=214+138*i
    txt(38,y,'λ'+(i+1),22,col,600)
    u.forEach((v,j)=>{for(let r=0;r<v;r++)rect(87+r*40,y-25+j*42,37,37,col,3)})
    txt(87,y+u.length*42,'Lengths   '+u.join(', '),16,sub)
    let prev=0
    for(let k=1;k<=4;k++){
       let n=u.reduce((a,b)=>a+Math.min(k,b),0),x=400+k*152
       line(x-152,451-60*prev,x,451-60*n,col,i?2:4,i?'6 4':'')
       dot(x,451-60*n,10-5*i,n%2?amber:col)
       prev=n;if(n%2)fail=true
    }
 })
 label(35,543,'TOTAL DIMENSION');txt(35,589,total,36,ink,600)
 txt(356,543,fail?'An odd rank contradicts the sheet identity.':'Every kernel has even rank in this example.',22,fail?amber:teal,600)
 txt(356,585,'rₖ = ∑ min(k, block length)      ·      blocks of size k = 2rₖ − rₖ₋₁ − rₖ₊₁',18,sub)
 txt(356,636,'Orange marks odd ranks. Coincident curves share the same ranks.',16,sub)
 note('These are hypothetical Jordan data. Equal ranks on opposite spectra follow from anticommutation. Passing the parity test alone does not construct transitions. At total dimension four only a single pair with two size-one blocks at each sign survives.')
 return fail
}
function station(){
 select('Return',D.walks.map((a,i)=>(i+1)+'   ·   '+a.join(' → ')),tid,'tid=+this.value')
 head('One station, two anticommuting anchors','The matrix records direct nine-swap links among 61 triangle readings. The final reading is a four-step return.')
 const {i,j}=D,cat=h=>[i,j].includes(h)?0:h===61?16:D.link[h][i]||D.link[h][j]?8:15
 let l=Array.from({length:62},(_,k)=>k).sort((x,y)=>cat(x)-cat(y)||D.deg[y]-D.deg[x])
 let y=168,x=60
 rect(x,y,496,496,ice)
 l.forEach((u,h)=>{
    if(u===tid){rect(x+8*h,y,8,496,'#ffd3af');rect(x,y+8*h,496,8,'#ffd3af')}
    let col=cat(u)===0?amber:cat(u)===8?teal:cat(u)===15?navy:sub
    rect(x+8*h,y-18,7,12,col)
    if(D.deg[u]>=47)rect(x-18,y+8*h,12,7,amber)
 })
 l.forEach((u,h)=>l.forEach((v,k)=>{if(D.link[u][v])rect(x+8*h,y+8*k,7,7,u===tid||v===tid?amber:ink)}))
 label(608,161,'RETURN '+(tid+1)+'   /   '+(D.deg[tid]?'TRIANGLE':'FOUR STEPS'))
 txt(608,203,D.walks[tid].join('   →   '),23,ink,600)
 txt(608,239,'Free real inputs     '+cat(tid)+'      ·      Links in sample     '+D.link[tid].reduce((a,b)=>a+b),17,sub)
 line(608,268,1115,268)
 label(608,302,'READS');label(944,302,'EACH');label(1055,302,'INPUTS')
 ;[[2,'Fixed anchors',0,amber],[29,'Linked to one anchor',8,teal],[30,'Other triangles',15,navy],[1,'Final quadrilateral',16,sub]].forEach(([n,s,v,c],k)=>{
    let y=342+46*k;rect(609,y-17,11,18,c);txt(634,y,n,18,c,700);txt(684,y,s,17);txt(960,y,v,18,sub,500);txt(1109,y,n*v,19,ink,600,'end')
 })
 line(608,505,1115,505);txt(608,550,'62 reads   /   187 transitions',21,ink,600);txt(1109,550,698,31,teal,700,'end')
 txt(608,600,'Left strip   ·   18 reads with forced scalar squares',16,sub)
 txt(608,633,'Top strip   ·   categories ordered as in the table',16,sub)
 note('The displayed count prices normalized real coordinates in one of four anchor sign choices. It precedes nonlinear constraints. An anchor is a chosen basis convention, and still costs a whole-map read. The link table uses only commissioned pairs.')
 return l.reduce((a,b)=>a+cat(b),0)
}
function waves(){
 select('Charge',['Zero','One'],side,'side=+this.value;wave=Math.min(wave,D.waves[side].length-1)')
 let l=D.waves[side],v=l.slice(0,wave+1).reduce((a,b)=>a+b),total=l.reduce((a,b)=>a+b)
 slider('Wave','wave',wave,0,l.length-1)
 head('How three known sides force a fourth','Wave 0 contains the tree and read chords. Each later wave uses only previously determined maps, with signs and inverses.')
 label(36,164,'NEW EDGES   /   WAVE '+wave);txt(36,210,l[wave],36,teal,700)
 label(406,164,'TOTAL RECOVERED');txt(406,210,v+' / '+total,36,ink,700)
 label(812,164,'FACES LEFT FOR CONSISTENCY');txt(812,210,side?5394:9633,36,navy,700)
 let w=1038/l.length,H=Math.ceil(Math.max(...l)/100)*100
 for(let i=0;i<=H;i+=100){let y=570-i/H*300;txt(61,y+5,i,14,sub,400,'end');line(75,y,1120,y,light)}
 l.forEach((n,k)=>{let x=78+w*k;rect(x,570-n/H*300,w-5,n/H*300,k===wave?amber:k<wave?teal:ice);txt(x+(w-5)/2,595,k,14,sub,400,'middle')})
 txt(76,640,'Parallel decoding waves     /     Each bar counts edges once. Charge '+side+' uses the station at grade '+(side?2:52)+'.',17,sub)
 note('The wave count describes this recipe. The optimality proof concerns read count and total transitions. Individual edge values are exact matrices, so numerical conditioning and acquisition precision are separate questions.')
 return v
}
function draw(reset=true){
 svg='<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1160 680" role="img" aria-label="'+names[mode]+'"><title>'+names[mode]+'</title>';rect(0,0,1160,680,'white')
 controls='';[incidence,ranks,station,waves][mode]()
 $('#plate').innerHTML=svg+'</svg>'
 if(reset)$('#tools').innerHTML=controls
 document.querySelectorAll('nav button').forEach((b,i)=>b.setAttribute('aria-pressed',i===mode))
}
$('nav').innerHTML=names.map((s,i)=>'<button onclick="mode='+i+';draw()">'+s+'</button>').join('')
$('#export').onclick=()=>{let a=document.createElement('a');a.href=URL.createObjectURL(new Blob([$('svg').outerHTML],{type:'image/svg+xml'}));a.download=names[mode]+'.svg';a.click();setTimeout(()=>URL.revokeObjectURL(a.href),3000)}
draw()
