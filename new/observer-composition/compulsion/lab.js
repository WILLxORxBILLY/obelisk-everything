'use strict'
const $=s=>document.querySelector(s),teal='#007e71',ink='#12313e',gray='#5f7278',gold='#bc721b',red='#be4e28',faint='#e7efeb',mist='#f6f3eb'
let S={},s='',g,b,ctrl
const A=n=>Array.from({length:n},(_,i)=>i),sum=a=>a.reduce((a,b)=>a^b,0),mask=(m,a)=>sum(a.filter((x,i)=>(m>>i)&1)),B=(a,b)=>sum(A(8).map(i=>((mask(a,db.rows)&b)>>i)&1)),turn=(a,b)=>b^(B(a,b)*a),step=(v,[i,j])=>v.map((z,k)=>k===j?turn(v[i],z):z)
const pad=i=>String(i).padStart(2,'0'),bin=(m,k=5)=>m.toString(2).padStart(k,'0'),path=(v,str)=>[...str].reduce((x,l)=>step(x,db.menu[l]),v)
function box(x,y,w,h,c=mist,r=5,attr=''){s+='<rect x="'+x+'" y="'+y+'" width="'+w+'" height="'+h+'" fill="'+c+'" rx="'+r+'" '+attr+'/>'}
function line(x,y,u,v,c=gray,w=1,style=''){s+='<line x1="'+x+'" y1="'+y+'" x2="'+u+'" y2="'+v+'" stroke="'+c+'" stroke-width="'+w+'" '+style+'/>'}
function dot(x,y,r,c){s+='<circle cx="'+x+'" cy="'+y+'" r="'+r+'" fill="'+c+'"/>'}
function text(x,y,t,c=ink,size=15,align='start',weight=500,font='Arial'){s+='<text x="'+x+'" y="'+y+'" fill="'+c+'" font-family="'+font+'" font-size="'+size+'" text-anchor="'+align+'" font-weight="'+weight+'">'+t+'</text>'}
function lab(x,y,t,c=teal){text(x,y,t,c,13,'start',600,'monospace')}
function mid(x,y,t,c=ink,size=16){text(x,y,t,c,size,'middle',600,'monospace')}
function grid(x,y,v,k,n,active=teal){A(n).forEach(i=>{let a=(v>>(n-1-i))&1;box(x+i*k,y,k-3,k-3,a?active:faint,3);mid(x+i*k+k/2-1,y+k*.65,a,a?'white':gray,k*.48)})}
function ui(key,k){S[key]=k;render()}
function row(k,opts){return '<div class="row">'+opts.map(([name,v])=>'<button class="'+(S[k]===v?'on':'')+'" onclick="ui(\''+k+'\','+v+')">'+name+'</button>').join('')+'</div>'}
function slider(k,l,m,n){return '<label for="'+k+'">'+l+' · '+S[k]+'</label><input type="range" min="'+m+'" max="'+n+'" value="'+S[k]+'" id="'+k+'" oninput="slide(this)">'}
function slide(el){let x=el.id;S[x]=+el.value;render(true)}
const eq=t=>'<div class="equation">'+t+'</div>',tip=(t,w=false)=>'<div class="tip '+(w?'warn':'')+'">'+t+'</div>'
function show(name,lead,tag,legend,cap,stats,extra,why){
 $('#cap').textContent='Experiment '+pad(S.page)+'  /  '+names[S.page-1]+'   •   Bank '+b
 $('h1').textContent=name;$('#lead').textContent=lead;$('#tag').textContent=tag;$('#legend').textContent=legend
 $('.caption').textContent=cap;$('#why').textContent=why
 $('.read').innerHTML=stats.map(([x,y])=>'<div><small>'+x+'</small><b>'+y+'</b></div>').join('')
 ctrl='<h2>'+names[S.page-1]+'</h2><label>Installation</label>'+row('bank',[['E',0],['U',1]])+extra
 $('#chart').innerHTML='<svg xmlns="http://www.w3.org/2000/svg" role="img" viewBox="0 0 760 456"><title>'+name+'</title><desc>'+cap+'</desc>'+s+'</svg>'
}

const names=['Exchange','Certificate','Price','Roots','Broadcast','Register','Native']
const {labels,gram}=db.R,idx=x=>labels.indexOf(x),ip=(x,y)=>gram[idx(x)][idx(y)]
const polar=(x,y,d,a)=>[x+d*Math.cos(a),y+d*Math.sin(a)]
const xp=(x,y)=>db.C.edges.findIndex(([a,b])=>a===Math.min(x,y)&&b===Math.max(x,y))
const winding=(x,y)=>db.C.exponents[xp(x,y)]*(x<y?1:-1)
const triangle=t=>[...db.C.checks[t].slice(0,1).map(i=>db.C.edges[i][0]),...db.C.edges[db.C.checks[t][1]]]
const d=(x,y,u)=>x===y?0:(x^y)===u?3:B(x,y)?1:2
const fmt=x=>x.toLocaleString('en-US')
function update(state,a){let [i,r,e]=state,[j,h,z]=db.F[a][i];return [j,turn(a,r)^h,e^z]}
function state(v,w,t,home){return w.slice(0,t).reduce((h,k)=>update(h,v[k]),home)}
function reset(i=1,bank=0){S={page:i,bank,sub:113,val:3241,m:0,rot:0,angle:0,t:i===1?6:24,ix:0,iy:0,home:0,r:0,e:0,ref:1};render()}
function ui2(k,v){S[k]=v;if(k==='m')S.t=S.page===1?[6,5,2][v]:[24,24,2][v];render()}
function menu(k,opts){return row(k,opts).replaceAll('ui(','ui2(')}
function ring(x,y,r,c,w=1){s+='<circle cx="'+x+'" cy="'+y+'" r="'+r+'" fill="none" stroke="'+c+'" stroke-width="'+w+'"/>'}
function render(moving=false){
  s='';b=S.bank?'U':'E';g=db.banks[b]
  $('nav').innerHTML=names.map((t,i)=>'<button class="'+(S.page===i+1?'on':'')+'" onclick="reset('+(i+1)+',S.bank)"><i>'+pad(i+1)+'</i>'+t+'</button>').join('')
  const mode=['loop','control','double'][S.m],w=[db.R.loop,db.R.control,[0,0]][S.m]
  const switcher=menu('m',[['Loop',0],['Control',1],['Double',2]])+slider('t','Commands',0,w.length)
  if(S.page===1){
    let k=['twist','flat','double'][S.m],rec=db.L[b][k], [v,c,h]=rec[S.t]
    let ops=['01 10 01 10 01 10','01 21 02 21 02','01 01'][S.m].split(' ')
    lab(32,36,'GRADE PATH   /   ACTOR → RECIPIENT')
    A(3).forEach(j=>mid(190+105*j,76,'Slot '+j))
    lab(508,77,'ROOT     PRODUCT')
    rec.forEach(([v,r,p],i)=>{
      let y=109+i*44
      if(i===S.t)box(22,y-24,711,40,'#dcece7')
      mid(85,y+4,i?ops[i-1].split('').join(' → '):'Start',i===S.t?teal:gray)
      v.slice(0,3).forEach((x,j)=>{let x0=190+j*105,changed=i&&ops[i-1][1]==j
        dot(x0,y-1,16,changed?teal:ink);mid(x0,y+4,x,'white',14)})
      ;[r,p].forEach((z,a)=>A(3).forEach(j=>{
        let on=(z>>j)&1,xx=495+j*34+137*a
        box(xx,y-15,29,29,on?red:faint,4);mid(xx+14.5,y+5,on?'−':'+',on?'white':ink,19)
      }))
    })
    mid(381,427,v+''===g+''?'All eight grades at launch values':'At least one grade still displaced',teal,17)
    show('What survives a return?','Follow three of the eight residents. Orange minus signs show the two additional transport laws.','Live grade replay','Left · native grade path      /      Right · two mathematical sign registers, slots 0, 1, 2','A double flips a product sign. Six alternating hits flip both root orientations. Five hits test a triangle of independent grades.',[['Attempt',S.t+' / '+ops.length],['Grades back',v+''===g+''?'Yes':'No'],['Root flips',c.toString(2).replaceAll('0','').length],['Product flips',h.toString(2).replaceAll('0','').length]],menu('m',[['Six',0],['Five',1],['Double',2]])+slider('t','Offers',0,ops.length)+eq('Hit  ·  y ↦ y + x<br>Root  ·  v ↦ v − ⟨u,v⟩u<br>Product  ·  Y ↦ YX')+tip('The grade engine observes neither sign. The two laws agree on every native grade.'),'Only the recipient changes. A reversal takes at least three incoming hits. Determinant parity demands at least two reversed roots. The six-turn exchange attains the bound.')
  }else if(S.page===2){
    let x=triangle(S.val-1),p=[g[0],g[1],g[0]^g[1]]
    ;[x,p].forEach((v,k)=>{
      let cx=194+k*370,m=0,xy=[[cx,104],[cx-115,291],[cx+115,291]]
      lab(cx-142,39,k?'FOLDED   /   SUM ZERO':'TEST '+S.val+'   /   INDEPENDENT')
      v.forEach((a,j)=>{
        let op=winding(a,v[(j+1)%3]),[r,t]=xy[j],[u,l]=xy[(j+1)%3];m+=op
        line(r,t,u,l,op?red:teal,3);let h=(r+u)/2,q=(t+l)/2
        dot(h,q,18,op?red:teal);mid(h,q+5,op>0?'+1':op===0?'0':'−1','white',14)
      })
      v.forEach((a,j)=>{dot(...xy[j],25,ink);mid(xy[j][0],xy[j][1]+5,a,'white')})
      box(cx-148,349,296,63,k?'#fae7dc':'#e2f0eb')
      mid(cx,376,'Exponent sum  '+m,k?red:teal)
      mid(cx,397,k?(S.ref?'Reversed':'Collapsed'):'Identity',ink,15)
    })
    show('One free edge survives','Choose any of the 3,241 checks. An independent triangle closes evenly. Every folded triangle closes oddly.','Universal group C₂','Traverse top → left → right → top   /   edge numbers are powers in a tree gauge','Changing the fibre action leaves every grade unchanged. The same odd loop can act by a swap or act trivially.',[['Charged grades',120],['Hit edges','3,360'],['Flat triangles','30,240'],['Folded','1,120']],slider('val','Certificate row',1,3241)+row('ref',[['Swap',1],['Ignore',0]])+eq('3,360 − 119 = 3,241<br>g² = identity')+tip('The last check imposes order two. Without a known binary fibre, one fewer test allows a nonzero translation modulo three.'),'Gauge away the tree, solve two known sides at a time, name the single remaining generator and continue. The last equation kills its square. Only tests of transport maps are counted.')
  }else if(S.page===3){
    let u=db.norm[S.bank],q=labels.filter(y=>B(u,y)),x=q[S.ix],y=q[S.iy],colors=[ink,teal,'#d4e2de',red]
    for(let i=0;i<56;i++)for(let j=0;j<56;j++)box(24+7*j,25+7*i,7.1,7.1,colors[d(q[i],q[j],u)],0,'data-x="'+i+'" data-y="'+j+'"')
    let px=27.5+S.iy*7,py=28.5+S.ix*7
    line(24,py,416,py,'white',1.5);line(px,25,px,417,'white',1.5);ring(px,py,6,gold,3)
    lab(455,39,'CUT NORMAL  '+u)
    mid(592,105,x+' → '+y,ink,28)
    const cost=d(x,y,u)
    ;[1,27,27,1].forEach((count,j)=>{
      let y0=138+45*j
      box(461,y0,27,27,colors[j]);mid(474,y0+19,j,j===2?ink:'white')
      box(499,y0,Math.max(count*6,7),27,colors[j],2);mid(696,y0+19,count)
    })
    mid(588,365,'K = 3 − 2d = '+(3-2*cost),ink,20)
    mid(588,396,'rank 7    /    K² = 24 K',teal,15)
    show('The price of changing one resident','Every cell is a minimum over unbounded histories with the other seven restored. Select a cell to inspect it.','Exact minima','Rows · start     /     columns · finish     /     bars · number of endpoints at each crossing price','The same seven live offers preserve these four shells. The most expensive replacement leaves every internal comparison unchanged.',[['Start',x],['Finish',y],['Crossings',cost],['Antipode',x^u]],slider('ix','Start index',0,55)+slider('iy','Finish index',0,55)+'<div class="row"><button onclick="ui(\'iy\','+q.indexOf(x^u)+')">Go to antipode</button></div>'+eq('U · (3, 7) (4, 6) (5, 5)<br>E · (3, 3)')+tip('Pairs count crossings and total hits for the opening antipode. Local preparation and undo cost real turns.'),'All cells admit exact schedules using only current actors. The return of the other seven constrains the possible directions of one or two crossings. The colors show prices 0 through 3.')

  }else if(S.page===4){
    let x=labels[S.ix],a=S.rot*Math.PI/180,t=S.angle*Math.PI/180
    let points=db.P.flatMap(([r,u,v,h],i)=>[-1,1].map(p=>{
      let q=p*(r*Math.cos(a)+v*Math.sin(a)),w=p*(u*Math.cos(a)+h*Math.sin(a))
      return [q*Math.cos(t)-w*Math.sin(t),w*Math.cos(t)+q*Math.sin(t),p,i]}))
    let scale=196/Math.max(...points.map(([x,y])=>Math.hypot(x,y)))
    points=points.map(([r,h,p,i])=>[227+r*scale,224+h*scale,p,i])
    let [X,Y]=points.find(q=>q[2]===1&&q[3]===S.ix)
    if(!a)for(let r of new Set(points.map(([r,u])=>Math.round(Math.hypot(r-227,u-224)))))ring(227,224,r,'#c9d7d3',.7)
    for(let [r,h,p,i] of points)if(p*ip(x,labels[i])===1&&S.ref)line(X,Y,r,h,'#007c74',.85,'opacity=".34"')
    for(let [r,h,p,i] of points){
      let z=p*ip(x,labels[i]),col=Math.abs(z)===2?ink:z===1?teal:z<0?red:'#adbebb'
      s+='<circle cx="'+r+'" cy="'+h+'" r="'+(Math.abs(z)===2?6:z?3.6:2.6)+'" fill="'+col+'" data-k="'+i+'"><title>Grade '+labels[i]+' · inner product '+z+'</title></circle>'
    }
    ring(X,Y,10,gold,2.5)
    lab(468,56,'ANCHOR   /   GRADE '+x)
    ;[[ink,'±2','2 poles'],[teal,'+1','56 near'],[red,'−1','56 far'],['#adbebb','0','126 silent']].forEach(([col,v,name],j)=>{
      dot(486,112+j*46,7,col);mid(532,118+j*46,v);text(575,118+j*46,name,ink,17)
    })
    box(464,312,265,94,faint)
    mid(595,352,'1 + 56 + 63 = 120',ink,18)
    mid(595,381,'lines   /   240 roots',teal,15)
    show('One cut reconstructs E₈','Rotate the projected roots or select a line. Numerical projection is for display only. All inner products are exact.','Real representation','Gold · selected root      /      edges · positive unit overlap      /      initial view · Coxeter plane','The 756 one-crossing pairs give 63 new lines, each twelve times. The result reconstructs the grade action without choosing a physical sign.',[['Rank',8],['Reflections',120],['Binary span',256],['Gram','G² = 30G']],slider('ix','Line index',0,119)+slider('rot','Mix planes (°)',0,90)+slider('angle','Rotate (°)',0,360)+row('ref',[['Edges',1],['Points',0]])+tip('The two planes use Coxeter exponents 1 and 7. Projected distances need not be actual root distances.'),'Start with the rank-seven Gram factor of the price. Adjoin its normal and differences. Integer dot products determine every reflection. Gray roots are orthogonal to the selected line.')
  }else if(S.page===5){
    let [v,p,r]=db.R.trace[b][mode][S.t]
    lab(27,37,'SLOT')
    ;['INITIAL','CURRENT','PRODUCT','ROOT'].forEach((k,j)=>mid(178+147*j,37,k,gray,15))
    v.forEach((x,i)=>{
      let y=57+i*40
      box(21,y,714,36,w[S.t-1]===i?'#d9eeea':mist)
      mid(49,y+23,i,teal)
      ;[g[i],x,p[i]?'−':'+',r[i]?'−':'+'].forEach((z,j)=>mid(178+147*j,y+24,z,z==='−'?red:ink,j>1?23:16))
    })
    w.forEach((z,i)=>{box(23+i*30,398,27,30,i<S.t?ink:faint);mid(36+i*30,419,z,i<S.t?'white':gray,15)})
    show('A common reversal in 24 commands','Every broadcast preserves the comparison table. Its two lifts can disagree even after the grades return.','Whole frame','Commands run left to right     /     row highlight · last acting slot     /     signs relative to current grades','Each command addresses seven recipients. The whole-frame reflection includes the normal reversal, which a recipient-only offer omits.',[['Commands',S.t],['Attempts',S.t*7],['Hits',S.t*(S.bank?5:3)],['Grades back',v+''===g+''?'Yes':'No']],switcher+eq('Loop · (01247563)³<br>Control · four each of 0–5')+tip('At the final command compare all three schedules. Look for the signs the grade readout cannot distinguish.'),'Each dual column needs three occurrences of its command for reversal. The shown loop attains this minimum in both banks. Twenty-four individual hits on four disjoint pairs are a different execution.')
  }else if(S.page===6){
    const home=[S.home,S.r,S.e],states=[home];for(let k of w)states.push(update(states.at(-1),g[k]))
    let [j,r,e]=states[S.t]
    lab(30,36,'CHART   /   960');grid(30,51,j,34,10)
    lab(406,36,'CHARACTER   /   256');grid(406,51,r,31,8)
    lab(682,36,'Z');grid(678,51,e,34,1,red)
    lab(30,136,'CHART ADDRESS DURING THE COMMAND WORD')
    for(let q of [0,320,640,959]){line(75,371-q*.214,719,371-q*.214,'#bdceca',1);text(60,375-q*.214,q,gray,14,'end')}
    let xy=states.map(([j],i)=>[82+628*i/w.length,371-j*.214])
    xy.forEach(([x,y],i)=>{if(i)line(...xy[i-1],x,y,i<=S.t?teal:'#c3cecb',2)})
    xy.forEach(([x,y],i)=>{if(i===S.t)ring(x,y,10,gold,2.5);dot(x,y,4.9,states[i][2]?red:ink);mid(x,402,i,gray,12)})
    mid(385,438,'Command number',ink,15)
    show('The joint register has 491,520 states','Start anywhere in the compiled controller. The full loop changes precisely the last bit at every launch.','Exact finite controller','Orange dots · central bit one    /    chart numbers have no metric significance','The 19-bit state uses a compiled table and a supplied command. The chart and correction field are both charged to persistent memory.',[['Chart',j],['Character',r],['Central bit',e],['Address',fmt(512*j+2*r+e)]],switcher+slider('home','Launch chart',0,959)+slider('r','Launch character',0,255)+row('e',[['Start 0',0],['Start 1',1]])+tip('The proof of minimality uses the ATLAS subgroup list. See Native for a larger explicit realization on ternary roles.'),'Maintain the inverse accumulated action on cosets of a simultaneous S₉ lift. Each lookup returns the new chart and two additive corrections. All 11,520 table rows were checked on all 120 lines.')
  }else{
    const a=g[0],h=g[1],zero=a^h,code=t=>t===0?zero:t===1?a:h
    let seed=db.T.seed.map(code),reg=[...seed,zero],calls=w.flatMap(i=>db.T.circuits[g[i]]),n=S.t===0?0:113*(S.t-1)+S.sub,hits=0
    for(let [i,j] of calls.slice(0,n)){hits+=B(reg[i],reg[j]);reg[j]=turn(reg[i],reg[j])}
    const color=x=>x===zero?faint:x===a?teal:red,delta=seed.filter((x,i)=>x!==reg[i]).length
    lab(32,36,'120 ORDERED ROLES   /   EACH CELL SHOWS ITS ACTUAL BINARY GRADE')
    let last=calls[n-1]||[-1,-1]
    seed.forEach((x,i)=>{
      let xx=35+i%15*46,yy=66+Math.floor(i/15)*39,u=reg[i]
      box(xx,yy,41,34,color(u),3,last.includes(i)?'stroke="'+gold+'" stroke-width="3"':'')
      mid(xx+20,yy+22,u,u===zero?gray:'white',14)
    })
    ;[[a,'Positive'],[h,'Negative'],[zero,'Empty']].forEach(([x,title],i)=>{dot(60+207*i,409,10,color(x));text(81+i*207,414,title+' · '+x)})
    lab(605,414,'LAST  '+(n?last.join(' → '):'—'))
    show('A register made of turns','Inspect each individual offer. A block of 113 calls advances all 120 roles without a lookup indexed by the state.','Native ternary code','Gold · last addressed pair     /     role 120 is the separate fixed actor     /     grade chart supplied','Twenty-four loop commands negate all 36 occupied signs. The equal-length control restores them. The extra writable roles and schedule are supplied.',[['Body calls',fmt(n)],['Hits',fmt(hits)],['Misses',fmt(n-hits)],['Changed',delta]],switcher+slider('sub','Within last command',0,113)+eq('28 × (3 + 1) + 1 = 113<br>121 launch turns excluded')+tip('Three offers swap two ternary grades. A fourth flips one sign. Misses are legal and counted.'),'Only a supplied issuer binds this recorded action to the actual command. The same body calls on a detached copy have the same output. Updating the code does not compel the associated encounter.')
  }
  if(!moving)$('aside').innerHTML=ctrl
  else{
    let tmp=document.createElement('aside');tmp.innerHTML=ctrl
    ;[...tmp.children].forEach((el,i)=>{if(el.tagName!=='INPUT')$('aside').children[i].replaceWith(el)})
  }
}
$('#chart').onclick=e=>{let z=e.target.dataset;if(z.k!==undefined)ui('ix',+z.k);if(z.x!==undefined){S.ix=+z.x;ui('iy',+z.y)}}
function download(name,content,type){const el=document.createElement('a'),url=URL.createObjectURL(new Blob([content],{type}));el.href=url;el.download=name;el.click();setTimeout(()=>URL.revokeObjectURL(url),1500)}
$('#save').onclick=()=>download('observer50.json',JSON.stringify({S,db},null,2),'application/json')
$('#vector').onclick=()=>download('encounter-'+S.page+'.svg',$('svg').outerHTML,'image/svg+xml')
$('#reset').onclick=()=>reset()
document.addEventListener('keydown',e=>{if(['INPUT','SELECT'].includes(e.target.tagName))return;if(/^[1-7]$/.test(e.key))reset(+e.key,S.bank);if(e.key.startsWith('Arrow')){let a=$('aside input');if(a){e.preventDefault();a.value=+a.value+(e.key==='ArrowRight'?1:-1);slide(a)}}})
reset()
