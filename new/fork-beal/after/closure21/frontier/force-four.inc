<div id="obl-22">
  <h3>Which inputs remain distinct? · AND</h3>
  <div class="viz-controls">
    <label class="form-label">Retained record
      <select id="obl-r" class="form-select">
        <option value="none">Constant</option>
        <option value="p">First bit p</option>
        <option value="q">Second bit q</option>
        <option value="xor" selected>Other (XOR)</option>
        <option value="pair">Both bits (p, q)</option>
        <option value="and">Change (AND)</option>
      </select>
    </label>
    <label class="form-label">Share of 11 among equal inputs · <output id="obl-pct" class="tabular-nums">49%</output>
      <input id="obl-w" class="form-range" type="range" min="0" max="100" step="1" value="49">
    </label>
  </div>
  <div class="viz-row text-small"><span>✓ Separated from 11</span><span>× Hidden with 11</span></div>
  <div id="obl-compare" role="group" aria-label="Record by opposing pair and conditional entropy"></div>
  <details open><summary class="cursor-interaction">Raw cases · 200 assigned credits</summary>
  <div class="table-responsive">
    <table class="table table-sm tabular-nums">
      <thead><tr><th>Case</th><th class="text-end">Credits</th><th class="text-end">Record</th><th class="text-end">AND</th><th>Force</th></tr></thead>
      <tbody id="obl-rows"></tbody>
    </table>
  </div>
  </details>
  <div class="viz-row" id="obl-pairs" aria-label="Required differences"></div>
  <hr>
  <div aria-live="polite">
    <div class="viz-grid">
      <div class="card viz-stat"><span>Exact recovery</span><div class="viz-stat-value" id="obl-pass"></div></div>
      <div class="card viz-stat"><span>H · bits</span><div class="viz-stat-value tabular-nums" id="obl-h"></div></div>
      <div class="card viz-stat"><span>Worst fair pair · bits</span><div class="viz-stat-value tabular-nums" id="obl-worst"></div></div>
    </div>
    <div id="obl-note" class="text-small"></div>
    <div class="text-small" id="obl-credit"></div>
    <details><summary class="cursor-interaction">Source and limits</summary><div class="text-small">Static.obl · 74b110733 · AND on four cases<br>which-distinctions-survive · 100 credits for equal inputs, 50 credits each for 01 and 10<br>Force · full domain including zero-credit cases<br>H · conditional entropy rounded to 4 decimal places<br>Worst fair pair · maximum with equal weight on two cases<br>Assigned scenarios · no empirical frequencies or sampling intervals</div></details>
  </div>
</div>
<style>
  #obl-22 .signal{display:grid;grid-template-columns:minmax(58px,1.25fr) repeat(3,minmax(21px,.65fr)) minmax(64px,3fr) minmax(43px,.86fr);gap:3px;align-items:center;min-height:30px;font-size:13px;font-variant-numeric:tabular-nums}
  #obl-22 .chosen{background:var(--secondary);color:var(--secondary-foreground);font-weight:600}
  #obl-22 .sep,#obl-22 .lost{text-align:center;font-weight:600;line-height:24px;border-radius:3px;background:color-mix(in srgb,var(--viz-series-1) 14%,transparent)}
  #obl-22 .lost{background:color-mix(in srgb,var(--viz-series-2) 26%,transparent)}
  #obl-22 .meter{background:color-mix(in srgb,var(--foreground) 8%,transparent);height:10px}
  #obl-22 .meter i{display:block;height:100%;background:color-mix(in srgb,var(--foreground) 54%,transparent)}
  #obl-22 .chosen i{background:var(--foreground)}
  #obl-22 .ends{display:flex;justify-content:space-between}
  #obl-22 .signal span:last-child{text-align:right}
  #obl-22 .signal span:nth-child(n+2):nth-child(-n+4){text-align:center}
  @media(max-width:435px){#obl-22 .signal{font-size:11px;gap:2px}}
  #obl-22{display:grid;gap:14px;min-width:0;grid-template-columns:minmax(0,1fr)}
  #obl-22 h3{padding-right:85px}
  #obl-22 .obl-diff{display:inline-flex;align-items:center;gap:6px;font-variant-numeric:tabular-nums}
  #obl-22 .obl-diff::before{content:"";width:10px;height:10px;background:var(--viz-series-1);border-radius:50%}
  #obl-22 .obl-diff.opaque::before{background:var(--viz-series-2);border-radius:1px}
  #obl-22 .obl-conflict{background-color:color-mix(in srgb,var(--viz-series-2) 13%,transparent)}
  #obl-note{margin-top:10px;min-height:1.6em}
</style>
<script>
(()=>{
  const root=document.getElementById('obl-22');
  const el=name=>root.querySelector('#obl-'+name);
  const rec=el('r'), slider=el('w');
  const values={none:['0','0','0','0'],p:['0','0','1','1'],q:['0','1','0','1'],xor:['0','1','1','0'],pair:['00','01','10','11'],and:['0','0','0','1']};
  const bits=p=>p>0 && p<1?-p*Math.log2(p)-(1-p)*Math.log2(1-p):0;
  function render(){
    const v=values[rec.value], u=Number(slider.value);
    const weights=[100-u,50,50,u];
    const table=el('compare')
    table.innerHTML='<div class="signal"><span>Record</span><span>00</span><span>01</span><span>10</span><div class="ends"><span>0</span><span>½</span><span>1</span></div><span>H · bits</span></div>'
    for(const [k,rows] of Object.entries(values)){
      const c=document.createElement('div'), selected=k===rec.value
      c.className='signal'+(selected?' chosen':'')
      const label={none:'Blank',p:'p',q:'q',xor:'XOR',pair:'Both bits',and:'AND'}[k]
      const mix=[0,1,2].map(i=>rows[3]===rows[i])
      const a=mix.reduce((t,b,i)=>t+(b?weights[i]:0),0)
      const H=[a,u].reduce((t,w)=>w?t-(w/200)*Math.log2(w/(a+u)):t,0)
      c.innerHTML='<span>'+(selected?'› ':'')+label+'</span>'+mix.map(x=>x?'<span class="lost">×</span>':'<span class="sep">✓</span>').join('')+'<div class="meter"><i style="width:'+H*100+'%"></i></div><span>'+(H?H.toFixed(4):0)+'</span>'
      table.append(c)
    }
    el('pct').textContent=u+'%';
    const hidden=[0,1,2].filter(i=>v[i]===v[3]);
    const allMass=weights[3]+hidden.reduce((sum,i)=>sum+weights[i],0);
    const h=allMass?allMass/200*bits(u/allMass):0;
    el('rows').replaceChildren();
    [0,1,2,3].sort((a,b)=>v[a].localeCompare(v[b])).forEach(i=>{
      const tr=document.createElement('tr'), free=hidden.length>0 && v[i]===v[3];
      if(free)tr.className='obl-conflict';
      [values.pair[i],weights[i],v[i],values.and[i],free?"Both":values.and[i]==="1"?"True":"False"].forEach((t,j)=>{
        const cell=document.createElement('td');
        cell.textContent=t;
        if(j>0 && j<4)cell.className='text-end';
        tr.append(cell);
      });
      el('rows').append(tr);
    });
    el('pairs').replaceChildren();
    for(const i of [2,1,0]){
      const span=document.createElement('span'), lost=hidden.includes(i);
      span.className='obl-diff'+(lost?' opaque':'');
      span.textContent=values.pair[i]+' ↔ 11 '+(lost?'hidden':'separated');
      el('pairs').append(span);
    }
    el('pass').textContent=hidden.length?'No':'Yes';
    el('credit').textContent='Record '+v[3]+' · '+(allMass-u)+' false credits, '+u+' true credits · Positive-weight recovery '+(allMass>u&&u>0?'fails':'passes')
    el('h').textContent=h.toFixed(4);
    el('worst').textContent=hidden.length?'1':'0';
    el('note').textContent=hidden.length && h===0?'Zero-weight witness · recovery fails on the full domain':hidden.length?'Unresolved record '+v[3]+' · '+hidden.length+' hidden target '+(hidden.length===1?'pair':'pairs'):'All three target differences survive';
  }
  function loadState(state){
    const s=state?.modelContent;
    rec.value=Object.hasOwn(values,s?.record)?s.record:'xor';
    slider.value=Number.isInteger(s?.percent)&&s.percent>=0&&s.percent<=100?s.percent:49;
    render();
  }
  function save(){
    window.openai?.setWidgetState?.({modelContent:{record:rec.value,percent:Number(slider.value)},privateContent:null})?.catch(()=>{});
  }
  rec.addEventListener('change',()=>{render();save()});
  slider.addEventListener('input',render);
  slider.addEventListener('change',save);
  window.addEventListener('openai:set_globals',e=>{
    if(e.detail?.globals&&'widgetState' in e.detail.globals)loadState(e.detail.globals.widgetState);
  });
  loadState(window.openai?.widgetState);
})();
</script>
