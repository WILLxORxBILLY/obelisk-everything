<section id="lab">
<div class="labtop"><span class="logo">OBELISK <em>/</em> 06</span><span>ACQUISITION STUDIES · VI</span><a href="#proof">Theorems ↓</a></div>
<div class="hero"><h1>The cost of keeping every answer</h1><p>Two inputs disappear before the question arrives. Give every one of 255 possible parity tests a guaranteed chance of being right.</p></div>
<div class="nav" aria-label="Interactive studies">
<button data-view="0" class="active">01 &nbsp; Rank &amp; entropy</button>
<button data-view="1">02 &nbsp; Finite lines</button>
<button data-view="2">03 &nbsp; Storage</button>
<button data-view="3">04 &nbsp; Seven demands</button>
<button data-view="4">05 &nbsp; Signal budget</button>
<button data-view="5">06 &nbsp; 85 triples</button>
</div>
<div class="work">
 <div class="stage">
  <div class="bar"><strong id="charttitle">Minimum source size</strong><button type="button" id="home">Reset view</button></div>
  <div id="drawing"><svg id="scene" xmlns="http://www.w3.org/2000/svg" role="img" aria-label="Interactive projected three-dimensional data. Drag to rotate."></svg><div id="tip" hidden></div></div>
  <div class="foot"><span>Drag to rotate · Hover or tap to inspect</span><button id="vector">Vector SVG</button><button id="raster">8K PNG</button></div>
  <div class="detail" id="detail"></div>
 </div>
 <aside>
  <div class="ctrl" id="panel0">
    <label>Source measure<select id="measure"><option value="0">Schmidt number</option><option value="1">Entropy in bits</option></select></label>
    <div class="slider"><label for="floor">Minimum strength <output id="fout"></output></label><input id="floor" type="range" min="0" max="600" value="200"></div>
    <div class="steps"><button id="zero">0</button><button id="faint">1/600</button><button id="third">1/3</button><button id="half">1/2</button></div>
  </div>
  <div class="ctrl" id="panel1" hidden>
    <div class="slider"><label for="width">Qubits per station <output id="wout"></output></label><input id="width" type="range" min="4" max="7" value="5"></div>
    <div class="slider"><label for="line">Inspect a line <output id="lout"></output></label><input id="line" type="range" min="1" max="9" value="4"></div>
    <div class="steps"><button id="prev">Previous</button><button id="next">Next</button></div>
  </div>
  <div class="ctrl" id="panel2" hidden>
    <label>Memory<select id="store"><option value="0">Classical</option><option value="1">Separable</option><option value="2">Unrestricted</option></select></label>
    <div class="slider"><label for="bound">Minimum strength <output id="bout"></output></label><input id="bound" type="range" min="1" max="3000" value="1000"></div>
    <div class="steps"><button id="weak">1/20</button><button id="fifth">1/5</button><button id="base">1/3</button><button id="all">1</button></div>
  </div>
  <div class="ctrl" id="panel3" hidden>
    <div class="slider"><label for="error">Minimum strength <output id="eout"></output></label><input id="error" type="range" min="0" max="300" value="300"></div>
    <label>Source cap<select id="comp"><option value="0">8 · construction</option><option value="1">16 · perfect</option></select></label>
  </div>
  <div class="ctrl" id="panel4" hidden>
    <div class="slider"><label for="likely">15 priority masks <output id="hout"></output></label><input id="likely" type="range" min="0" max="300" value="240"></div>
    <div class="slider"><label for="other">240 other masks <output id="oout"></output></label><input type="range" id="other" min="0" max="300" value="45"></div>
    <div class="steps"><button id="sep">Separable limit</button><button id="perm">Perfect 15</button></div>
  </div>
  <div class="ctrl" id="panel5" hidden>
    <div class="slider"><label for="outer">Commuting class <output id="group"></output></label><input id="outer" type="range" min="1" max="17" value="8"></div>
    <div class="slider"><label for="inner">Triple within class <output id="slot"></output></label><input id="inner" type="range" min="1" max="5" value="4"></div>
  </div>
  <div id="stats" aria-live="polite"></div><div id="legend"></div>
 </aside>
</div>
<div class="readout"><div id="headline"></div><div id="description"></div></div>
<div class="links"><a href="#Span">Seven perfect answers</a><a href="#Block">Multiplicity proof</a><a href="#Tower">85 triples</a><a href="#Spread">Residual lines</a><a href="#Allocation">Allocation</a><a href="#Schedule">Storage intervals</a><a href="README.md">Reproduce</a></div>
</section>
