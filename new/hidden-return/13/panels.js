 if(['echo13','token13','loss13','overlap13','rank13','lag13'].includes(mode)){
    const d=DATA.demo13[key],z=DATA.service13,frac=u=>{let v=String(u).split('/');return +v[0]/(v[1]||1)};
    let s='',word=d.w,n=word?.[0].length||1,idx=t%n;
    contract='Three fair signs · one prepared point · actual undo';
    trace='Gold follows the path selected by final evidence. Replay moves the cursor through a conditional law. A reverse wait needs separate permission.';
    const strip=(letters,labels,top=38)=>{
        seq(n).forEach(i=>{
            let x=38+(i+.5)*431/n;
            s+=tag(x,top-23,i,idx===i?red:ink,'middle',12);
            letters.forEach((v,j)=>{
                let y=top+j*29,b=((v[i]==='+')!==!!route[0])?'+':'−';
                if(!i)s+=tag(16,y+2,labels[j]);
                s+=badge(x,y,b,i===idx,b==='+'?'#c8e7df':'#e9e4f4',431/n-2)
            })
        })
    };
    if(mode==='echo13'){
        let u=d.states[route[0]],v=d.states[route[1]],flag=d.tap;
        h='One contact, two histories';price=flag?'Tap sees '+(d.pulse?'a flip':'a hold'):'Sealed · same pair law';
        why='The turn changes A and B inside the contact. The inverse restores both. Under the sealed menu every two-answer test agrees with a hold. Open the tap to compare A on entry and inside.';
        fine='Parity σ = '+d.s+'. To distinguish the two parities, request all three signs at the same point. The sealed protocol permits only two.';
        ['Entry','Inside','Restored'].forEach((label,i)=>{
            let x=88+i*150;
            s+=tag(x,18,label,i===Math.min(t,2)?red:ink);
            [0,1,2].forEach(j=>{
                if(!i)s+=tag(16,53+29*j,'ACB'[j]);
                let a=d.states[route[i]][j];
                s+=badge(x,52+j*29,a==='-'?'−':'+',i===Math.min(t,2),a==='+'?'#c8e7df':'#ece5f6',95)
            });
            s+=tag(x,153,i===0?'A '+u[0]:i===1?(flag?'A '+v[0]:'sealed'):'ready',i===1?red:teal);
            if(i<2)s+=tag(x+75,81,'→',ink,'middle',22)
        });
        stage('Profile X during service','Upper rows show the private signs. The bottom row shows access at the contact. C and B at later ticks illustrate alternative diagnostics.','Tick '+t+' · X = '+d.states[route[t]],
          t===1?(d.pulse?'A and B have changed. ':'Both signs are held. ')+(flag?'A is readable here.':'The public menu is closed here.'):t===0?'One pre-action A answer is available.':'The whole starting profile has returned.',s,174);
        head='Which question separates the histories?';theory='Total variation between noiseless observations. The tap compares two actions. The triple compares two parities.';
        bars('diagram',['Sealed pair','Contact tap','Same-date triple'],[0,1,1],[red,teal,purple]);
        res=flag?'Tap correlation '+(d.pulse?'−1':'+1'):'No separation inside this menu';
        note='Both parity laws give the same squared score at every fixed guess on unconditioned packets. Conditioning on A changes the comparison.';
        machine='Cost of the paired profiles';scope='X and its independent partner Y have four possibilities each. A one-wait test makes every ordered pair possible.';
        bars('resources',['Releases','Wait order','Positive points'],[2,2,16],[purple,red,teal])
    }else if(mode==='token13'){
        let w=z.tags[d.j],u=route[0],v=route[t];
        h='Is it the original occurrence?';price=w.colors+' token values';
        why='The same two profiles exchange on each wait. A hidden phase either holds or advances. At the chosen even return a verifier sees the current phase and one saved token from the start.';
        fine='The verifier must handle 2, 4, …, '+(2*w.L)+' waits. Save the token before the delay is chosen. Color groups must separate all possible substitutes.';
        const xy=j=>[123+78*Math.sin(2*Math.PI*j/w.h),105-78*Math.cos(2*Math.PI*j/w.h)];
        seq(w.h).forEach(i=>{let [x,y]=xy(i),[a,b]=xy((i+1)%w.h);s+=line(x,y,a,b,'#9eb4b3',2)});
        seq(w.h).forEach(i=>{let [x,y]=xy(i);s+=circ(x,y,15,i===v?'#ffde8d':i===u?'#d3c6ea':'#d8eae7')+tag(x,y+5,i,i===v?red:ink)});
        ['Stored tag','Start phase','Now','Current tag'].forEach((a,j)=>{
            s+=tag(252,43+38*j,a,ink,'start',14)+badge(435,40+38*j,[w.tags[u],u,v,w.tags[v]][j],j===3)
        });
        stage('Phase at the verifier','Numbers on the ring are private positions. Gold follows the current point. The initial position is shown to the analyst.',t+' waits · '+(t%2?'swapped':'original profile order'),
           !t?'The token is written here.':t%2?'Verification is requested only at even delays.':u===v?'The saved tag matches. Full phase return.':'The profiles are back. The phase has moved and the token detects it.',s,212);
        head='Minimum storage before the delay';theory='A tag can cover at most '+w.m+' of the '+w.h+' possible starts. Group indices in the two-wait order to attain the bound.';
        bars('diagram',['Phases','Tag values','Binary bits'],[w.h,w.colors,w.bits],[teal,purple,red]);
        res=w.bits+' bits suffice';note='The token must be retained outside the coordinates being restored. One Boolean verdict is enough for the recipient.';
        machine='Positive waits to restore every point';scope='These are mathematical return times. A public reverse step has not been assumed.';
        bars('resources',['Profiles','Whole register'],[2,d.step?2*w.h:2],[teal,purple])
    }else if(mode==='loss13'){
        let v=z.noise[d.j];
        h='Can noise hide the third answer?';price='Success '+v.accuracy;
        why='With fair prior parity, one or two individual reads leave both signs equally likely. With a third read at the same date, the best guess follows the product. Independent sign errors shrink its bias cubically.';
        fine='Error per answer '+v.error+'. The graph tracks hidden parity until the final transition, which emits the measured product.';
        s+=line(42,175,451,175,ink,1);
        z.noise.forEach((a,i)=>{
            let x=57+38*i;s+=rect(x-9,175-145*frac(a.accuracy),18,145*frac(a.accuracy),i===d.j?red:teal);
            if(i%2===0)s+=tag(x,194,i/20)
        });
        s+=line(41,102.5,451,102.5,purple,2)+tag(20,107,'½')+tag(20,34,'1');
        stage('Chance of identifying parity','Horizontal axis gives error per answer. Purple is the prior success rate. Orange marks the selected noise.',t+' of 3 answers',t===3?'Measured product received. Optimal squared parity risk '+v.risk+'.':'The available prefix is independent of parity.',s,206);
        head='What survives the channel?';theory='Independent flips attenuate products according to the number of answers multiplied.';
        bars('diagram',['One sign','Echo pair','Parity triple'],[frac(v.single),frac(v.echo),frac(v.triple)],[teal,purple,red]);
        res='Parity bias '+v.triple;note='At error 1/2 no inference survives. Positive error below 1/2 permits statistical discrimination but no certain single-run certificate.';
        machine='Loss on the last two signs';scope='For clean A positive and zero guess, the packet score on C and B is 36 or 0. The unconditioned three-sign score is 36 in both worlds.';
        bars('resources',['σ positive','σ negative'],[36,0],[teal,purple])
    }else if(mode==='overlap13'){
        const v=DATA.region13[d.j],p=v.p,x=frac(v.h)*p*p,y=frac(v.v)*p*p/2,y0=frac(v.limit)*p*p/2+(p-3)*x;
        h='One more observation can double the order';price='Minimum order '+v.minimum;
        why='The extra self comparison reads the frequency of adjacent defects. Each pair forces two opposite runs of B. This reduces the remaining room for A repeats.';
        fine='Denominator '+p+'. Defect pair frequency '+v.h+'. Excess AA′ = '+v.v+'. The limit is '+v.limit+'.';
        strip(word,'ACB');
        seq(n).forEach(i=>{if(word[1][i]==='-')s+=circ(38+(i+.5)*431/n,123,5,red)});
        stage('One component of the target law','Dots mark defects before the final common sign. Compare isolated and paired rows at fixed p.','Phase '+idx+' of '+n,
            word[1][idx]==='-'?'Defect on the outgoing edge.':'No defect on the outgoing edge.',s,139);
        head='Exact observable region';theory='Horizontal coordinate is p² times pair frequency. Vertical coordinate is p² times the excess A repeat rate. Green includes the boundary.';
        const Y=u=>164-135*u/y0;
        let diag='<polygon points="62,164 62,29 437,'+Y(y0-p+3)+' 437,164" fill="#c0e4df"/>'+line(62,29,437,Y(y0-p+3),teal,2)+line(62,164,437,164,ink,1);
        diag+=tag(35,35,Math.round(y0))+tag(40,166,0)+tag(62,184,'0')+tag(437,184,'1')+tag(248,190,'Scaled pair frequency')+circ(62+375*x,Y(y),6,red);
        svg('diagram',205,diag);
        res='CC′ = '+v.x[5]+'  ·  BC′ = '+v.x[9];note='Either reading fixes the same horizontal coordinate once the base law is known. A point above the sloped edge fails at every period.';
        machine='Order for this denominator';scope='Positive pair frequency requires 2p. At zero the odd clocks close after p waits, even clocks still take 2p.';
        bars('resources',['Without pairs','Selected order'],[p%2?p:2*p,v.minimum],[teal,purple])
    }else if(mode==='rank13'){
        h='How many shifted signs survive?';price='C rank '+n;
        why='Knowing one endpoint over time can bound realization even if the other two probes have no supplied rank cap. These two growing families force every C shift up to p to be independent.';
        fine='The repeated-sign example comes from the five-step family. The isolated defect comes from the equality surface.';
        let v=word[1];strip([v],['C']);
        for(let j=0;j<n;j++)for(let i=0;i<n;i++){
            let a=v[(i+j)%n]==='+';
            s+=rect(39+i*431/n,64+j*122/n,429/n-1,120/n-1,j===idx?'#f7be53':a?teal:'#dddbea')
        }
        stage('The matrix of cyclic shifts','Rows are successive shifts. Green and lilac show the two signs before orientation. Gold marks the selected shift.','Wait '+t+' · shift '+idx,
           d.kind?'There is one defect in every period.':'There is one repetition in every period.',s,200);
        head='Where the dependence appears';theory='The first p shifts are independent. The next shift repeats the initial vector.';
        bars('diagram',['Columns seen','Current rank'],[t+1,Math.min(n,t+1)],[purple,teal]);
        res='First dependence at delay '+n;note='Rank belongs to a compatible temporal completion. It cannot be read off the public constant tail alone.';
        machine='Scale of the two descriptions';scope='A rank-one AC array can coexist with arbitrarily large endpoint rank.';
        bars('resources',['AC array','C trajectory'],[1,n],[red,teal])
    }else{
        let v=DATA.support13.examples[d.j],r=v.n;
        h='Identical short windows';price='Split at delay '+(r+1);
        why='Move one negative slot by one date. Every block of length '+r+' still occurs equally often in both cycles. The first difference is in the separation between the two marked slots.';
        fine='This tests the unrestricted support graph. The two words test lag prediction before the constant tail is imposed.';
        strip([v.u,v.v],['U','V']);
        stage('Two possible words','C equals A in this control. Each row has one randomly chosen common orientation and uniform phase in the correlation calculation.','Wait '+t+' · selected '+d.letter.toUpperCase(),
            'At this lag U has mean '+v.x[idx]+' and V has mean '+v.y[idx]+'.',s,94);
        head='Which delays separate them?';theory='The height is the absolute difference in autocorrelation, with the highlighted lag in orange.';
        let q='';v.x.forEach((a,i)=>{let u=110*Math.abs(frac(a)-frac(v.y[i]))*n/4;q+=rect(22+440*i/n,125-u,420/n,Math.max(3,u),idx===i?red:teal)});
        svg('diagram',135,q);res='First gap '+v.x[r+1]+' versus '+v.y[r+1];note='Making the window longer changes this pair of controls. There is no fixed window that determines all lag profiles on this graph.';
        machine='Lengths in dates';scope='The constructions use closed words. No future query was inferred from an unrolled open end.';
        bars('resources',['Compared block','First gap','Full period'],[r,r+1,n],[purple,red,teal])
    }
 }else
