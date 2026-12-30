 if(mode==='sync'){
    const r=+k,j=t%4,q=(t+4-r)%4,R=DATA.sync8,D=DATA.device8;
    contract='Four private phases · one public vertex';
    h='A mark selects an entire computation on the same point.';
    why='Every start offers the same menu of reads with an intervening undo. Two alternative first probes isolate a conditional law. Their sum makes the selected row start at entry.';
    price=R.labels[q]+' · '+R.elapsed[q];
    fine='Elapsed coordinate inside the selected unit. Its event has joint mass '+R.joint[r][j]+' with the mark at date '+r+'.';
    let s=tag(8,20,'Mark',teal,'start')+tag(269,20,'Physical date modulo four',teal);
    for(let a of seq(4)){
        const y=72+a*34;
        s+=tag(23,y+2,'M'+a,a===r?red:ink);
        for(let b of seq(4)){
            const x=108+b*100;
            if(!a)s+=tag(x,44,b,b===j?red:ink);
            s+=badge(x,y,R.rows[a][b],a===r&&b===j,['#83cdc0','#a9dbd1','#cfe6e2','#e8eeec'][(b-a+4)%4],90)
        }
    }
    s+=stepbar(ticks.map(i=>R.labels[(i+4-r)%4]),220);
    stage('Same date, different rows','Every diagonal starts at one. Darker cells carry more elapsed mass. Gold follows the private row that contains the selected mark.',
      'Date '+t+' · phase '+q+' · '+R.labels[q],
      'A mark is a private event. The four rows are conditional computations used in the proof. No observer sees the whole table. Dates before the selected start belong to the previous pass.',s,254);
    head='What changes inside the row?';theory='Elapsed value in teal. The purple level is its average over the four marks at each date.';
    plot('diagram',[ticks.map(i=>Q(R.rows[r][i%4])),ticks.map(()=>15/32)],[teal,purple],165,[1]);
    res='Joint mass '+R.joint[r][j]+' · selected start '+r;note='The mark has weight 1/4 and the logical unit is 1/36 of it. The unconditioned average stays 15/32.';
    trace='Increment, positive test, private drain, halt and reset. Only the halt has permission to reset elapsed time.';
    machine='82,414 binary names · two releases';scope='The explicit product has 368,050,176 points. The two factors share a phase, a palette and the identical mark. These are construction costs.';
    bars('resources',['Ternary names','Binary names','Pair clauses'],[D.ternary,D.binary,D.binary_rows],[teal,purple,red],v=>v.toLocaleString('en-US'))
 }else if(mode==='drain'){
    const R=DATA.drain8[k],v=R[t],bad=k.startsWith('bad'),z=R[0].z,hit=Q(v.endpoint)<0;
    contract='Counter '+T+' · initial exit mass '+z;
    h=bad?'How long can a false zero survive?':'The true countdown touches the bound exactly.';
    why='Each step doubles x and quadruples y after subtracting the exit mass. The proposed exit is charged immediately. The elementary endpoint test can take the entire countdown to fail.';
    price=hit?'Rejected':bad?'Local pass':'Valid step';
    fine='Endpoint y − 2x + c = '+v.endpoint+'. '+(bad?'The full continuation is impossible.':'The legal exit is at count zero.');
    let s=tag(8,18,'Date',teal,'start'),fields=['c','x','y','endpoint'],lab=['In loop','First x','Second y','Endpoint'],dx=384/(T+1);
    ticks.forEach(i=>{
        let X=87+dx*(i+.5);
        s+=tag(X,18,i,i===t?red:ink);
        fields.forEach((a,b)=>{
            let y=52+35*b,v=Q(R[i][a]);
            if(!i)s+=tag(2,y+1,lab[b],ink,'start',12);
            s+=rect(X-dx*.46,y-15,dx*.92,25,v<0?'#f6c2b3':i===t?'#ffe7ae':'#dfebe7',i===t?'stroke="'+red+'"':'');
            s+=tag(X,y+1,v===0?'0':v.toFixed(3),v<0?red:ink,'middle',12)
        })
    });
    s+=tag(9,193,'x = '+v.x+'    ·    y = '+v.y+'    ·    c = '+v.c,teal,'start');
    stage('The first failed inequality','The display rounds the four rows. The verdict uses the exact fraction. Move through the final two dates to see the difference.',
       'Tick '+t+' · '+(hit?'negative endpoint':bad?'prefix only':'honest continuation'),
       'The last row tests the score at scale one. The proof transports that test backward along the actual loop, allowing arbitrary later inflow within capacity.',s,208);
    head='Can a later arrival hide the loss?';theory='At p = '+v.p+' the doubled score includes an allowance for all mass outside the loop.';
    bars('diagram',['Inside c','First x','Second y'],[Q(v.c),Q(v.x),Q(v.y)],[teal,purple,red]);
    res='F = '+v.credit+' · p = '+v.p;note='Any feasible infinite continuation needs F ≥ 0. The proposed false exit makes F negative on the next date.';
    trace='The proof compares one present row and one successor. No third clock or additional released sign is available.';
    machine=T+' transitions can be necessary';scope='A false exit of 4⁻⁽ⁿ⁺¹⁾ can pass n − 1 transitions. At n the endpoint row is negative.';
    bars('resources',['Short window','Decisive steps'],[T-1,T],[purple,teal])
 }else if(mode==='freq'){
    const R=DATA.frequency8[k],d=R.d,loose=k==='apart',tied=k==='tied',bad=loose||tied;
    contract='Same guard · paired input frequencies';
    h=bad?'The marginal input is right on average only.':'Every supported cycle must carry the specified input.';
    why='The carry difference telescopes on each orbit. The all-delay joint law supplies a second moment. Together they force zero variance of the orbit frequency.';
    price=bad?'Not pinned':'q = '+R.q;fine=loose?'Constant independent bits pass every product test but their orbit frequencies can differ.':tied?'Tying both bits passes balance, but the mean product is 1/4 instead of 1/16.':'Cross product '+R.product+' at every lag. Both streams advance by one on their own residue.';
    const rows=bad?[[0,0,0],[0,1,0],[1,0,0],[1,1,1]]:R.transitions;
    let s='',dx=172/d;
    if(!bad){
       s=tag(122,18,'First residue →',teal)+tag(349,18,'Selected carries',teal);
       for(let a of rows){
           let x=35+a[0]*dx,y=42+a[1]*dx,hot=a[0]===route[t]&&a[1]===t%d;
           if(!a[0])s+=tag(16,y+dx*.5-1,a[1]);if(!a[1])s+=tag(x+dx*.47,32,a[0],ink,'middle',10);
           s+=rect(x,y-6,dx-2,dx-2,hot?gold:a[4]?'#a8d9cc':'#e8ecef',hot?'stroke="'+red+'"':'')
       }
       let L=rows[route[t]*d+t%d];
       ['First E','Second H','Order D'].forEach((y,i)=>{s+=tag(250,73+i*42,y,ink,'start')+badge(409,72+i*42,L[i+2],!!L[i+2])});
       s+=tag(358,197,'Phase '+route[t]+' / '+t%d,purple);
    }else{
       s=tag(238,24,'Distribution of first-bit frequency',teal);
       [0,1].forEach((v,i)=>{let y=66+i*50;s+=tag(55,y,'r = '+v)+rect(105,y-17,300,25,pale)+rect(105,y-17,300*(i?.25:.75),25,red)+tag(441,y,i?'1/4':'3/4')});
       s+=stepbar(ticks.map(i=>P.Y[i][route[i]]),167)
    }
    stage(bad?'Hidden heterogeneity':'Two residues, one wait',bad?'The chosen point keeps the same bit at every date.':'Columns index the first residue and rows the second. Green means the first is at least the second. Gold marks one legal pair.',
      bad?'Frequency variance 3/16':'Date '+t+' · full product '+R.product,
      'Order D changes by H − E. Its sum around a complete orbit is zero. An orbit frequency is a proof statistic and supplies no additional observation.',s,212);
    head='Why two moment constraints?';theory='Teal gives the prescribed mean squared. A mismatch between the two frequencies invalidates the argument even if the product passes.';
    bars('diagram',['Mean squared','Joint product','Mean square'],[Q(R.q)**2,Q(R.product),bad?.25:Q(R.product)],[teal,purple,bad?red:teal]);
    res=loose?'Balance fails':tied?'Cross product fails':'Both tests pass';note='Two copies of the frequency test supply t/K and t²/K in the fixed program.';
    trace='The small denominators illustrate the input lemma separately. The combined program uses its own K.';
    if(bad){
        machine='Two unequal frequency classes';scope='The false law meets one requirement. The other detects its hidden dependence.';
        bars('resources',['Checks needed','Checks met'],[2,1],[purple,teal])
    }else{
        const size=DATA.order8.private[k];
        machine='Order '+size.period+' · '+size.pairs+' seeds';
        scope='Sharp for these private bits alone. Each seed meets both carries at some ordered dates. Their joint mass caps its weight at '+size.max_weight+'.';
        bars('resources',['Wait order','Minimum seeds'],[size.period,size.pairs],[purple,teal])
    }
 }else if(mode==='age'){
    const R=DATA.age8[k],ok=k==='halt',v=R.needed[t],w=R.shown[t];
    contract='Elapsed coordinate · return period '+T;
    h=ok?'A halt permits the restart.':'An advancing computation cannot simply wrap.';
    why='Every nonreset edge halves the elapsed event mass. The same physical phase must restore its original value. The computation must halt before the first complete return.';
    price=t===T?(ok?'Legal reset':'Conflict'):'e = '+v;
    fine='Required '+v+' · proposed '+w+'. '+(ok?'The last edge comes from halt.':'No halt authorized the last edge.');
    let s=tag(8,15,'● Required',teal,'start')+tag(460,15,'○ Proposed wrap',red,'end');
    const X=i=>40+405*i/T,Y=v=>175-136*v;
    for(let z of [0,.5,1])s+=line(38,Y(z),450,Y(z),pale)+tag(29,Y(z)+4,z,ink,'end');
    for(let [a,col] of [[R.needed,teal],[R.shown,red]])ticks.forEach(i=>{
      let g=Q(a[i]);if(i)s+=line(X(i-1),Y(Q(a[i-1])),X(i),Y(g),col,2,col===red?'stroke-dasharray="6 4"':'');
      s+=circ(X(i),Y(g),i===t?6:3,col===red?'white':col,'stroke="'+col+'" stroke-width="2"')
    });
    ticks.forEach(i=>s+=tag(X(i),199,i,i===t?red:ink));
    stage('A return is an equation','The vertical axis is mass inside one logical unit. The red ring shows the proposed return.', 'Date '+t+' · '+(t===T&&!ok?'contradiction':'values agree'),
      'Every earlier elapsed event outweighs all later ones together in this finite prefix. Each requires a distinct seed.',s,212);
    head='Which seeds are forced?';theory='Minimum count from the elapsed prefix, including one outside the union.';
    plot('diagram',[ticks.map(j=>Math.min(j,T-1)+2)],[teal],160,[],T+1);
    res='At least '+(Math.min(t,T-1)+2)+' seeds through this prefix';note='This lower bound counts the pre-return dates only. It concerns the program with a scaled private unit.';
    trace='The phase cycle is a proposed implementation. A conflict at the return rules out that period.';
    machine='A halting-time lower bound';scope='A computable budget for all realizable specifications would decide halting.';
    bars('resources',['Pre-return dates','Seed bound'],[T,T+1],[teal,purple])
 }else
