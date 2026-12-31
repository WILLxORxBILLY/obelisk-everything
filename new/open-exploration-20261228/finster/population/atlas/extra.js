// Display approximations. The local reports supply the exact ledgers.
const poly15=(pts,c)=>'<polygon fill="'+c+'" points="'+pts.map(q=>q.join(',')).join(' ')+'"/>',
 plot15=(X,Y,pts,c)=>poly15(pts.map(([a,b])=>[X(a),Y(b)]),c);
function door15(){
 main.innerHTML=head('93   /   A finite criterion for uniqueness','Separate the known zeros before estimating the rest',
 'Each normalized matrix has squared eigenvalues summing to four. Plot its smaller positive magnitude a against its larger negative magnitude b, padding with zeros. All orientations are allowed. Both sign tests remain open.')+
 box(title13('left15','The complete spectral projection',0,label11('mass1512','Residual mass × 20',20,9)),
 title13('right15','Only residual pairs need a correction',0,label11('order1512','log₁₀ order n',12,6)))+
 note('Test A covers green using at most 1,010,000 points. Test B keeps one amber probe with a nonpositive row. Both W and D charge every such probe at least 1/7,000,000 in compact units. The graph shows approximation errors, not a lower bound on the marked minimum.');
 wire('mass1512 order1512',()=>{
 let m=k12('mass15'),j=k12('order15'),q=data15.bounds[21*j+m],X=b=>58+473*b/1.8,Y=a=>274-250*a/1.5;
 function right(a){return Math.min(Math.sqrt(Math.max(0,4-2*a*a)),(a+Math.sqrt(8-3*a*a))/2)}
 let a=range(501).map(i=>Math.SQRT2*i/500),g=range(401).map(i=>.5+(Math.SQRT2-.5)*i/400);
 let s=plot15(X,Y,[[0,0],...a.map(y=>[right(y),y])],'#f7d69a')+plot15(X,Y,[[0,.5],...g.map(y=>[Math.min(y/4,right(y)),y])],'#86cbb5');
 s+=xy13(X,Y,[0,.3,.6,.9,1.2,1.5,1.8],[0,.5,1,1.5],'Larger negative magnitude b    ·    vertical axis a')+line(X(.125),Y(.5),X(.348),Y(1.392),G,1.6);
 s+=tx(X(.8),Y(.77),'Residual probe',N)+tx(X(1.48),Y(1.12),'Infeasible',gray)+tx(X(.138),Y(.89),'A',N);
 for(let [r,name,c,dh] of [[2,'W',N,30],[2.5,'D',V,58]]){
  let x=X((Math.sqrt(r)-1)/Math.sqrt(1+r)),y=Y((1+Math.sqrt(r))/Math.sqrt(1+r));
  s+=pt(x,y,7,'white')+pt(x,y,5,c)+line(x,y+5,x+(name==='W'?-dh+5:dh-5),y+dh,c,1.2)+tx(x+(name==='W'?-dh-6:dh),y+dh+5,name,c,'start',15)}
 read12('left15',tags12([[G,'A · exact compression'],[A,'B · marked region'],[gray,'Outside']])+svg(331,s)+stats([['A condition','a ≥ ½'],['Also required','a ≥ 4b'],['Residual p',fmt(m/20,2)]]));
 X=j=>58+473*j/12;Y=t=>274-(t+15)*250/16;
 s=xy13(X,Y,[0,2,4,6,8,10,12],[-15,-11,-7,-3,1],'log₁₀ n     ·     vertical axis log₁₀ of error budget');
 for(let [h,c] of [[20,A],[m,G]])if(h>0){
  let pts=range(13).map(i=>[X(i),Y(Math.log10(data15.bounds[21*i+h][3]))]);
  s+=path(pts,c,3)+pt(...pts[j],5,c)}
 if(!m)s+=tx(285,60,'Zero residual mass · exact',G);
 read12('right15',tags12([[A,'All residual'],[G,'Selected mass'],[N,'2.72 p² / n']])+svg(331,s)+stats([['Order','10^'+j],['Correction',q[3].toExponential(2)],['Minimum','Open']]));
 });
}
function price15(){
 main.innerHTML=head('92   /   The split demicube experiment','One product polynomial recovers the missing price',
 'The same sixteen split shapes defeated two separate estimates. Repeated squaring retains their joint interactions. At depth six even the least favorable weights exceed the crossing. The proof uses directed intervals.')+
 box(title13('bound15','Certified prices at uniform weights',0,label11('depth1512','Depth minus 3',7,3)),
 title13('mode15','All fifteen weight directions',0,'<small>Nonconstant Walsh modes, sorted by sign index</small>'))+
 note('The left plot expands to include the selected depth. The independent reference price comes from the original quartics. On the right, the least scaled eigenvalue multiplies the squared distance from uniform weights. This experiment alone does not decide the global minimum.');
 wire('depth1512',()=>{
 let i=k12('depth15'),r=data15.prices[i],lo=Math.min(.929,r[4]-.002),hi=Math.max(.966,r[5]+.002),X=x=>58+473*(x-lo)/(hi-lo);
 let a=[[r[6],'Conditional hinge',A],[r[7],'With self payment',red13],[.95515651288973,'Joint reference',N],[r[4],'Lower at m = '+r[0],G],[r[5],'Upper at m = '+r[0],V]];
 let s=line(X(.94),16,X(.94),274,red13,1.5)+tx(X(.94),12,'.94',red13);
 a.forEach(([v,l,c],j)=>{let y=50+j*51;s+=line(58,y,531,y,'#d8e3e4',1)+pt(X(v),y,6,c)+tx(58,y-10,l,N,'start',14)+tx(530,y-10,fmt(v,8),c,'end',14)});
 s+=line(X(r[4]),203,X(r[5]),254,G,1)+tx(283,311,'Normalized price L    ·    threshold in red',N);
 read12('bound15',tags12([[G,'Lower bound'],[V,'Upper bound'],[N,'Independent check']])+svg(331,s)+stats([['Depth',r[0]],['Root power',r[1]],['Floor − .94',fmt(r[4]-.94,6)]]));
 let v=data15.modes.filter(x=>x[0]==r[0]).slice(1).map(u=>u[2]*(1-34/4**r[0])),mn=Math.min(...v),mx=Math.max(...v),b=mn-.1,Y=y=>274-245*(y-b)/(mx-b+.02);
 s='';
 for(let y of [b,(b+mx)/2,mx])s+=line(58,Y(y),531,Y(y),'#d8e3e4')+tx(52,Y(y)+5,fmt(y,3),gray,'end',12);
 v.forEach((x,j)=>{let a=74+31.5*j,c=x===mn?A:G;s+=line(a,274,a,Y(x),c,3)+pt(a,Y(x),5,c)+tx(a,295,j+1,gray,'middle',12)});
 s+=tx(298,322,'Mode index    ·    vertical axis scaled eigenvalue',N);
 read12('mode15',tags12([[G,'Scaled lower values'],[A,'Smallest']])+svg(331,s)+stats([['Least',fmt(r[8],6)],['Positive','15 / 15'],['All weights',r[4]>.94?'Excluded':'Open here']]));
 });
}

function cube15(){
 main.innerHTML=head('90    /    Exact domain certificate','A strict saving would fit a bounded equal-weight list',
 'For any stationary candidate below .94, the expected diagonal price is below 168. Each rectangle proves the diagonal inequality or excludes that cell by the determinant constraint. This covers the entire relaxed spectral cube.')+
 box(title13('cut15','Slice the 350 certified cells',0,label11('height1512','Determinant charge z × 100',100,32)),
 title13('count15','Upper bound on the first failure',0,label11('save1512','Saving exponent minus 1',11,2)))+
 note('Here x = 1/R, y = p²/(1+R)² for the positive split p, and z = 7G√det X / 47 with G the population mean of √det X. The other split costs least at zero in this estimate. The ceiling on the right is sufficient for detecting the selected saving. It is not a computed optimizer.');
 wire('height1512 save1512',()=>{
 let z=k12('height15')/100,j=k12('save15'),D=data15.bud,r=D[j],X=x=>58+473*x,Y=y=>274-250*y;
 let data=data15.boxes.filter(v=>v[4]<=z&&(v[5]>z||z===1&&v[5]===1)),s='',p=data.filter(v=>v[6]==='p'),weak=p.reduce((a,b)=>a[7]<b[7]?a:b);
 for(let [x,X1,y,Y1,l,h,t]of data)s+=rect11(X(x),Y(Y1),473*(X1-x),250*(Y1-y),'#fafcfb')+rect11(X(x)+.45,Y(Y1)+.45,473*(X1-x)-.9,250*(Y1-y)-.9,t==='p'?'#64b6a2':'#d8c9a6');
 s+=xy13(X,Y,[0,.2,.4,.6,.8,1],[0,.25,.5,.75,1],'Inverse radius x    ·    vertical axis squared split fraction y');
 s+=pt(X((weak[0]+weak[1])/2),Y((weak[2]+weak[3])/2),5,N);
 read12('cut15',tags12([[G,'Price'],[A,'Infeasible'],[N,'Smallest P floor']])+svg(331,s)+stats([['Slice',fmt(z,2)],['Price cells',p.length+' / '+data.length],['Min P floor',weak[7].toPrecision(4)]]));
 X=x=>58+473*(x-1)/11;Y=y=>274-250*y/15;
 s=xy13(X,Y,[1,3,5,7,9,11,12],[0,3,6,9,12,15],'Saving exponent k    ·    vertical axis log₁₀ of ceiling');
 for(let [col,c] of [[1,G],[3,V]]){
 let pts=D.map((u,i)=>[X(i+1),Y(Math.log10(u[col]))]);
 s+=path(pts,c,2.6)+pt(...pts[j],5,c)}
 s+=line(X(j+1),24,X(j+1),274,N,1);
 read12('count15',tags12([[G,'Denominator'],[V,'Radius']])+svg(331,s)+stats([['Saving','10^−'+(j+1)],['List cap',j<7?r[1]:r[1].toExponential(2)],['Radius <',r[3]]]));
 });
}
function lift15(){
 main.innerHTML=head('89    /    An impossible low price','Six labels can agree while seven contradict each other',
 'Prescribe the same balanced spectrum at each label and a cosine of −1/5 between distinct labels. Every six fit a simplex. At eleven the price and cofactor tests predict a saving, but no actual matrix population has this table.')+
 box(title13('gram15','The centered Gram test',0,label11('size1512','Labels minus 1',16,10)),
 title13('phantom15','Why the apparent saving fails',0,'<small>Every pair is admissible even in the red region</small>'))+
 note('The centered Gram has a negative direction from seven labels onward. General signed polynomial tables need at most 363 labels per compatibility test for invertible shapes, or 517 at arbitrary rank. Those upper bounds concern realization, not the size needed to minimize price.');
 wire('size1512',()=>{
 let j=k12('size15'),r=data15.table[j],n=r[0],s='',u=252/n;
 for(let a=0;a<n;a++)for(let b=0;b<n;b++)s+=rect11(36+u*a,28+u*b,u-.8,u-.8,a===b?G:'#e3b4a2');
 for(let [i,y] of [[0,'1 + (n−1)(−1/5)'],[1,'Eigenvalue on constants'],[2,fmt(r[1],2)],[3,r[4]?'Simplex exists':'Impossible Gram']])s+=tx(421,87+i*42,y,i>1?(r[4]?G:red13):N,'middle',i===2?26:15);
 s+=tx(160,309,n+' × '+n+' prescribed entries',gray);
 read12('gram15',tags12([[G,'Unit diagonal'],[red13,'Cosine −.20']])+svg(331,s)+stats([['Labels',n],['Excess mode',fmt(r[3],2)],['Joint fit',r[4]?'Yes':'No']]));
 let X=x=>58+473*(x-1)/16,Y=y=>274-(y-.5)*250/1.5;
 s=rect11(X(6.5),24,531-X(6.5),250,'#f9e7df')+xy13(X,Y,[1,4,7,10,13,16],[.5,1,1.5,2],'Label count    ·    vertical axis proposed price L');
 s+=line(58,Y(.94),531,Y(.94),N,1.6)+tx(68,Y(.94)-7,'.94',N,'start');
 for(let [a,b,l,e,t]of data15.table){
 let y=Y(Math.min(l,2));if(a===n)s+=pt(X(a),y,10,N)+pt(X(a),y,8,'white');
 s+=pt(X(a),y,5,t?G:red13)}
 s+=tx(X(12),64,'No joint population',red13);
 read12('phantom15',tags12([[G,'Actual'],[red13,'Fictitious'],[gray,'Clipped above 2']])+svg(331,s)+stats([['Price',fmt(r[2],5)],['Saving sign',n>10?'Positive':n===10?'Zero':'Negative'],['Actual defeat','None']]));
 });
}
function shared15(){
 main.innerHTML=head('91   /   Matched prefix experiment','A common assignment cannot buy both prefix minima',
 'Give four tags weights 3, 1, 3, 7 and assign each one of three spokes. A repeated mark costs the product of the two weights. The same assignment must price both the first three calls and all four.')+
 box(title13('tags15','All 81 assignments',0,label11('assign1512','Index',80,5)),
 title13('blend15','Trade one prefix for the other',0,label11('mix1512','Weight on 0012 (%)',100,55)))+
 note('A single mixture of 0121 and 0012 attains the full efficient edge. Randomly permuting mark names preserves uniform one-call laws. Prices use independent calls given the assignment. Pooling first changes the experiment. No rule for executing the calls follows.');
 wire('assign1512 mix1512',()=>{
 let r=data15.assign[k12('assign15')],p=k12('mix15')/100,X=x=>58+473*x/16,Y=y=>274-250*y/66;
 let s=xy13(X,Y,[0,3,6,9,12,15],[0,16,32,48,64],'First-three collision cost H₃    ·    vertical axis H₄');
 for(let v of data15.assign)s+=pt(X(v[2]),Y(v[3]),5,v[1]?G:gray);
 s+=line(X(0),Y(7),X(3),Y(3),G,3)+pt(X(0),Y(3),4,red13)+pt(X(r[2]),Y(r[3]),8,N)+pt(X(r[2]),Y(r[3]),4,'white');
 read12('tags15',tags12([[G,'Injective per symbol'],[gray,'Other'],[N,'Selected']])+svg(331,s)+stats([['Assignment',r[0]],['Prefix cost',r[2]],['Full cost',r[3]]]));
 X=x=>68+440*x/3.25;Y=y=>274-250*(y-2)/6;
 s=xy13(X,Y,[0,.75,1.5,2.25,3],[2,3,4,5,6,7,8],'Expected H₃    ·    vertical axis expected H₄');
 s+=line(X(0),Y(7),X(3),Y(3),G,3)+line(X(0),Y(3),X(3),Y(3),red13,1,'5 5')+pt(X(0),Y(3),5,red13)+tx(83,Y(3)+19,'Separate minima',red13,'start')+pt(X(0),Y(7),5,G)+pt(X(3),Y(3),5,G)+tx(X(0)+6,Y(7)-12,'0121',N,'start')+tx(X(3),Y(3)-12,'0012',N);
 s+=pt(X(3*p),Y(7-4*p),7,N)+tx(338,82,'4 E H₃ + 3 E H₄ = 21',N);
 read12('blend15',tags12([[G,'Efficient edge'],[red13,'Incompatible'],[N,'Retained mix']])+svg(331,s)+stats([['Mix',fmt(p,2)],['Price L₃',fmt(.14+4*(19+6*p)/49,5)],['Price L₄',fmt(.14+4*(82-8*p)/196,5)]]));
 });
}

function one15(){
 main.innerHTML=head('94   /   A finite alternative with one probe','An average can pass while the marked row fails',
 'Give a pure shape mass 2 × 10⁻¹⁰²⁸ and leave the balance on W. The population passes a mean spectral test and strict positivity on zero-sum changes of weights. Its true excess is positive, yet the unmarked test can report a negative bound.')+
 box(title13('scale15','How long the mean test can mislead',0,label11('power1512','log₁₀ n in steps of 10',110,91)),
 title13('row15','Price against the same pure shape',0,'<small>Compact excess on the ten W contacts</small>'))+
 note('At any order, one additional probe must have at least the largest spectral defect in the population and a nonpositive mean row. Every qualifying probe is repelled here. The blue ceiling uses an actual iid population. The green positive stopping condition for the full marked problem has not been proved.');
 wire('power1512',()=>{
 let j=k12('power15')*10,X=x=>58+473*x/1100,Y=y=>274-250*(y+1110)/1140;
 let s=rect11(X(0),Y(-1028),X(1028)-X(0),274-Y(-1028),'#f5dfd4')+xy13(X,Y,[0,250,500,750,1000],[-1000,-750,-500,-250,0],'log₁₀ n     ·    vertical axis log₁₀ compact excess');
 s+=line(58,Y(-1028),531,Y(-1028),N,2)+line(58,Y(.435),531,Y(-1099.565),A,2.5)+line(X(j),24,X(j),274,G,1.8)+pt(X(j),Y(.435-j),5,G);
 s+=tx(231,70,'Correction exceeds the ceiling',A)+tx(186,236,'Ceiling from order 6',N);
 read12('scale15',tags12([[A,'Uniform correction'],[N,'Excess < 10⁻¹⁰²⁸']])+svg(331,s)+stats([['Order','10^'+j],['Mean only',j<=1028?'Blocked':'Undecided'],['Marked row','Rejects']]));
 X=i=>58+473*(i-.5)/10;Y=y=>274-250*(y+.1)/1.4;
 s=xy13(X,Y,[1,2,3,4,5,6,7,8,9,10],[0,.3,.6,.9,1.2],'W contact    ·    vertical axis K(pure, contact)');
 let v=[1,-1,...range(8).map(i=>0)].map(a=>17/75*(1+Math.SQRT2*a)**2-47/600);
 v.forEach((y,i)=>{let x=X(i+1);s+=rect11(x-13,Math.min(Y(0),Y(y)),26,Math.abs(Y(y)-Y(0)),y>0?G:red13)});
 s+=line(58,Y(.239),531,Y(.239),N,1.7,'4 4')+tx(514,Y(.239)-10,'Mean +.239',N,'end');
 read12('row15',tags12([[G,'Positive'],[red13,'Negative'],[N,'Common mean']])+svg(331,s)+stats([['Pure defect','193/256'],['Negative','1 / 10'],['Schur margin','.88853']]));
 });
}
