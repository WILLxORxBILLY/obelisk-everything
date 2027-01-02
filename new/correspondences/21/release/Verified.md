# Independent clean extraction checks

Standard-library pass, complete output before the byte-identical repack.

~~~
SKIP repository pins
PASS flow
PASS event
PASS attack
PASS dual
SKIP native execution
PASS native
PASS window
PASS both
SKIP Lean
SKIP external v6 sources
~~~

Full pass, exit zero. The two native failures in the detailed log are expected negative controls.

~~~
PASS 202 repository sources
PASS flow
PASS event
PASS attack
PASS dual
PASS native
PASS window
PASS both
PASS Lean 5 declarations
PASS both v6 pins
E Rust exit 0 judgments 261 failures []
E Rust exit 2 judgments 261 failures [32]
U Rust exit 0 judgments 261 failures []
U Rust exit 2 judgments 261 failures [32]
'Bridge.product' does not depend on any axioms
'Bridge.cancel' does not depend on any axioms
'Bridge.derivative' depends on axioms: [propext]
'Bridge.actual' depends on axioms: [propext]
'Bridge.twins' depends on axioms: [propext]
~~~

Separate Chromium audit passed 120 target pairs, inverse, both twins, cancellation, playback, eight-reader case and widths 360 and 1160. The PDF has three pages.
