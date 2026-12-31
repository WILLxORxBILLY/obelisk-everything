# Blueprint 09 offline atlas

Open [index.html](index.html) in a current browser with BigInt. It is self-contained. The 56-bit input is the only stored field handed to the next call. The caller chooses direction and supplies a new actor on push. The actor pins are zero on pop.

Try **Highest**, then **Apply pop** and **Push**. The returned actor has been copied into the actor input so you can replay it or change it. Try **Two orders, one effect** at depth two to see how undo distinguishes commuting histories. Select an actor under **Preorder** to inspect its offset and restore its preceding prefix.

The browser replays the gate graph decoded from `native/Joint.obl`. All 56-bit fields use integer arithmetic. Custom calls are browser replays. The separate native observations come from `evidence/push.jsonl` and `evidence/pop.jsonl`. The number of occupied codes counts effective actor words once regardless of the number of admissible starts. The saved checkpoints contain neither weights nor a rule for choosing actors.

From the Blueprint 09 directory, regenerate and verify with

```sh
python3 -B visual/build.py
python3 -B visual/check.py
```

The builder uses Python's standard library. Its only nonvisual inputs are the two native receipts, `native/Joint.obl` and `native/stimuli.json`. It emits six SVG plates and the HTML. Report 08 comparison counts come from its frozen `evidence/build.log`. The optional browser test requires Python Playwright and a Chromium executable. It blocks network access and checks the source digest, gate counts, original receipt fields, all effective one- and two-actor words on all 63 starts, fresh addresses around the 53-bit floating-point boundary, each saved word prefix, the controls, the JSON export and the responsive layout.
