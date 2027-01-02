const u=1/(1+m.sqrt(47/7)), b=1-2*u;
if(ix===0){
 const s=t===278?u:t/1000,d=.03+(.8+.11/u)*s;
 const g=(z,v)=>.14*(1-z)**2+m.max(0,(z+v)**2-(1-z)**2)-.94*z*z;
 let [X,Y]=graph(0,"Excess against inner product w",-.25,1,-1,3,1,2,"w   ·   traceless inner product");
 line([X(-.25),Y(0)],[X(1),Y(0)],G);line([X(b),Y(-1)],[X(b),Y(3)],G,1,[4,4]);
 curve(v=>[X(v),Y(g(s,v))],-.25,1,T);curve(v=>[X(v),Y(d*(v-b))],-.25,1,O);
 dot([X(b),Y(0)],7,O);dot([X(b),Y(g(s,b))],5,T);
 key(63,91,"Actual",T);key(196,91,"All spectra",O);
 let [x,y]=graph(430,"Holding w at the sharp threshold",0,1,0,1.2,1,2,"s   ·   squared trace parameter");
 curve(z=>[x(z),y(g(z,b))],0,1,T);
 line([x(s),107],[x(s),391],G,1,[4,4]);dot([x(s),y(g(s,b))],7,T);
 dot([x(u),y(0)],4,O);text(x(u)-10,y(0)-45,"Contact",14,O,"right");
 $('output').textContent=f(s,5);
 stats([['Threshold b',f(b,7)],['Contact s',f(u,7)],['Excess at b',f(m.max(0,g(s,b)),7)],['Equal iid excess',f((g(s,1)+g(s,b))/2,7)]])
}else{
 let [x,y]=graph(0,"Reciprocal of one guaranteed share",0,2,600,1080,0,1,"x   ·   squared splitting");
 line([x(0),y(1028)],[x(2),y(1028)],O,2,[5,4]);
 text(393,93,"Strict ceiling   1,028",15,O,'right');
 for(let i=1;i<=400;i++)if(i!==129)line([x(D[i-1][0]),y(D[i-1][2])],[x(D[i][0]),y(D[i][2])],T,3);
 let [z,q,h]=D[t];line([x(z),106],[x(z),391],G,1,[4,4]);dot([x(z),y(h)],7,T);
 text(465,73,'The nineteen-row witness',18,W,'left','bold');
 text(465,113,'Each number is a mass in units of 1/600.',15,G);
 for(let j of r(20)){
 let a=464+76*(j%5),v=145+60*m.floor(j/5);
 rect(a,v,68,50,j===19?O:'#22545e');text(a+34,v+31,j===19?'239':'19',20,j===19?B:W,'center','bold')
 }
 key(477,417,"Zero row",T);key(617,417,"Positive row",O);
 text(465,455,'Independent excess   11/581 minimum on this carrier',14,W);
 $('output').textContent=f(z,3);
 stats([['Lower share',f(q,8)],['Reciprocal',f(h,3)],['Universal count','≤ 1,027'],['Balanced count','≤ 923']])
}
