// These four SVG plates use the explorer's actual graph, turn and period functions.
() => {
  const caption=(x,y,s,c=ink)=>text(x,y,s,21,c,"start");
  const panel=(x,y,s)=>`<g transform="translate(${x} ${y})">${s}</g>`;
  const rule=(y,c="#bed0cd")=>`<path d="M48 ${y}H1192" stroke="${c}" stroke-width="1.5"/>`;
  function plate(i,r,title,deck,pairs,note,foot){
    let s=`<rect width="1240" height="786" fill="#fffefa"/><rect width="1240" height="9" fill="${ink}"/>`;
    s+=text(48,53,"OBELISK     /     RELATIONAL ORIGIN                                         REPORT "+r+"   ·   PLATE 0"+i,17,teal,"start","monospace",700);
    s+=text(48,124,title,51,ink,"start","serif",500)+caption(48,165,deck,muted)+rule(193);
    s+=`<path d="M620 216V620" stroke="#bed0cd" stroke-width="1.5"/>`;
    pairs.forEach(([heading,diag,line,color],j)=>{
      let x=j*580+44;
      s+=text(x+18,241,heading,26,ink,"start","sans-serif",650);
      s+=panel(x,270,diag)+caption(x+18,601,line,color);
    });
    s+=rule(642)+text(48,696,note,28,ink,"start","serif")+caption(48,741,foot,muted);
    return `<svg xmlns="http://www.w3.org/2000/svg" width="1240" height="786" viewBox="0 0 1240 786" role="img" aria-labelledby="title desc"><title id="title">${title}</title><desc id="desc">${deck} ${note} ${foot}</desc>${s}</svg>`;
  }
  let a=plate(1,24,"One legal shortcut changes persistence",
    "The hidden tail is a, b or c. The head starts at t. A call returning to the tail refuses.",
    ["Chain","Bypass"].map((n,i)=>{
      let g=new Set(presets[n]),o=analyse(g,0),c=o.prices[2];
      return [i?"B    Composite t → b available":"A    Only the two individual calls",network(g,0),
        "Extra probes for all later cuts     "+c,c?red:teal]
    }),
    "With the shortcut, both a and c can reach b. No issued line can then distinguish them.",
    "The two menus have identical reachability. The extra call bypasses the mandatory visit to a.");
  let b=plate(2,26,"Endpoint membership leaves a reversal",
    "Two possible lines have identical unordered ends. Their hidden junctions are q and s.",
    [0,1].map(i=>[i?"B    Add q → p":"A    Allow q → s and s → q",panel(0,28,swapped(i)),
       i?"The new action identifies the head.":"Both actions refuse in both worlds.",i?teal:red]),
    "A single permitted departure can expose the orientation of an actual line.",
    "If every arm is reversed and every action refuses, all longer continuation tests agree.");
  let c=plate(3,26,"Two equal answers can mean opposite things",
    "Each arm reports whether q is an endpoint. The other ends differ. The common end is the junction.",
    [0,3].map((i,k)=>{
      let {u,v,j}=info(i),z=trace(i,1)[17];
      return [k?"B    Both arms touch q":"A    Neither arm touches q",panel(0,18,armPlot(i)),
      `XOR   ${u^v}      ·      product   ${u*v}      ·      recipient   1 → ${z}`,teal]
    }),
    "The product identifies q. Disagreement alone merges the two cases drawn here.",
    "The same first endpoints control the 17 issued turns. Both q and s have profile 2.");
  let d=plate(4,25,"Parity under repeated equal splits",
    "Each level asks for the original phase of one smaller block. Both charts use the same bit scale.",
    [3,6].map(k=>{
      let s="";
      for(let h=0;h<=5;h++){
        let d=minimum(2,k,h),y=46+42*h;
        s+=text(18,y,"h "+h,18,muted,"start")+`<rect x="78" y="${y-17}" width="${60*Math.log2(d)}" height="20" fill="${h===0?ink:teal}"/>`+text(518,y,d,20,ink,"end","monospace")
      }
      return [k===3?"A    Three blocks":"B    Six blocks",s,k===3?"Unlimited reuse needs two phases.":"Unlimited reuse separates all counts.",teal]
    }),
    "Each bar measures log₂ of the minimum state count. The labels give the state counts.",
    "At k = 6, period four answers parity once. Equal parent residues 6 and 18 give different children 1 and 3.");
  return [a,b,c,d]
}
