<section id="lab">
<div class="labtop"><span class="logo">OBELISK <em>/</em> 05</span><span>ACQUISITION STUDIES · V</span><a href="#proof">Theorems ↓</a></div>
<div class="hero"><h1>What survives the delay?</h1><p>Two stations must answer a question after the inputs disappear. How much memory can they save if they know which questions are likely?</p></div>
<div class="nav" aria-label="Studies">
<button data-view="0" class="active">01 &nbsp; Memory</button>
<button data-view="1">02 &nbsp; Clock</button>
<button data-view="2">03 &nbsp; 85 settings</button>
<button data-view="3">04 &nbsp; Signal</button>
<button data-view="4">05 &nbsp; Price</button>
</div>
<div class="work">
 <div class="stage">
  <div class="bar"><strong id="charttitle">Total acquisition cost</strong><button type="button" id="home">Reset view</button></div>
  <div id="drawing"><svg id="scene" xmlns="http://www.w3.org/2000/svg" role="img" aria-label="Interactive projected three-dimensional data. Drag to rotate."></svg><div id="tip" hidden></div></div>
  <div class="foot"><span>Drag to rotate · arrow keys to tilt</span><button id="vector">Vector SVG</button><button id="raster">8K PNG</button></div>
  <div class="detail" id="detail"></div>
 </div>
 <aside>
  <div class="ctrl" id="panel0">
    <div class="slider"><label for="degree">Menu size <output id="mout"></output></label><input id="degree" type="range" min="2" max="8" value="8"></div>
    <div class="steps"><button id="few">3 choices</button><button id="all">All 255</button></div>
    <label>Price unit <select id="unit"><option value="1">Per row</option><option value="175927">Whole run</option></select></label>
  </div>
  <div class="ctrl" id="panel1" hidden>
    <div class="slider"><label for="menu">Menu size <output id="menuout"></output></label><input id="menu" type="range" min="2" max="8" value="4"></div>
    <div class="slider"><label for="offset">Starting group <output id="offsetout"></output></label><input id="offset" type="range" min="0" max="254" value="30"></div>
    <div class="steps"><button id="prev">− 1</button><button id="play">Play rows</button><button id="next">+ 1</button></div>
  </div>
  <div class="ctrl" id="panel2" hidden>
    <div class="slider"><label for="setting">Common setting <output id="setout"></output></label><input id="setting" type="range" min="1" max="85" value="24"></div>
    <div class="slider"><label for="mask">Question number <output id="maskout"></output></label><input id="mask" type="range" min="1" max="255" value="79"></div>
    <label>Colors <select id="shade"><option value="line">Setting</option><option value="parity">Error sign</option></select></label>
  </div>
  <div class="ctrl" id="panel3" hidden>
    <div class="slider"><label for="mixture">Settings mixed <output id="mixout"></output></label><input id="mixture" type="range" min="1" max="85" value="1"></div>
    <div class="steps"><button id="single">One</button><button id="some">Five</button><button id="every">All 85</button></div>
    <div class="slider"><label for="start">First setting <output id="startout"></output></label><input id="start" type="range" min="1" max="85" value="1"></div>
  </div>
  <div class="ctrl" id="panel4" hidden>
    <div class="slider"><label for="micro">Entropy price ratio <output id="microval"></output></label><input type="range" id="micro" min="0" max="20" step=".01" value="10"></div>
    <div class="steps"><button id="low">Lower</button><button id="mid">Middle</button><button id="high">Higher</button></div>
  </div>
  <div id="stats" aria-live="polite"></div><div id="legend"></div>
 </aside>
</div>
<div class="readout"><div id="headline"></div><div id="description"></div></div>
<div class="links"><a href="#Ladder">Seven probability caps</a><a href="#Clock">Public schedule</a><a href="#Reader">Fixed reader</a><a href="#Labels">85 settings</a><a href="#Lock">Price proof</a><a href="README.md">Reproduce</a></div>
</section>
