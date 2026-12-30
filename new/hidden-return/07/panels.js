 if(mode==='echo'){
    const E=DATA.echo7[k],five=k==='five',open=k==='open'||five,n=open?5:+k,st=five?{words:E.count,points:4*E.count}:DATA.stats7[n-1];
    contract='Every start date · exact target δ = 0';
    h=open?'Any finite window can pass all its tests.':'Closing the window changes the first positive delay.';
    why='The two required copies and three cross comparisons force a hidden correlation. It can never return to its first value. '+(open?'The open witness ends before a return is required.':'The cyclic witness passes a nearby target with a small copy error.');
    if(five){
        contract='Five names · one shared sign';
        h='One sign belongs to both neighboring dates.';
        why='The destination (B, next B, next S) of one edge is the source of the next. Fourteen edges carry all five-name tests. The hidden correlation starts at 1/16.';
    }
    price=five?'3 waits tested':open?'4 waits tested':'δ = '+st.delta;
    fine=five?'Four dates from one consistent path law. No finite machine passes forever.':open?'Five dates of a longer clock. No finite machine passes forever.':'Exact mismatch probability for each copy. The final edge of a word is the only source of disagreement.';
    const X=j=>38+418*j/T,Y=z=>116-(five?1080:228)*Q(z);
    let a=rect(X(t)-9,25,18,176,'#fff0d3');
    for(let l of (five?[-.06,0,.06]:[-.3,0,.3]))a+=line(34,Y(l),462,Y(l),pale)+tag(27,Y(l)+4,l,ink,'end',11);
    for(let [v,col] of [[E.ideal,teal],[E.c,red]]){
       ticks.forEach(j=>{if(j)a+=line(X(j-1),Y(v[j-1]),X(j),Y(v[j]),col,2.5,col===red?'stroke-dasharray="5 3"':'')});
       ticks.forEach(j=>a+=circ(X(j),Y(v[j]),j===t?6:3.3,col===teal?teal:'white','stroke="'+col+'" stroke-width="2"'))
    }
    ticks.forEach(j=>a+=tag(X(j),215,j,t===j?red:ink));
    a+=tag(40,15,'●  Required by the equations',teal,'start')+tag(458,15,'○  Selected witness',red,'end');
    stage('A forced correlation','At each delay j, compare the hidden product X₀ Bⱼ. A legal read can test only a prescribed pair. This curve follows from those laws.',
       'Delay '+t+' · forced '+E.ideal[t]+' · witness '+E.c[t],
       'The horizontal axis counts waits after undo. The lower panels follow a different diagnostic on the same preparation, the event that every B so far has matched the first X.',a,225);
    head='Why can the clock never close?';theory='Denominator exponent of the forced dyadic correlation. Each positive delay adds another power of two.';
    const pow=ticks.map(j=>j?5+j:4);
    plot('diagram',[pow],[teal],160,[],T+5);
    res='Forced '+E.ideal[t]+' · denominator '+2**pow[t];
    note='A later value cannot equal 5/16. A fixed finite seed list also gives only finitely many signed sums.';
    if(five)note='Multiplying this hidden product by five restores the seven-name recurrence. No positive delay restores the initial value.';
    trace=five?'The same S appears in two consecutive equations. Incoming and outgoing masses agree at every shared triple.':'The exact local matrix couples seven names. The same first name X must answer against three residual signs at every delay.';
    machine=st.words+' words · '+st.points+' stored word and phase pairs';
    scope='This is a witness cost. '+(open?'Start each word at phase zero.':'Start uniformly on the cycle.')+' No later draw or spatial embedding is assumed.';
    bars('resources',['Words','Physical points'],[st.words,st.points],[purple,teal])
 }else if(mode==='seam'){
    let n=+k,v=DATA.seams7[k],r=route[t],p=(r+1)%n,z=DATA.stats7[n-1],s=tag(8,18,'Sign',teal,'start');
    let dx=400/n;
    for(let i of seq(n)){
       let x=64+(i+.5)*dx;
       s+=tag(x,18,'q'+i,i===r?red:ink);
       for(let j of seq(7)){
         let q=v.rows[j][i];
         if(!i)s+=tag(20,44+24*j,['X','A','B','C','S₀','S₁','S₂'][j],ink);
         s+=badge(x,42+24*j,q>0?'+':'−',i===r,q>0?'#a8dacc':'#f0ded3',dx-5)
       }
    }
    const bad=v.rows[2][r]!==v.rows[1][p],b2=v.rows[3][r]!==v.rows[2][p];
    contract='One word · weight '+v.weight;h='Check both copies on the very same word.';
    why='Every interior transition copies B into the next A and C into the next B. The displayed word was selected to fail the first comparison at the wrap.';
    price='Phase '+r+' → '+p;fine='B to A '+(bad?'fails':'passes')+' · C to B '+(b2?'fails':'passes')+'. The full preparation averages over phases and words.';
    stage('Seven simultaneous signs','Gold marks the current phase on the selected path. Green is positive. Copper is negative. Scrub until the last phase returns to zero.',
      'B to next A · '+(bad?'disagreement':'agreement'),
      'A word is a single possible prepared table. Its unreleased columns are shown for verification only. Each actual script releases two signs.',s,204);
    head='Do the three residual signs balance?';theory='2A − B + 2C must equal the sum of the three S signs at every phase.';
    const f=v.rows,u=2*f[1][r]-f[2][r]+2*f[3][r],q=f[4][r]+f[5][r]+f[6][r];
    bars('diagram',['Left magnitude','Right magnitude'],[Math.abs(u),Math.abs(q)],[purple,teal]);
    res='Signed totals · '+u+' and '+q;note='This equality comes from a zero expected square in the full local law.';
    trace='Only one transition in each n-cycle crosses the seam. Averaging over the full law gives the same discrepancy for either copy.';
    machine='Ensemble discrepancy '+z.delta;scope='The one-date example is the endpoint used to mix any smaller positive rational discrepancy.';
    bars('resources',['One boundary','Ensemble error'],[1/n,Q(z.delta)],[purple,teal],num)
 }else if(mode==='menu7'){
    const v=DATA.aligned7[k],c=Q(v.want),fail=k==='bad',a=Q(v.a),b=Q(v.b);
    contract='Two names · all delays · fair signs';h=fail?'No common pair of answer paths can agree this much.':'A mixture of fixed and flipping signs is enough.';
    why='X and Y stay put with probabilities 1/2 and 3/4. Their cross correlation must be the same at every delay. Its magnitude cannot exceed either stay probability.';
    price=fail?'Impossible':'Period ≤ 2';fine='Requested '+v.want+' · displayed '+v.k+'. '+(fail?'This repair reaches the sharp boundary.':'The witness stores two signs and two stay flags.');
    let X=x=>240+210*x,s=tag(240,18,'Cross correlation at every offset',teal);
    s+=line(30,72,450,72,pale,12)+line(X(-a),72,X(a),72,teal,12);
    for(let u of [-1,-.5,0,.5,1])s+=tag(X(u),102,u);
    s+=circ(X(c),72,9,fail?red:gold)+tag(X(c),47,v.want,fail?red:ink);
    s+=stepbar(ticks.map(j=>P.Y[j][route[j]]?'+':'−'),141);
    stage('Where both clocks can stay','The green segment is feasible. The dot marks the requested value. Below, follow X on the highlighted path.',
      'X at tick '+t+' · '+(P.Y[t][route[t]]?'+1':'−1'),
      'Common mass |k| stays fixed with the desired sign relation. The remainder uses independent fair initial signs with nested stay flags.',s,184);
    head='Which test fails first?';theory='The cross magnitude must fit both bars.';
    bars('diagram',['Stay X','Stay Y','Requested |k|'],[a,b,Math.abs(c)],[teal,purple,fail?red:teal]);
    res='Excess '+num(Math.max(0,Math.abs(c)-a));note='The mean of two consecutive X signs is zero whenever X flips. Multiply by the same Y and average.';
    trace='Each point stores both signs and the flags. One step flips the designated signs. The inverse is the same permutation.';
    machine=v.weights.length+' positive points in this witness';scope='This two-name result uses a single entrance vertex and a constant tail menu.';
    bars('resources',['Witness size','Uniform bound'],[v.weights.length,14],[teal,purple])
 }else if(mode==='clock7'){
    const m=+k[0],side=+k[1],R=DATA.clocks7.find(v=>v.m===m),j=t%m;
    let s=tag(4,18,'Phase',teal,'start'),dx=404/m;
    for(let i of seq(m)){
       let x=66+dx*(i+.5);s+=tag(x,18,i);
       R.words.forEach((w,r)=>{
          if(!i)s+=tag(15,50+35*r,r?'B':'A');
          s+=badge(x,48+35*r,w[i]>0?'+':'−',side===r&&i===route[t],w[i]>0?'#b4dcd1':'#f0ded3',dx-6)
       })
    }
    const ac=R.words.map(w=>sum(w.map((x,i)=>x*w[(i+j)%m]))/m);
    s+=tag(240,128,'Word A · '+num(ac[0])+'      Word B · '+num(ac[1]),teal);
    contract='One name · periodic public menu';h='A longer public comparison period still costs memory.';
    why='Mix two complementary words, their negatives and uniform phase. A single fair sign has zero correlation at every delay except multiples of '+m+'.';
    price='Rank '+(Math.min(t+1,m)+1);fine='The constant and the first '+m+' sign columns are mutually orthogonal. At the next column the rank stops growing.';
    stage('Cancellation between words','Gold follows the chosen word and phase. Each number below is its mean product at the selected delay.',
     'Lag '+t+' · mixed product '+num(sum(ac)/2),
     'Changing the word selector changes the displayed conditional graph. The full witness uses both words and their negatives.',s,145);
    head='Has the span closed?';theory='Rank of the complete sign columns including the constant coordinate.';
    plot('diagram',[ticks.map(q=>Math.min(q+1,m)+1)],[teal],155,[],m+1);
    res=t===m?'Flat · first column repeated':'Orthogonal columns so far · '+(t+1);note='Flatness applies to functions on whole compatible plans. Public target rank counts something else.';
    trace='Each distinct word rotation is a point after combining identical rotations. One tick rotates it by one position.';
    machine=R.profiles+' points · lower bound '+R.rank;scope='The public period grows here. The missing endpoint in the first tab uses a fixed public guard.';
    bars('resources',['Lower bound','Witness'],[R.rank,R.profiles],[purple,teal])
 }else if(mode==='ports'){
    let b=+k,m=4/b,R=DATA.ports7.find(v=>v.n===4&&v.commands===b),s='',u=route[0]*b;
    contract='Four upstream codes · one common endpoint reading';h='Identifying the undo command moves memory into the point.';
    why='Different upstream codes need distinct restored points. A single inverse cannot select among two predecessors from the same endpoint. Distinct legal return commands can.';
    price=R.points+' points';fine='Four upstream points plus '+m+' endpoint slots. The stage tag separates upstream and endpoint states.';
    const Y=i=>45+i*41,V=i=>106+(i-(m-1)/2)*41;
    s+=tag(51,17,'Upstream',teal)+tag(239,17,'Command class',teal)+tag(423,17,'Endpoint',teal);
    for(let i of seq(4)){
       let q=R.endpoint[i],hot=i===u;
       s+=line(90,Y(i),385,V(q),hot?gold:pale,hot?5:2)
    }
    for(let i of seq(4)){
       let q=R.endpoint[i],hot=i===u;
       s+=badge(51,Y(i)+3,'U'+i,hot&&t!==1,'#dceee9',78)+badge(149,Y(i)*.8+V(q)*.2+3,'g'+i%b,hot,'#ece9f3',48)
    }
    for(let i of seq(m))s+=badge(422,V(i)+3,'E'+i,t===1&&i===R.endpoint[u],'#dceee9',75);
    stage('Read the arrows in reverse','The graph lists all legal launches. Each reversed edge needs the indicated command class. The trajectory conditions on class zero.',
     'Selected · U'+u+' → E'+R.endpoint[u]+' → U'+u,
     'The diagnostic graph uses the transposition prescribed by the selected command. No log of which port was used is passed to the decoder.',s,192);
    head='How many slots must survive?';theory='The largest return class fixes the number of endpoint slots.';
    bars('diagram',['Upstream','Endpoint','Total'],[4,m,R.points],[purple,teal,red]);
    res='Endpoint capacity '+Math.ceil(Math.log2(m))+' bits';note='These counts use the declared stage tag. Extra observations can force further splits.';
    trace='Without the return, all endpoint observations agree. With it the largest class requires an injection into the endpoint slots.';
    machine=R.allowed+' of 6 endpoint pairs can be merged individually';scope='Different classes may reuse a slot. A command name carries its class only when the interface actually supplies it.';
    bars('resources',['Return names','Endpoint slots'],[b,m],[purple,teal])
 }else
