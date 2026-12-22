#!/usr/bin/env python3
"""Pilot fetch for the surface test. Agent-written, 2026-11-12. NOT RUN. It will not run without
Will's word: it refuses to start unless SURFACE_FETCH_OK=1 and a contact detail are set.

What it would fetch, and nothing else:
  1. A list of developed articles (at least 20,000 bytes), by fixed alphabetical starting points.
  2. The list of accounts flagged as automated.
  3. For each chosen article: its revision list and its word history from the public word-history
     service (2 requests), and its revisions' tags and edit summaries from the encyclopedia's own
     interface (up to 3 requests).
Requests go one at a time with a pause. It stops at MAX_REQUESTS or MAX_BYTES, whichever comes first.
It sends no personal detail other than the contact string Will chooses for the User-Agent, which
the encyclopedia's policy for automated clients asks for.

Usage:  python3 surface_fetch.py plan                 (prints what it would request; no network)
        SURFACE_FETCH_OK=1 SURFACE_CONTACT="..." python3 surface_fetch.py pilot <out_dir>
"""
import os, sys, json, time, urllib.request, urllib.parse

WIKI_API = "https://en.wikipedia.org/w/api.php"
WHO_API = "https://wikiwho-api.wmcloud.org/en/api/v1.0.0-beta"
PREFIXES = ["Ba", "Ch", "Do", "Fe", "Ha", "Jo", "La", "Mo", "Pe", "Ro", "Sa", "Te", "Va", "Wi"]   # fixed in advance
PER_PREFIX = 50
EVERY = 17                      # take every 17th title of the combined list
N_ARTICLES = 40
MIN_EDITS, MAX_EDITS = 200, 1500
MIN_BYTES_OF_TEXT = 20000
MAX_REQUESTS = 300
MAX_BYTES = 500 * 1024 * 1024
PAUSE = 1.0

state = dict(requests=0, bytes=0)


def planned():
    return [
        f"{len(PREFIXES)} requests: titles of articles of at least {MIN_BYTES_OF_TEXT} bytes, {PER_PREFIX} from each of {len(PREFIXES)} fixed starting points",
        "1 to 2 requests: the list of accounts flagged as automated",
        f"for each of {N_ARTICLES} articles (every {EVERY}th title; if an article has fewer than {MIN_EDITS} or more than {MAX_EDITS} edits, the next title is taken):",
        "    1 request: its revision list from the word-history service",
        "    1 request: its word history from the word-history service",
        "    up to 3 requests: its revisions' tags and edit summaries from the encyclopedia's interface",
        f"ceilings: {MAX_REQUESTS} requests, {MAX_BYTES // (1024 * 1024)} MB; one request at a time, {PAUSE} s apart",
    ]


def get(url, params, out_path, contact):
    if state["requests"] >= MAX_REQUESTS or state["bytes"] >= MAX_BYTES:
        raise SystemExit(f"ceiling reached: {state}")
    q = url + ("?" + urllib.parse.urlencode(params) if params else "")
    req = urllib.request.Request(q, headers={"User-Agent": f"research-client/1.0 ({contact})", "Accept": "application/json"})
    with urllib.request.urlopen(req, timeout=120) as r:
        data = r.read()
    state["requests"] += 1; state["bytes"] += len(data)
    with open(out_path, "wb") as f:
        f.write(data)
    time.sleep(PAUSE)
    return json.loads(data)


def pilot(out_dir, contact):
    os.makedirs(out_dir, exist_ok=True)
    log = open(os.path.join(out_dir, "fetch_log.jsonl"), "a")
    titles = []
    for p in PREFIXES:
        d = get(WIKI_API, dict(action="query", list="allpages", apfrom=p, apnamespace=0, apfilterredir="nonredirects",
                               apminsize=MIN_BYTES_OF_TEXT, aplimit=PER_PREFIX, format="json"),
                os.path.join(out_dir, f"titles_{p}.json"), contact)
        titles += [x["title"] for x in d["query"]["allpages"]]
    bots = []; cont = {}
    while True:
        d = get(WIKI_API, dict(action="query", list="allusers", augroup="bot", aulimit=500, format="json", **cont),
                os.path.join(out_dir, f"bots_{len(bots)}.json"), contact)
        bots += [u["name"] for u in d["query"]["allusers"]]
        if "continue" not in d:
            break
        cont = d["continue"]
    json.dump(bots, open(os.path.join(out_dir, "bots.json"), "w"))
    chosen = []; k = EVERY - 1
    while len(chosen) < N_ARTICLES and k < len(titles):
        t = titles[k]
        safe = urllib.parse.quote(t.replace(" ", "_"), safe="")
        slug = f"a{len(chosen):02d}"
        revs = get(f"{WHO_API}/rev_ids/{safe}/", dict(editor="true", timestamp="true"),
                   os.path.join(out_dir, f"{slug}_rev_ids.json"), contact)
        n = len(revs.get("revisions", []))
        log.write(json.dumps(dict(title=t, edits=n, kept=MIN_EDITS <= n <= MAX_EDITS)) + "\n"); log.flush()
        if not (MIN_EDITS <= n <= MAX_EDITS):
            k += 1                                         # outside the size range: take the next title in the list
            continue
        get(f"{WHO_API}/all_content/{safe}/", dict(o_rev_id="true", editor="true", token_id="true", out="true", **{"in": "true"}),
            os.path.join(out_dir, f"{slug}_all_content.json"), contact)
        cont = {}; part = 0
        while part < 3:
            d = get(WIKI_API, dict(action="query", prop="revisions", titles=t, rvprop="ids|tags|comment|user|timestamp",
                                   rvlimit=500, format="json", **cont),
                    os.path.join(out_dir, f"{slug}_tags_{part}.json"), contact)
            part += 1
            if "continue" not in d:
                break
            cont = d["continue"]
        chosen.append(t)
        k += EVERY
    json.dump(dict(chosen=chosen, state=state), open(os.path.join(out_dir, "summary.json"), "w"), indent=1)
    print("done", state, "articles", len(chosen))


if __name__ == "__main__":
    if len(sys.argv) < 2 or sys.argv[1] == "plan":
        print("\n".join(planned()))
    elif sys.argv[1] == "pilot":
        contact = os.environ.get("SURFACE_CONTACT", "").strip()
        if os.environ.get("SURFACE_FETCH_OK") != "1" or not contact:
            raise SystemExit("Refusing to fetch: this needs Will's word (SURFACE_FETCH_OK=1) and a contact detail (SURFACE_CONTACT).")
        pilot(sys.argv[2], contact)
