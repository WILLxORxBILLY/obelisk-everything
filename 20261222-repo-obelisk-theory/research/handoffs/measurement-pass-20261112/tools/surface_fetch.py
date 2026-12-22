#!/usr/bin/env python3
"""Pilot fetch for the surface test. Agent-written, 2026-11-12 (version 2, after the code review).
(version 3, after the recheck of the same day).
NOT RUN against any real service. It will not run without Will's word: it refuses to start unless
SURFACE_FETCH_OK=1 and a contact detail are set.

What it would fetch, and nothing else:
  1. Random draws of developed articles (at least 20,000 bytes), by the encyclopedia's own
     random-page listing; every draw is saved as it came, so the selection is recorded.
  2. The list of accounts flagged as automated (user id and name).
  3. For each candidate, in the order drawn: its revision list from the public word-history service
     (1 request). If it has 200 to 1,500 edits it is taken: its word history (1 request) and its
     revisions' tags, edit summaries and content fingerprints from the encyclopedia (up to 4 requests).
Requests go one at a time with a pause. Hard ceilings on requests and on bytes received; a cap on any
single response. Errors are logged, retried politely where the service asks, and never counted as
"too few edits": a reply is accepted only if it has the shape that kind of reply must have. A rerun
skips files already saved, and the ceilings count every run in the same folder together. A summary is
written however the run ends.
Articles are addressed by page number, so no title is put in a URL path.
It sends no personal detail other than the contact string Will chooses for the User-Agent, which the
encyclopedia's policy for automated clients asks for.

The pilot's articles are listed in pilot_pages.json. They must never be used in the test itself:
a later fetch for the test has to skip every page number in that file.

Usage:  python3 surface_fetch.py plan                 (prints what it would request; no network)
        SURFACE_FETCH_OK=1 SURFACE_CONTACT="..." python3 surface_fetch.py pilot <out_dir> [stop_after=N]
"""
import os, sys, json, time, zlib, socket, http.client, urllib.request, urllib.parse, urllib.error
from collections import Counter

WIKI_API = "https://en.wikipedia.org/w/api.php"
WHO_API = "https://wikiwho-api.wmcloud.org/en/api/v1.0.0-beta"
N_DRAWS = 6                     # random draws
PER_DRAW = 100                  # pages per draw
N_ARTICLES = 40
MIN_EDITS, MAX_EDITS = 200, 1500
MIN_BYTES_OF_TEXT = 20000
MAX_REQUESTS = 300              # every attempt counts, including retries
MAX_BYTES = 500 * 1024 * 1024   # bytes received over the network, all responses together
MAX_SINGLE = 60 * 1024 * 1024   # bytes received for any one response
MAX_SINGLE_UNPACKED = 400 * 1024 * 1024
MAX_TAG_PAGES = 4
MAX_BOT_PAGES = 8
MAX_CONSECUTIVE_FAILURES = 5
TRIES = 3
PAUSE = 1.0
BACKOFF = 20.0
TIMEOUT = 180                   # seconds for any one read
MAX_SECONDS_PER_REPLY = 600     # seconds for one whole reply
RUN_CAP = None                  # optional: stop this run after this many requests (for a first look at real replies)


class Stop(Exception):
    pass


class Fetcher:
    def __init__(self, out_dir, contact):
        self.out = out_dir; self.contact = contact
        self.state = dict(requests=0, bytes=0, cached=0, failures=0, consecutive_failures=0, stopped=None,
                          requests_all_runs=0, bytes_all_runs=0, runs=1)
        os.makedirs(out_dir, exist_ok=True)
        self.totals_path = os.path.join(out_dir, "fetch_totals.json")
        if os.path.exists(self.totals_path):               # the ceilings are for the whole pilot, not for one run
            try:
                t = json.load(open(self.totals_path))
                self.state.update(requests_all_runs=int(t["requests"]), bytes_all_runs=int(t["bytes"]), runs=int(t.get("runs", 1)) + 1)
            except (ValueError, KeyError, TypeError):
                raise SystemExit("fetch_totals.json in the output folder is unreadable; refusing to guess what earlier runs used.")
        self.log = open(os.path.join(out_dir, "fetch_log.jsonl"), "a")
        self.save_totals()

    def save_totals(self):
        tmp = self.totals_path + ".part"
        json.dump(dict(requests=self.state["requests_all_runs"], bytes=self.state["bytes_all_runs"], runs=self.state["runs"]), open(tmp, "w"))
        os.replace(tmp, self.totals_path)

    def at_ceiling(self):
        if RUN_CAP is not None and self.state["requests"] >= RUN_CAP:
            self.state["stopped"] = "this run's own limit reached"
            raise Stop()
        if self.state["requests_all_runs"] >= MAX_REQUESTS:
            self.state["stopped"] = "request ceiling reached"
            raise Stop()
        if self.state["bytes_all_runs"] >= MAX_BYTES:
            self.state["stopped"] = "byte ceiling reached"
            raise Stop()

    def note(self, **kw):
        self.log.write(json.dumps(dict(at=time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()), **kw)) + "\n"); self.log.flush()

    def _once(self, q):
        req = urllib.request.Request(q, headers={"User-Agent": f"research-client/1.0 ({self.contact})",
                                                 "Accept": "application/json", "Accept-Encoding": "gzip"})
        with urllib.request.urlopen(req, timeout=TIMEOUT) as r:
            packed = r.headers.get("Content-Encoding", "") == "gzip"
            un = zlib.decompressobj(16 + zlib.MAX_WBITS) if packed else None
            got = 0; parts = []; size = 0; t0 = time.time()
            while True:
                chunk = r.read1(1 << 16)
                if not chunk:
                    break
                got += len(chunk); self.state["bytes"] += len(chunk); self.state["bytes_all_runs"] += len(chunk)
                if got > MAX_SINGLE:
                    return None, "response larger than the cap for a single response"
                if self.state["bytes_all_runs"] > MAX_BYTES:
                    self.state["stopped"] = "byte ceiling reached"
                    raise Stop()
                if time.time() - t0 > MAX_SECONDS_PER_REPLY:
                    raise TimeoutError("reply took too long")
                data = un.decompress(chunk) if un else chunk
                size += len(data)
                if size > MAX_SINGLE_UNPACKED:
                    return None, "response larger than the cap once unpacked"
                parts.append(data)
            if un:
                parts.append(un.flush())
                if not un.eof:
                    raise zlib.error("packed reply ended early")
        return b"".join(parts), None

    @staticmethod
    def problem(d, shape):
        """Why this reply cannot be used, or None. A reply is used only if it has the shape its kind must have."""
        if not isinstance(d, dict):
            return "reply is not a JSON object"
        if d.get("success") is False:
            return f"service reported failure: {str(d.get('message'))[:200]}"
        for k in d:
            if str(k).lower() in ("error", "errors"):
                return f"service reported an error: {str(d[k])[:200]}"
        if shape == "revision list" and not isinstance(d.get("revisions"), list):
            return "reply has no list of revisions"
        if shape == "word history" and not isinstance(d.get("all_tokens"), list):
            return "reply has no list of words"
        if shape == "encyclopedia" and not isinstance(d.get("query"), dict):
            return "reply has no query part"
        return None

    def get(self, url, params, name, what, shape):
        """Returns the parsed reply, or None if this item failed (logged). Raises Stop at a ceiling."""
        path = os.path.join(self.out, name)
        if os.path.exists(path):
            try:
                d = json.load(open(path))
            except ValueError:
                d = None
            if d is not None and self.problem(d, shape) is None:
                self.state["cached"] += 1; self.state["consecutive_failures"] = 0
                return d
            os.remove(path)                                    # a saved file that is not usable is fetched again
        q = url + ("?" + urllib.parse.urlencode(params) if params else "")
        err = None
        for attempt in range(TRIES):
            self.at_ceiling()
            self.state["requests"] += 1; self.state["requests_all_runs"] += 1
            wait = PAUSE; retry = False
            try:
                try:
                    raw, err = self._once(q)
                finally:
                    self.save_totals()
                if err is None:                                # (an oversized reply is not asked for again)
                    try:
                        d = json.loads(raw)
                    except ValueError:
                        d = None; err = "reply is not JSON"; retry = True; wait = BACKOFF * (attempt + 1)   # usually a cut-short reply
                    if d is not None:
                        err = self.problem(d, shape)           # a well-formed refusal is not asked for again
                        if err is None:
                            tmp = path + ".part"
                            with open(tmp, "wb") as f:
                                f.write(raw)
                            os.replace(tmp, path)
                            self.state["consecutive_failures"] = 0
                            time.sleep(PAUSE)
                            return d
            except urllib.error.HTTPError as e:
                err = f"HTTP {e.code}"
                retry = e.code in (408, 429, 500, 502, 503, 504)
                ra = e.headers.get("Retry-After") if e.headers else None
                if ra and ra.isdigit():
                    wait = min(120.0, float(ra))
                elif retry:
                    wait = BACKOFF * (attempt + 1)
            except (OSError, http.client.HTTPException, zlib.error) as e:      # timeouts, dropped or cut-short replies, TLS faults
                err = f"{type(e).__name__}: {str(e)[:120]}"; retry = True; wait = BACKOFF * (attempt + 1)
            self.note(event="failed attempt", what=what, attempt=attempt + 1, error=err)
            time.sleep(wait)
            if not retry:
                break
        self.state["failures"] += 1; self.state["consecutive_failures"] += 1
        self.note(event="gave up", what=what, error=err)
        if self.state["consecutive_failures"] >= MAX_CONSECUTIVE_FAILURES:
            self.state["stopped"] = f"{MAX_CONSECUTIVE_FAILURES} items failed in a row"
            raise Stop()
        return None


def planned():
    return [
        f"{N_DRAWS} requests: random draws of {PER_DRAW} articles each, of at least {MIN_BYTES_OF_TEXT} bytes, by the encyclopedia's own random-page listing (each draw saved as it came)",
        f"1 to {MAX_BOT_PAGES} requests: the list of accounts flagged as automated",
        f"for each candidate, in the order drawn, until {N_ARTICLES} are taken:",
        "    1 request: its revision list from the word-history service",
        f"    if it has {MIN_EDITS} to {MAX_EDITS} edits it is taken, and then:",
        "    1 request: its word history from the word-history service",
        f"    up to {MAX_TAG_PAGES} requests: its revisions' tags, edit summaries and content fingerprints from the encyclopedia",
        f"expected total: about {N_DRAWS + 2 + N_ARTICLES * 4} to {MAX_REQUESTS} requests, depending on how many candidates fall outside the edit range",
        f"hard ceilings, counted over every run in the same folder: {MAX_REQUESTS} requests (retries included), {MAX_BYTES // (1024 * 1024)} MB received, {MAX_SINGLE // (1024 * 1024)} MB for any one reply; "
        f"one request at a time, {PAUSE} s apart; stops after {MAX_CONSECUTIVE_FAILURES} failures in a row",
        "sent with each request: the page number or standard parameters, and a User-Agent carrying the contact detail; nothing else",
    ]


def pilot(out_dir, contact, approved=False, exclude_files=()):
    """exclude_files: lists of page numbers that must not be taken (a later fetch for the test passes the
    pilot's pilot_pages.json here; the pilot itself passes nothing)."""
    local = all(u.startswith("http://127.0.0.1:") for u in (WIKI_API, WHO_API))
    if not (approved or local):
        raise SystemExit("Refusing to fetch: not approved.")
    excluded = set()
    for p in exclude_files:
        excluded.update(int(x) for x in json.load(open(p)))
    F = Fetcher(out_dir, contact)
    chosen = []; rejected = Counter(); bots_complete = False
    try:
        cands = []; seen = set()
        for k in range(N_DRAWS):
            d = F.get(WIKI_API, dict(action="query", list="random", rnnamespace=0, rnfilterredir="nonredirects",
                                     rnminsize=MIN_BYTES_OF_TEXT, rnlimit=PER_DRAW, format="json", formatversion=2),
                      f"draw_{k}.json", f"random draw {k}", "encyclopedia")
            for x in (d or {}).get("query", {}).get("random", []):
                if not isinstance(x, dict) or "id" not in x or x.get("ns", 0) != 0 or x["id"] in seen:
                    continue
                seen.add(x["id"])
                if x["id"] in excluded:
                    F.note(event="candidate", page=x["id"], decision="skipped: on the list of pages not to be used")
                    continue
                cands.append((x["id"], x.get("title", "")))
        bots = []; cont = {}
        for k in range(MAX_BOT_PAGES):
            d = F.get(WIKI_API, dict(action="query", list="allusers", augroup="bot", aulimit=500, format="json", formatversion=2, **cont),
                      f"bots_{k}.json", f"automated accounts, page {k}", "encyclopedia")
            if d is None:
                break
            bots += [dict(userid=u.get("userid"), name=u.get("name")) for u in d["query"].get("allusers", []) if isinstance(u, dict)]
            if "continue" not in d:
                bots_complete = True
                break
            cont = d["continue"]
        json.dump(bots, open(os.path.join(out_dir, "bots.json"), "w"))
        if not bots_complete:
            F.note(event="warning", what="the list of automated accounts is incomplete; a rerun will ask for it again")
        for pid, title in cands:
            if len(chosen) >= N_ARTICLES:
                break
            slug = f"p{pid}"
            revs = F.get(f"{WHO_API}/rev_ids/page_id/{pid}/", dict(editor="true", timestamp="true"), f"{slug}_rev_ids.json", f"revision list of page {pid}", "revision list")
            if revs is None:
                rejected["error"] += 1
                F.note(event="candidate", page=pid, title=title, decision="error, not counted as a size rejection")
                continue
            n = len(revs["revisions"])
            if not (MIN_EDITS <= n <= MAX_EDITS):
                rejected["too few edits" if n < MIN_EDITS else "too many edits"] += 1
                F.note(event="candidate", page=pid, title=title, edits=n, decision="outside the edit range")
                continue
            content = F.get(f"{WHO_API}/all_content/page_id/{pid}/", dict(o_rev_id="true", editor="true", token_id="true", out="true", **{"in": "true"}),
                            f"{slug}_all_content.json", f"word history of page {pid}", "word history")
            if content is None:
                rejected["error"] += 1
                F.note(event="candidate", page=pid, title=title, edits=n, decision="error on the word history")
                continue
            cont = {}; ok = True
            for part in range(MAX_TAG_PAGES):
                d = F.get(WIKI_API, dict(action="query", prop="revisions", pageids=pid, rvprop="ids|timestamp|user|userid|comment|tags|sha1|size",
                                         rvlimit=500, format="json", formatversion=2, **cont),
                          f"{slug}_tags_{part}.json", f"tags of page {pid}, part {part}", "encyclopedia")
                if d is None:
                    ok = False
                    break
                if "continue" not in d:
                    break
                cont = d["continue"]
            if not ok:
                rejected["error"] += 1
                F.note(event="candidate", page=pid, title=title, edits=n, decision="error on the tags")
                continue
            chosen.append(dict(page=pid, title=title, slug=slug, edits=n))
            F.note(event="candidate", page=pid, title=title, edits=n, decision="taken")
    except Stop:
        pass
    finally:
        F.save_totals()
        # the lists of taken pages only ever grow: a page taken on an earlier run stays taken
        sp = os.path.join(out_dir, "summary.json"); pp = os.path.join(out_dir, "pilot_pages.json")
        try:
            earlier = json.load(open(sp)).get("chosen", []) if os.path.exists(sp) else []
        except ValueError:
            earlier = []
        have = {c["page"] for c in chosen}
        chosen_all = chosen + [c for c in earlier if isinstance(c, dict) and c.get("page") not in have]
        try:
            pages = set(json.load(open(pp))) if os.path.exists(pp) else set()
        except ValueError:
            pages = set()
        pages.update(c["page"] for c in chosen_all)
        json.dump(dict(chosen=chosen_all, rejected=dict(rejected), state=F.state, automated_list_complete=bots_complete,
                       settings=dict(draws=N_DRAWS, per_draw=PER_DRAW, min_bytes=MIN_BYTES_OF_TEXT, min_edits=MIN_EDITS, max_edits=MAX_EDITS)),
                  open(sp, "w"), indent=1)
        json.dump(sorted(pages), open(pp, "w"))
        if not bots_complete:
            print("WARNING: the list of automated accounts is incomplete.")
        print("finished" if not F.state["stopped"] else f"stopped: {F.state['stopped']}", "|", F.state, "| articles taken", len(chosen), "| rejected", dict(rejected))
    return chosen, F.state


if __name__ == "__main__":
    if len(sys.argv) < 2 or sys.argv[1] == "plan":
        print("\n".join(planned()))
    elif sys.argv[1] == "pilot":
        contact = os.environ.get("SURFACE_CONTACT", "").strip()
        if os.environ.get("SURFACE_FETCH_OK") != "1" or not contact:
            raise SystemExit("Refusing to fetch: this needs Will's word (SURFACE_FETCH_OK=1) and a contact detail (SURFACE_CONTACT).")
        for a in sys.argv[3:]:
            if a.startswith("stop_after="):
                RUN_CAP = int(a.split("=", 1)[1])
        pilot(sys.argv[2], contact, approved=True)
