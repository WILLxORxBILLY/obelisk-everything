if(ix===2){
 const v=D.b[t],z=(w,u,d)=>tr([(w-.5)*1.58,(u-.125)*6,1.4*d],157,331,260)
 let axes=[[1,0,-.42],[0,.25,-.42],[0,0,.6]],o=z(0,0,-.42);
 for(let i=0;i<5;i++)for(let j=0;j<2;j++)line(z(j?0:i/4,j?i/16:0,-.42),z(j?1:i/4,j?i/16:.25,-.42),'#245361')
 axes.forEach((p,i)=>{let l=z(...p);line(o,l,G,1.4);text(m.max(17,m.min(l[0],620)),m.max(57,m.min(l[1]+15,445)),['w','m','d'][i],18,P,'center')});
 let pts=D.b.map((v,i)=>[...z((v[0]+v[1])/2048,(v[2]+v[3])/2048,(v[4]+v[5])/2048),i]);
 for(let [x,y,b,i] of pts.slice().sort((a,b)=>a[2]-b[2])){c.globalAlpha=.73+.2*b;dot([x,y],4.9+1.5*b,D.b[i][6]?O:T);c.globalAlpha=1}
 let [x,y]=pts[t];c.beginPath();c.arc(x,y,11,0,7);c.strokeStyle=W;c.lineWidth=2;c.stroke();
 text(646,88,'BOX   '+t,19,W);text(646,116,v[6]?'Charged self-pair':'Certified self-pair',16,v[6]?O:T);
 for(let i=0;i<3;i++){let a=174+62*i;text(646,a,['TRACE    w','PRODUCT    m','SPLIT    d'][i],13,G);text(646,a+25,v[2*i]+'   to   '+v[2*i+1],20,W)}
 for(let j=0;j<2;j++){dot([660,383+37*j],6,j?O:T);text(678,389+37*j,j?'220 with loops':'514 loop-free',15,W)}
 stats([['Label',t],['Charged partners',v[7]],['Largest debit',f(v[8]/2**32,5)],['At κ = 3/25','All pairs pass']])
}
if(ix===3){
 for(let j=0;j<2;j++){
  let x=34+428*j,y=84,M=j?D.graph:D.work
  text(x+184,66,j?'23 / 200     ·     charged pairs':'3 / 25     ·     log tree size',18,j?O:T,'center')
  for(let u=0;u<184;u++)for(let v=0;v<184;v++){
   let h=M[u][v]/100;
   rect(x+u*2,y+v*2,2,2,j?(h?'rgb('+[165+90*h,105+93*h,70+40*h]+')':'#17444b'):'rgb('+[10+101*h,47+200*h,65+154*h]+')')
  }
  let p=t/2;line([x+p,y],[x+p,y+368],W,1,[4,3]);line([x,y+p],[x+368,y+p],W,1,[4,3]);
  for(let i of [0,250,500,733])text(x+3+i/2,473,i,13,G,'center');
 }
 stats([['At 3/25', '269,745 / 269,745'],['At 23/200','264,074 direct'],['Charged', '5,671'],['Row '+t,D.b[t][7]+' charges']])
}
function plot(a,b,lo,hi,xt,yt,curves,k,label){
 const X=z=>99+(z-a)*700/(b-a),Y=z=>417-(z-lo)*322/(hi-lo);
 for(let y of yt){line([99,Y(y)],[799,Y(y)],y===0?W:L,y===0?1.7:1);text(85,Y(y)+5,y,15,G,'right')}
 for(let x of xt){text(X(x),442,x,15,G,'center');line([X(x),417],[X(x),422],G)}
 line([X(k),87],[X(k),417],G,1,[3,3]);text(444,476,label,16,G,'center')
 curves.forEach(([u,col,t],i)=>{
  let p=u.map((y,x)=>[X(x+a),Y(y)]);p.slice(1).forEach((v,h)=>line(p[h],v,col,2.8));if(p.length<30)p.forEach(v=>dot(v,4.6,col));dot(p[k-a],7,col);line([101+321*i,63],[128+321*i,63],col,3);text(139+321*i,68,t,16,col)
 })
}
if(ix===4){
 let v=D.r[t-1],proj=x=>.008-.58*(1-(1-x[0])**2);
 plot(1,70,-.035,.01,[1,10,20,30,40,50,60,70],[.01,0,-.01,-.02,-.03],[[D.r.map(x=>x[2]/4),T,'Positive contractions'],[D.r.map(proj),O,'Rank-four projections']],t,'Weight d   ×   1,000');
 stats([['Tail outside four',f(v[0],5)],['Projection',f(proj(v),6)],['Contraction',f(v[2]/4,6)],['Actual L',f(v[4],6)]])
}
if(ix===5){
 let a=1/36,b=7/222,z=7/172,top=[0,.13,.09,.065,.05][t],X=x=>77+708*x/top;
 for(let j=0;j<=5;j++){let x=77+j*708/5;line([x,99],[x,414],L);text(x,439,f(top*j/5,3),15,G,'center')}
 let bar=(l,h,y,col)=>{rect(X(l),y,X(m.min(h,top))-X(l),35,col);line([X(l),y-5],[X(l),y+40],col,2);if(h<=top){line([X(h),y-5],[X(h),y+40],W,2);dot([X(h),y+17],5,B)}};
 text(77,82,'Constrained improvement   σ',19,T);bar(a,b,108,T);text(X(a)-8,165,'1/36',16,T,'right');text(X(b)+6,165,'7/222',16,T)
 text(77,251,'First global supporting price   λ',19,O);bar(z,.12,277,O);text(X(z),345,'7/172',16,O,'center');if(top>=.12)text(X(.12),345,'3/25',16,O,'center')
 line([X(b),186],[X(z),186],W,2);line([X(b),179],[X(b),194],W,2);line([X(z),179],[X(z),194],W,2);text(X(z)+15,191,'gap > 0.00916',16,W);
 text(427,472,'Slope magnitude    ·    physical S per unit of T',16,G,'center')
 stats([['Right slope','−σ'],['Dual slope','−λ'],['λ − σ  >','175 / 19,092'],['Word budget','9 / 80']])
}
if(ix===6){
 let v=D.cost[t-15];plot(15,32,-54,-20,[15,18,21,24,27,30,32],[-20,-30,-40,-50],[0,1].map(i=>[D.cost.map(x=>m.log10(x[i])),i?P:T,i?'D    /   log₁₀ excess':'W    /   log₁₀ excess']),t,'Number of fresh records for one draw');
 stats([['W excess',v[0].toExponential(3)],['D excess',v[1].toExponential(3)],['Mean requests',f(v[2],3)],['Mean changes',f(v[3],3)]])
}
if(ix===7){
 let v=D.s[t-2];plot(2,16,0,1.04,[2,4,6,8,10,12,14,16],[0,.25,.5,.75,1],[0,1].map(i=>[D.s.map(x=>x[i]),i?P:T,i?'Excess storage':'Rate loss']),t,'Power j    ·    perturbation = 2⁻ʲ');
 stats([['Perturbation','1 / '+2**t],['Rate fraction',f(v[0],7)],['Storage fraction',f(v[1],7)],['Fresh price gap','0']])
}
