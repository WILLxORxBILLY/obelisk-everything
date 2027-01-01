# Release verification · Correspondences 16

Fresh extraction with 66 members. The first run used the offline replay. The second used a newly compiled Swift adapter, d92abba Rust interpreter, Lean 4.24.0, CadQuery 2.7, Chromium and the pinned Git object stores. Both exited zero. The regenerated ZIP matched byte for byte. See [the replay guide](../Replay.md).

~~~text
66 f43acb4e80fb6fabaeb5b8d3e7c9d189e0f8eb983874deee4a42154195e52d0e
PASS triangle.txt
PASS audit.txt
PASS native.txt
PASS swift.txt
SKIP optional CORE
SKIP optional OBELISK
SKIP optional LEAN
SKIP optional REPO
SKIP optional CAD
SKIP optional BROWSER
PASS triangle.txt
PASS audit.txt
PASS native.txt
PASS swift.txt
PASS smoke.log
PASS native.txt
PASS kernel.txt
PASS negative.txt
PASS cad.txt
PASS browser.txt
PASS 133 source pins
66 f43acb4e80fb6fabaeb5b8d3e7c9d189e0f8eb983874deee4a42154195e52d0e
PASS-repacked
~~~
