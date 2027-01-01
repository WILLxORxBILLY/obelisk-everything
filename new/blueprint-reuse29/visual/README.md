# Blueprint 30 · Replaying the wiring atlas

Open [index.html](index.html) locally. The page contains its graph, controls and data. Print plates [A](wiring.svg) and [B](compiler.svg) show the lift and interval reduction separately. The atlas models labelled choices and records. It provides no physical source, activation or randomness.

* A compares binding a matching on first use of each undirected link against making a new choice on every traversal. The two tracks share the proposed choices. Undo uses the recorded link, proposed and actual choices, direction and first-use flag. Issued work counts forward and reverse traversals, six elementary actions each. Reset starts a new trial.
* B enumerates conditional multiplicities after revealing none, one or all three choice indices. Labels are counted even when the endpoints agree.
* C compares cycle-space dimensions with the rank of the returned 24-bit differences. Three separating pentagons can be replayed in A. The policy slider uses an explicit sequence of assignments with their measured ranks.
* D places a retained stop at different origins. It also runs the four-link test from `../compiler/fixtures.py` with the alternative right-vertex encoding. Each variable can choose independently, then reuse its choice. This is a distinct contract from binding one choice globally per link.

Run from this directory after generating the graph evidence in `../wiring`.

```sh
python3 -B replay.py
python3 -B replay.py --browser --shots /tmp/bp30-shots --pdf /tmp/bp30-plates.pdf
```

The first command uses Python 3 and Node.js. It checks deterministic generation against the shipped files, enumerates the unique lift, tests all two-traversal matching pairs, and checks ranks, intervals and the wiring reduction on one edge. Use `python3 -B render.py` to regenerate the HTML and both SVGs. Browser inspection additionally uses Playwright for Python and Chromium. Set `CHROMIUM` if Chromium is installed at a custom location. The optional browser run exercises the controls offline, checks narrow and wide layouts and validates plate text bounds. See [browser.log](browser.log).

