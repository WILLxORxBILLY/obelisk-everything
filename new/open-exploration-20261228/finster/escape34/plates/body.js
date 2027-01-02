const b=4-168/(24+14.5*m.sqrt(6)),a=84/53;
function graph(xi,title,l,h,low,high,nd,nx,units){
 const x=v=>xi+65+(v-l)*325/(h-l),y=v=>391-(v-low)*285/(high-low);
 text(xi+24,73,title,18,W,'left','bold');
 for(let j of r(5)){const w=low+j*(high-low)/4;line([x(l),y(w)],[x(h),y(w)]);text(x(l)-9,y(w)+5,f(w,nd),15,G,'right')}
 for(let j of r(5)){const w=l+j*(h-l)/4;text(x(w),416,f(w,nx),14,G,'center')}
 text(xi+224,451,units,15,W,'center');return [x,y]
}
function key(x,y,txt,col){line([x,y],[x+16,y],col,3);text(x+23,y+5,txt,14,col)}
if(ix===0){
 const z=t/100,g=x=>4*x-(168*x*x+48*x+40)/(24*(1+x)+14.5*m.sqrt(6*(1+x)**2-8*x)),u=x=>a+b*(x-1),w=x=>(g(x)-a)/(x-1);
 let [x,y]=graph(0,"Cubic slack and the new payment",1,8,0,12,0,2,"Squared radius");
 curve(i=>[x(i),y(g(i))],1,8,T);curve(i=>[x(i),y(u(i))],1,8,O);
 key(65,91,'Available',T);key(190,91,'Recovered',O);
 line([x(z),107],[x(z),391],G,1,[4,4]);dot([x(z),y(g(z))],6,T);dot([x(z),y(u(z))],6,O);
 const [X,Y]=graph(430,"Secant slope above the intercept",0,4,1.14,1.62,2,0,"log₁₀ of squared radius");
 curve(i=>[X(i),Y(w(10**i))],.00001,4,T);line([X(0),Y(b)],[X(4),Y(b)],O,2,[6,5]);text(810,Y(b)-10,'Sharp limit '+f(b,6),15,O,'right');if(z>1)dot([X(m.log10(z)),Y(w(z))],6,T);
 $('output').textContent=f(z,2);
 stats([['Cubic slack',f(g(z),6)],['Recovered',f(u(z),6)],['Difference',f(g(z)-u(z)+1e-12,6)],['Limiting slope',f(b,8)]])
}else if(ix===1){
 const N=m.floor(10**(t/10)),n=m.log10(N);const factor=q=>m.min(m.log10(2.72)-q,q>=m.log10(1854)?m.log10(2080)-1.25*q:100)+m.log10(188800/7);
 const k=m.min(9,m.floor(10*n/14));
 text(24,73,'Minimum slack per determinant slab',17,W,'left','bold');
 for(let j of r(10)){
  const [l,h,count,d]=D.cells[j],y=112+j*31;
  text(91,y+4,f(l,1)+' – '+f(h,1),14,G,'right');rect(101,y-10,1.2*count,14,j===5?O:T);text(400,y+3,d.toExponential(2),14,j===5?O:W,'right')
 }
 text(102,451,'Width in cells',15,G);text(400,451,'Slack',15,G,'right');
 let [X,Y]=graph(430,'log₁₀ of the relative error bound',0,14,-12,6,1,1,"log₁₀ of the tail size");
 curve(i=>[X(i),Y(factor(i))],0,14,P);line([X(n),108],[X(n),392],G,1,[4,4]);dot([X(n),Y(factor(n))],7,O);line([X(0),Y(0)],[X(14),Y(0)],G,1,[4,4]);
 $('output').textContent=f(t/10,1);
 stats([['Tail sites',N.toLocaleString('en-US')],['Relative bound', (10**factor(m.log10(N))).toExponential(3)],['Core cutoff','1 / 20'],['Closed cells','922 / 922']])
}else{
 let [z,cross,iid,y0]=D.demo[t];$('output').textContent=f(z,4);
 const loc=s=>{const amp=s.reduce((a,b)=>a+b)==1?z:1;return tr([(s[0]+.46*s[3]-.23*s[4])*amp,(s[1]-.34*s[3]+.47*s[4])*amp,(s[2]+.5*s[3]+.26*s[4])*amp],71,214,255)};
 const p=D.signs.map(loc);
 text(24,69,'Rotated five-sign projection',17,W,'left','bold');
 for(let i of r(16))for(let j of r(i))if(D.signs[i].filter((v,k)=>D.signs[j][k]!==v).length===2)line(p[i],p[j],j===0?'#488a94':'#364767',j===0?1.9:1);
 for(let i of r(16).sort((a,b)=>p[a][2]-p[b][2]))dot(p[i],i?9:14,i?(D.signs[i].reduce((a,b)=>a+b)==1?T:P):O)
 key(28,453,'Pole',O);key(121,453,'Ten raised radii',T);key(274,453,'Five fixed',P);
 const X=i=>497+328*i/300,Y=v=>210-(v-.94)*6500,A=v=>390-(v-1.28)*640;
 text(466,72,'Price against the aligned probe',17,W,'left','bold');text(466,288,'Price of independent draws',17,W,'left','bold');
 for(let v of [.934,.94,.946,.952,.958]){line([497,Y(v)],[825,Y(v)],v===.94?O:L);text(486,Y(v)+5,f(v,3),14,G,'right')}
 for(let v of [1.28,1.32,1.36,1.40]){line([497,A(v)],[825,A(v)]);text(486,A(v)+5,f(v,2),14,G,'right')}
 for(let i=1;i<=300;i++){line([X(i-1),Y(D.demo[i-1][1])],[X(i),Y(D.demo[i][1])],T,2.5);line([X(i-1),A(D.demo[i-1][2])],[X(i),A(D.demo[i][2])],P,2.5)}
 for(let i=0;i<=300;i+=75)text(X(i),418,f(1+i/1e4,4),14,G,'center');text(661,453,'Radius ratio',15,W,'center')
 line([X(210),98],[X(210),268],O,1.5,[4,3]);line([X(t),99],[X(t),267],G,1);line([X(t),302],[X(t),391],G,1);
 dot([X(t),Y(cross)],6,T);dot([X(t),A(iid)],6,P);
 stats([['Probe radius',f(y0,6)],['Cross price',f(cross,8)],['Actual iid price',f(iid,8)],['Target','0.94000000']])
}
