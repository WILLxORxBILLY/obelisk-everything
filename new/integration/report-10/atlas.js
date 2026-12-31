"use strict";
const $=id=>document.getElementById(id), wr=(id,s)=>$(id).textContent=s;
const I='#102c3d',S='#456271',G='#08776d',B='#355eb0',R='#b0401c',L='#c8d7d6',P='#edf3f1',W='#fff',Y='#ffdc92';
const line=(x,y,u,v,c=L,k=1,d='')=>'<line x1="'+x+'" y1="'+y+'" x2="'+u+'" y2="'+v+'" stroke="'+c+'" stroke-width="'+k+'" stroke-dasharray="'+d+'"/>';
const txt=(x,y,s,c=I,size=15,w=475,a='middle')=>'<text x="'+x+'" y="'+y+'" fill="'+c+'" font-size="'+size+'" font-weight="'+w+'" text-anchor="'+a+'">'+s+'</text>';
const rect=(x,y,w,h,c=P,r=5)=>'<rect x="'+x+'" y="'+y+'" rx="'+r+'" width="'+w+'" height="'+h+'" fill="'+c+'"/>';
const pt=(x,y,c=G,r=5,s=W)=>'<circle cx="'+x+'" cy="'+y+'" r="'+r+'" fill="'+c+'" stroke="'+s+'" stroke-width="1.6"/>';
const draw=(id,h,s)=>$(id).innerHTML='<svg role="img" aria-label="'+$(id).closest('article').querySelector('h3').textContent+'" viewBox="0 0 500 '+h+'">'+s+'</svg>';
const curve=(a,c,k=3)=>'<polyline stroke-width="'+k+'" stroke="'+c+'" fill="none" points="'+a.map(x=>x.join(',')).join(' ')+'"/>';
const cases=data.seven.labels, mat=data.values.K;
$('export').href=URL.createObjectURL(new Blob([JSON.stringify(data,null,1)],{type:"application/json"}));
function cost(n,a,b){
 if(2*a===b)return [2*Math.ceil(n/2),2*Math.ceil(n/2),'Pauli pairs'];
 if(a===b)return [2*n,2*n,'Orthogonal pairs'];
 const q=b-a,r=Math.ceil(b/q);
 let lo=Math.floor(2*n/(2*r-1)),hi=Math.floor((n-1)/(r-1)),tag='Integer counts';
 if(r*q===b){hi=lo;tag='Saturation theorem'}
 else if((b+(r-2)*q)**2>=4*a*b){lo=hi;tag='Path construction'}
 else if((5*r-1)*q>=5*b){const j=Math.min(r,Math.floor(4*q/(b-(r-1)*q))-3);lo=Math.max(lo,Math.floor((j+1)*n/((r-1)*(j+1)+1)));tag='Groups of up to '+(j+1)}
 else if(hi>=3&&n===(r-1)*hi+1){hi--;tag='Three-center obstruction'}
 return [2*n-hi,2*n-lo,lo===hi?tag:'Algebraic test needed'];
}
const marks=[[1,2],[9,14],[2,3],[3,4],[6,7],[1,1]];
let a=9,b=14;
function pricing(){
 const n=+$('n').value,p=a/b,[low,high,why]=cost(n,a,b);
 wr('cases',n);wr('class',2*n);wr('dim',low===high?low:low+' – '+high);wr('basis',low===high?'All dimensions counted':'Integer bounds only');wr('reason',why+' · '+(low===high?'exact for this budget.':'use the finite tree test to select the exact dimension.'));wr('nn',n);wr('pp',p.toFixed(4));wr('cmd','python3 price.py '+n+' '+a+'/'+b);
 wr('seven','At p = '+a+'/'+b+', seven cases require '+cost(7,a,b)[0]+' dimensions. Maximum error '+(50*(1-Math.sqrt(p))).toFixed(4)+'%.');
 Array.from($('presets').children).forEach((e,i)=>e.setAttribute('aria-pressed',a*marks[i][1]===b*marks[i][0]));
 let s=txt(9,18,'Dimension',S,14,540,'start'),X=p=>44+(p-.5)*858,Z=d=>195-25*(d-8);
 for(let d of [8,10,11,12,13,14])s+=line(44,Z(d),473,Z(d))+txt(31,Z(d)+5,d,S,14);
 for(let p of [.5,.6,.7,.8,.9,1])s+=txt(X(p),218,p.toFixed(1),S,14);
 s+=txt(260,242,'Squared bias',S,14)+line(X(p),29,X(p),201,B,1.8,'4 4');
 for(let [u,v,d] of [[.5,9/14,11],[9/14,3/4,12],[3/4,6/7,13],[6/7,1,14]])s+=line(X(u),Z(d),X(v),Z(d),G,3.5)+pt(X(u),Z(d),W,4,G)+pt(X(v),Z(d));
 s+=pt(X(.5),Z(8))+pt(X(p),Z(cost(7,a,b)[0]),R,7)+txt(X(9/14),Z(11)+26,'9/14',R,15,690);
 draw('stair',252,s);
 const points=Array.from({length:40},(_,i)=>cost(i+1,a,b)),x=i=>36+11*i,y=v=>202-2.1*v;
 s=txt(8,18,'Dimension',S,14,540,'start')+txt(478,18,'Exact  /  interval',S,14,540,'end');
 for(let j=0;j<=80;j+=20)s+=line(44,y(j),476,y(j))+txt(26,y(j)+5,j,S,14);
 for(let j of [1,10,20,30,40])s+=txt(x(j),222,j,S,14);
 s+=txt(260,243,'Cases',S,14)+line(x(n),28,x(n),202,R,1.7,'4 4');
 points.forEach(([lo,hi],i)=>{let u=x(i+1);s+=lo===hi?pt(u,y(lo),G,3.8):line(u,y(lo)+1,u,y(hi)-1,B,6)});
 draw('cost',252,s);
}
marks.forEach(([m,d])=>{const e=document.createElement('button');e.textContent=d===1?'Perfect':m+'/'+d;e.onclick=()=>{a=m;b=d;$('p').value=Math.round(1000*a/b);pricing()};$('presets').append(e)});
$('p').oninput=()=>{a=+$('p').value;b=1000;pricing()};$('n').oninput=pricing;pricing();
let word=0, len=0;
function reset(){word=0;len=0;operate()}
function odd(mask){return ((word&mask).toString(2).split('1').length-1)%2}
function operate(){
 let i=$('chosen').selectedIndex,init=+$('init').value;
 const mask=data.seven.basisMasks,psi=data.values.psi[i][init].map((x,j)=>odd(mask[j])?-x:x);
 const signed=mat.reduce((s,row,j)=>s+row.reduce((t,m,k)=>t+2*m*psi[j]*psi[6+k],0),0);
 const nodes={H:[250,64,0],L:[123,178,6],R:[377,178,8],0:[408,64,10],1:[47,291,2],2:[196,291,3],3:[304,291,4],4:[453,291,5]};
 let s='';
 cases.forEach(({edge},j)=>{
   const [x,y]=nodes[edge[0]],[u,v]=nodes[edge[1]],cx=(x+u)/2,cy=(y+v)/2;
   s+=line(x,y,u,v,j===i?R:L,j===i?6:3)+rect(cx-19,cy-12,38,24,j===i?Y:P)+txt(cx,cy+5,edge,I,14,700);
   $('calls').children[j].setAttribute('aria-pressed',!!(word&(1<<j)));
 });
 for(let [name,[x,y,k]] of Object.entries(nodes)){
   let hub='HLR'.includes(name),sel=cases[i].edge.includes(name);
   if(sel)s+=pt(x,y,Y,36);
   s+=pt(x,y,odd(mask[k])?R:I,30)+txt(x,y-2,name+(odd(mask[k])?' −':' +'),W,16,660)+txt(x,y+16,hub?'2D':'1D','#d8f3ea',13);
 }
 s+=txt(6,17,'Vertex signs after the word',S,14,540,'start');
 draw('graph',333,s);
 s=txt(7,19,'Real amplitude',S,14,540,'start');
 ['H₁','H₂','1','2','3','4','L₁','L₂','R₁','R₂','0'].forEach((l,j)=>{
    let y=37+26*j,a=psi[j];s+=txt(23,y+13,l,S,15)+rect(50,y,376,17,P,2)+rect(241+Math.min(0,235*a),y,Math.abs(235*a),17,a<0?R:G,2)+txt(498,y+13,a===0?'0':a.toFixed(3),I,14,550,'end')
 });
 s+=line(241,32,241,317,S,1)+txt(241,337,'0',S,14);
 draw('amps',344,s);
 wr('length','   '+len+' calls');wr('bit','Required bit '+(signed<0?1:0));
 wr('expect','Expectation '+signed.toFixed(6)+'  ·  Correct '+(50*(1+Math.abs(signed))).toFixed(4)+'%');
 wr('vector',cases[i].preparations[init].map((x,j)=>x==='0'?'0':odd(mask[j])?x.startsWith('-')?x.slice(1):'-'+x:x).join(', '));
}
cases.forEach(({edge},j)=>{let b=document.createElement('button');b.textContent=edge;b.onclick=()=>{word^=1<<j;len++;operate()};$('calls').append(b);$('chosen').add(new Option(edge))});
$('clear').onclick=reset;$('init').onchange=reset;$('chosen').onchange=reset;reset();
function matrix(){
 let mode=$('mode').selectedIndex, s='',list=[];
 ['L₁','L₂','R₁','R₂','0'].forEach((x,i)=>s+=txt(110+83*i,28,x));
 mat.forEach((row,i)=>{
  let f=[];s+=txt(40,69+i*49,['H₁','H₂','1','2','3','4'][i]);
  row.forEach((v,j)=>{
   let x=110+83*j,y=64+49*i,req=i<2||(j<4&&((i<4)===(j<2)));
   if((mode===2&&!req)||(mode===1&&j===4&&i>1))v=0;
   if(req)s+=rect(x-40,y-23,80,46,I,5);
   s+=rect(x-38,y-21,76,42,v===0?P:v>0?G:R,4)+txt(x,y+5,v===0?'0':v.toFixed(3),v===0?S:W,15,590);f.push(v===0?'0':data.seven.K[i][j]);
  });list.push(f.join('   '));
 });
 draw('heat',347,s);wr('entries',list.join('\n'));
 let values=data.spectra[mode];
 s=txt(8,22,'Eigenvalues of KᵀK',S,15,540,'start');
 values.forEach((v,i)=>{let y=51+39*i;s+=txt(23,y+16,i+1,S,15)+rect(46,y,331,22)+rect(46,y,242*v,22,v>1+1e-8?R:G)+txt(482,y+16,v.toFixed(5),I,15,580,'end')});
 s+=line(288,33,288,231,I,1.5,'5 3')+txt(288,253,'Maximum allowed · 1',S,14);draw('spectrum',268,s);
 $('accepted').className='note'+(mode?' hot':'');
 wr('accepted',['Accepted · KᵀK = I₅ exactly.','Rejected · norm slack has a principal minor of −45/392.','Rejected · a unit vector gains 3/14 in squared norm.'][mode]);
 wr('why',mode?'Every requested block is unchanged. The modified matrix cannot be used in the proposed measurement.':'The full Hermitian readout has five +1 eigenvalues, five −1 eigenvalues and one zero. All eleven dimensions are charged.');
}
$('mode').onchange=matrix;matrix();
function boundary(){
 let r=+$('r').value,g=+$('ratio').value,m=g/100,h=(1+Math.sqrt(1-m*m))/2,theta=Math.asin(m)/2,c=Math.cos(theta),s=Math.sin(theta);
 wr('rr',r);wr('rt',m.toFixed(2));
 let a=line(33,152,467,152)+line(250,20,250,284)+pt(250,152,'none',122,L);
 for(let [v,u,color,name] of [[c,-s,G,'L'],[-s,c,B,'R']]){
   let x=250+122*v,y=152-122*u;a+=line(250,152,x,y,color,4)+pt(x,y,color,6)+txt(x+18*v,y-18*u+4,name,color,16,650)
 }
 a+=txt(12,22,'Scaled to unit length',S,14,550,'start')+txt(250,305,'Inner product  −'+m.toFixed(2),S);
 draw('resid',322,a);
 let X=x=>41+433*x,Y=y=>240-196*y;
 a=txt(12,19,'Capture / q',S,14,600,'start')+txt(476,19,'Demand',R,14,670,'end')+txt(395,19,'Capacity',G,14,670,'end');
 for(let u of [0,.25,.5,.75,1])a+=line(41,Y(u),474,Y(u))+txt(28,Y(u)+4,u,S,13)+txt(X(u),261,u,S,13);
 a+=curve(Array.from({length:241},(_,i)=>[X(i/240),Y((1+Math.sqrt(1-(i/240)**2))/2)]),G)+line(X(0),Y(0),X(1),Y(1),R,3)+line(X(m),Y(1),X(m),Y(0),S,1.4,'3 3')+pt(X(m),Y(m),R,6)+pt(X(m),Y(h),G,4)+txt(250,287,'Overlap t / q',S);
 draw('crossing',299,a);$('verdict').className='note'+(g>80?' hot':'');
 wr('verdict',(g<=80?'Feasible':'Impossible')+' · '+(3*r-2)+' cases, '+(6*r-7)+' dimensions. Boundary squared bias '+(5*r-6)+'/'+(5*r-1)+'. Available '+h.toFixed(4)+' against '+m.toFixed(4)+'.')
}
$('r').oninput=boundary;$('ratio').oninput=boundary;
$('equal').onclick=()=>{$('ratio').value=80;boundary()};$('saturate').onclick=()=>{$('ratio').value=100;boundary()};boundary();
