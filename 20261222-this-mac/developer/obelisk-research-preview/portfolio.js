/* Frozen, standalone presentation. No app bridge, telemetry or network calls. */
'use strict';
(() => {
  const $ = id => document.getElementById(id);
  const tabs = [...document.querySelectorAll('[role="tab"]')];
  const panels = [...document.querySelectorAll('[role="tabpanel"]')];
  const names = tabs.map(tab => tab.dataset.tab);
  let data = null;
  let proofId = 'zero';

  function fitFigureLabels() {
    document.querySelectorAll('svg[role="img"]:not(#error-chart)').forEach(svg => {
      const width = svg.getBoundingClientRect().width;
      if (!width) return;
      const viewWidth = svg.viewBox.baseVal.width;
      svg.querySelectorAll('text').forEach(text => {
        if (!text.dataset.baseSize) text.dataset.baseSize = String(parseFloat(getComputedStyle(text).fontSize) || 12);
        text.setAttribute('font-size', Math.max(Number(text.dataset.baseSize), Math.ceil(13 * viewWidth / width)));
        const box = text.getBBox(), view = svg.viewBox.baseVal;
        let dx = box.x < 4 ? 4 - box.x : 0;
        if (box.x + box.width + dx > view.width - 4) dx += view.width - 4 - (box.x + box.width + dx);
        let dy = box.y < 4 ? 4 - box.y : 0;
        if (box.y + box.height + dy > view.height - 4) dy += view.height - 4 - (box.y + box.height + dy);
        if (dx) text.setAttribute('x', Number(text.getAttribute('x')) + dx);
        if (dy) text.setAttribute('y', Number(text.getAttribute('y')) + dy);
      });
    });
  }
  function showTab(name, focus = false, updateHash = true) {
    if (!names.includes(name)) name = 'overview';
    for (const tab of tabs) {
      const selected = tab.dataset.tab === name;
      tab.setAttribute('aria-selected', String(selected));
      tab.tabIndex = selected ? 0 : -1;
    }
    for (const panel of panels) panel.hidden = panel.id !== name;
    document.querySelector('.skip').setAttribute('href', '#' + name);
    if (focus) $('tab-' + name).focus();
    if (updateHash) { try { history.replaceState(null, '', '#' + name); } catch (_) {} }
    fitFigureLabels();
    if (name === 'experiments') renderChart();
  }
  tabs.forEach((tab, index) => {
    tab.addEventListener('click', () => showTab(tab.dataset.tab));
    tab.addEventListener('keydown', event => {
      let target;
      if (event.key === 'ArrowRight') target = (index + 1) % tabs.length;
      if (event.key === 'ArrowLeft') target = (index + tabs.length - 1) % tabs.length;
      if (event.key === 'Home') target = 0;
      if (event.key === 'End') target = tabs.length - 1;
      if (target !== undefined) { event.preventDefault(); showTab(tabs[target].dataset.tab, true); }
    });
  });
  document.querySelectorAll('[data-go]').forEach(button => button.addEventListener('click', () => {
    showTab(button.dataset.go, true);
    document.querySelector('.navigation').scrollIntoView({block:'start', behavior:'instant'});
  }));
  const activeName = () => tabs.find(tab => tab.getAttribute('aria-selected') === 'true')?.dataset.tab || 'overview';
  document.querySelector('.skip').addEventListener('click', event => {
    event.preventDefault();
    const name = activeName(), panel = $(name);
    panel.focus({preventScroll:true});
    panel.scrollIntoView({block:'start', behavior:'instant'});
    try { history.replaceState(null, '', '#' + name); } catch (_) {}
  });
  window.addEventListener('hashchange', () => {
    const name = location.hash.slice(1);
    if (names.includes(name)) showTab(name, false, false);
    else if (!$(name)) {
      // Unknown hashes are canonicalized without changing the active panel.
      try { history.replaceState(null, '', '#' + activeName()); } catch (_) {}
    }
    // Existing non-tab anchors, including #main, never select another tab.
  });
  const initial = location.hash.slice(1);
  showTab(names.includes(initial) ? initial : 'overview', false, Boolean(initial) && !names.includes(initial) && !$(initial));
  let resizeFrame;
  window.addEventListener('resize', () => {
    cancelAnimationFrame(resizeFrame);
    resizeFrame = requestAnimationFrame(() => { fitFigureLabels(); renderChart(); });
  });

  function updateCell() {
    const h = Number($('height').value), d = Number($('departure').value);
    const r = 1 - h + d, distance = Math.hypot(r, 1 - h);
    const y = 255 - 220 * h, x = 220 + 220 * r, edge = 220 + 220 * (1 - h);
    $('height-value').textContent = h.toFixed(2);
    $('departure-value').textContent = d.toFixed(2);
    $('radius-value').textContent = r.toFixed(3);
    $('distance-value').textContent = distance.toFixed(3);
    $('surface-value').textContent = d === 0 ? 'Yes' : 'No';
    $('cell-dot').setAttribute('cx', x); $('cell-dot').setAttribute('cy', y);
    $('departure-line').setAttribute('x1', edge); $('departure-line').setAttribute('x2', x);
    $('departure-line').setAttribute('y1', y); $('departure-line').setAttribute('y2', y);
    $('cell-label').setAttribute('x', x > 520 ? x - 12 : x + 12);
    $('cell-label').setAttribute('y', h > 0.75 && r < 0.6 ? y + 38 : y - 10);
    $('cell-label').setAttribute('text-anchor', x > 520 ? 'end' : 'start');
    $('cell-desc').textContent = `Illustrative side section. Height ${h.toFixed(2)}, departure ${d.toFixed(2)}, radius ${r.toFixed(3)}, distance from A ${distance.toFixed(3)}. The cell is ${d === 0 ? 'on' : 'outside'} the cone surface. No dynamics or empirical score is inferred.`;
  }
  $('height').addEventListener('input', updateCell);
  $('departure').addEventListener('input', updateCell);
  updateCell();

  function svgElement(tag, attrs = {}, text) {
    const node = document.createElementNS('http://www.w3.org/2000/svg', tag);
    for (const [key, value] of Object.entries(attrs)) node.setAttribute(key, String(value));
    if (text !== undefined) node.textContent = text;
    return node;
  }
  function sourceRate(key, index) {
    const numeric = data.identification[key][index];
    const display = data.identification.display?.[key]?.[index];
    return display !== undefined && Number(display) === numeric ? display : String(numeric);
  }
  function renderChart() {
    if (!data) return;
    const study = data.identification, key = $('observation').value + $('windows').value;
    const values = study[key], selected = Number($('noise').value), noise = study.noise[selected];
    const error = values[selected], display = sourceRate(key, selected);
    const observation = $('observation').value === 'timed' ? 'timing known' : 'route only';
    const windows = $('windows').value === '1' ? 'one window' : 'five windows';
    $('noise-value').textContent = String(noise);
    $('noise').setAttribute('aria-valuetext', noise + ' cone-height units');
    $('error-value').textContent = display + '%';
    $('error-context').textContent = `Wrong drawing · ${observation} · ${windows} · noise ${noise}`;
    const interval = study.uncertaintyCases.find(row => row.key === key && row.noise === noise && Number(row.sourceRate) === error);
    $('uncertainty-note').textContent = interval
      ? `Recorded check: ${interval.errors.toLocaleString('en-US')} errors in ${interval.trials.toLocaleString('en-US')} decisions; ${interval.confidencePercent}% interval ${interval.intervalPercent.join('–')}%. The source table rounds this to ${display}%. Not a new replication.`
      : `Rounded recorded rate${error === 0 ? '; 0.000% does not establish zero population error' : ''}. This point’s trial count and interval are not displayed here. The graph reproduces the source table, not a new experiment.`;
    const comparison = study.speedLawComparison, comparisonIndex = study.noise.indexOf(comparison.noise);
    const timed = study.timed1[comparisonIndex], route = study.route1[comparisonIndex];
    const ratio = timed > 0 ? `—about ${Math.round(route / timed)} times as many errors` : '';
    $('ident-caveat').textContent = `With the matching speed law and noise ${comparison.noise}, one timed window errs ${sourceRate('timed1', comparisonIndex)}% versus ${sourceRate('route1', comparisonIndex)}% for the route alone${ratio}. Timing is not sufficient: the wrong speed law gives ${comparison.wrongSpeedError}% error even without blur. These plug-in rates are upper estimates of the optimal rule’s error, not evidence about real systems or which drawing is right.`;

    const svg = $('error-chart'), renderedWidth = svg.getBoundingClientRect().width || 650;
    const font = Math.max(14, Math.ceil(13 * 650 / renderedWidth));
    const narrow = renderedWidth < 420, left = 70, right = 610, top = Math.max(30, font * 1.45), bottom = top + 230;
    const height = Math.ceil(bottom + font * 3.2 + 8);
    svg.setAttribute('viewBox', `0 0 650 ${height}`);
    const x = n => left + (Math.log10(n) + 3) / 2 * (right - left);
    const y = rate => bottom - rate / 70 * (bottom - top);
    svg.replaceChildren(
      svgElement('title', {id:'chart-title'}, `Wrong-drawing rate: ${observation}, ${windows}`),
      svgElement('desc', {id:'chart-desc'}, `Recorded percentages at noise ${study.noise.join(', ')}: ${values.map((_,i)=>sourceRate(key,i)).join(', ')}. Chance error is ${study.chanceErrorPercent} percent. Current selection ${noise}: ${display} percent. Full table follows.`)
    );
    [0,20,40,60].forEach(rate => {
      svg.append(svgElement('line',{x1:left,x2:right,y1:y(rate),y2:y(rate),class:'grid-line'}));
      svg.append(svgElement('text',{x:left-14,y:y(rate)+font*.35,'text-anchor':'end','font-size':font},rate));
    });
    svg.append(svgElement('line',{x1:left,x2:right,y1:bottom,y2:bottom,class:'axis'}));
    svg.append(svgElement('line',{x1:left,x2:right,y1:y(study.chanceErrorPercent),y2:y(study.chanceErrorPercent),class:'chance'}));
    svg.append(svgElement('text',{x:right,y:y(study.chanceErrorPercent)-font*.35,'text-anchor':'end','font-size':font},`Chance error · ${study.chanceErrorPercent}%`));
    study.noise.forEach((n,i) => {
      svg.append(svgElement('line',{x1:x(n),x2:x(n),y1:bottom,y2:bottom+5,class:'axis'}));
      if (!narrow || [0,2,5,selected].includes(i)) svg.append(svgElement('text',{x:x(n),y:bottom+font*1.6,'text-anchor':'middle','font-size':font},String(n)));
    });
    svg.append(svgElement('text',{x:left,y:font,'font-size':font},'Error (%)'));
    svg.append(svgElement('text',{x:(left+right)/2,y:bottom+font*2.95,'text-anchor':'middle','font-size':font},'Position noise (log scale)'));
    svg.append(svgElement('path',{d:study.noise.map((n,i)=>`${i?'L':'M'}${x(n)},${y(values[i])}`).join(' '),class:'curve'}));
    study.noise.forEach((n,i)=>svg.append(svgElement('circle',{cx:x(n),cy:y(values[i]),r:i===selected?6:4,class:i===selected?'dot selected-dot':'dot'})));
  }
  ['observation','windows'].forEach(id => $(id).addEventListener('change',renderChart));
  $('noise').addEventListener('input',renderChart);

  function renderProof() {
    if (!data) return;
    const proof = data.proofs.find(row => row.id === proofId) || data.proofs[0];
    for (const field of ['statement','assumptions','meaning','code']) $('proof-'+field).textContent = proof[field];
    $('proof-source').textContent = proof.source + ' · ' + proof.symbol;
    document.querySelectorAll('[data-proof]').forEach(button=>button.setAttribute('aria-pressed',String(button.dataset.proof===proof.id)));
  }
  document.querySelectorAll('[data-proof]').forEach(button=>button.addEventListener('click',()=>{proofId=button.dataset.proof;renderProof();}));
  function render(next) {
    if (!next?.identification || !Array.isArray(next.proofs)) { $('data-error').hidden=false;return; }
    data=next; $('data-error').hidden=true;
    $('ident-conditions').textContent=data.identification.conditions;
    $('ident-rows').replaceChildren(...data.identification.noise.map((noise,i)=>{
      const row=document.createElement('tr');
      [String(noise),...['timed1','timed5','route1','route5'].map(key=>sourceRate(key,i))].forEach(value=>{
        const td=document.createElement('td');td.className='num';td.textContent=value;row.append(td);
      });return row;
    }));
    $('rival-value').textContent=data.rivals.noiseFreeOppositePercent+'%';
    $('rival-detail').textContent=`At position noise ${data.rivals.noise}, disagreement exceeded the within-drawing noise baseline by ${data.rivals.excessDisagreement}, with a recorded ${data.rivals.confidencePercent}% cluster-bootstrap interval of [${data.rivals.interval.map(n=>n.toFixed(3)).join(', ')}].`;
    $('source-list').replaceChildren(...data.sources.map(source=>{
      const item=document.createElement('div');item.className='evidence-item';
      const heading=document.createElement('h3');heading.textContent=source.label;item.append(heading);
      for(const text of [source.supports,source.locator]){const p=document.createElement('p');p.textContent=text;item.append(p);}
      for(const text of [source.path,'SHA-256 '+source.sha256]){const p=document.createElement('p'),code=document.createElement('code');code.textContent=text;p.append(code);item.append(p);}
      return item;
    }));
    renderChart();renderProof();fitFigureLabels();
  }
  render(window.PORTFOLIO_DATA);
})();
