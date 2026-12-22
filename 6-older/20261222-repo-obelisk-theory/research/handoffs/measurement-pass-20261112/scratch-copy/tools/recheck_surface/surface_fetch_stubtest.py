#!/usr/bin/env python3
"""Tests surface_fetch.py against a stand-in server on this machine only (127.0.0.1), serving made-up
articles with planted faults. Agent-written, 2026-11-12. Makes no request to any outside service."""
import os, sys, json, gzip, tempfile, threading, urllib.parse
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
import surface_test as S
import surface_fetch as F

SRC = tempfile.mkdtemp(prefix="stub_src_")
PAGES = list(range(101, 141))
hits = {}

def build():
    for pid in PAGES:
        years = 0.8 if pid % 7 == 0 else 5.0                    # every seventh page is too short to qualify
        art = S.gen_article("none", 7, pid, years=years, comp="wars,oldrev,split")
        S.write_fetched(art, SRC, f"p{pid}")

class H(BaseHTTPRequestHandler):
    def log_message(self, *a):
        pass
    def send(self, code, body, headers=None, packed=False):
        raw = json.dumps(body).encode() if not isinstance(body, bytes) else body
        if packed:
            raw = gzip.compress(raw)
        self.send_response(code)
        self.send_header("Content-Type", "application/json")
        if packed:
            self.send_header("Content-Encoding", "gzip")
        for k, v in (headers or {}).items():
            self.send_header(k, v)
        self.send_header("Content-Length", str(len(raw)))
        self.end_headers(); self.wfile.write(raw)
    def do_GET(self):
        u = urllib.parse.urlparse(self.path); q = dict(urllib.parse.parse_qsl(u.query))
        assert "research-client/1.0 (stub-contact)" == self.headers.get("User-Agent"), self.headers.get("User-Agent")
        hits[self.path] = hits.get(self.path, 0) + 1
        if u.path == "/w/api.php":
            if q.get("list") == "random":
                assert q["rnminsize"] == "20000" and q["rnnamespace"] == "0"
                k = sum(1 for p in hits if "list=random" in p) - 1
                n = int(q["rnlimit"])
                return self.send(200, dict(query=dict(random=[dict(id=p, ns=0, title=f"Made up {p}") for p in PAGES[k * n:(k + 1) * n]])))
            if q.get("list") == "allusers":
                if "aufrom" not in q:
                    return self.send(200, {"continue": {"aufrom": "x", "continue": "-||"}, "query": {"allusers": [{"userid": 900001, "name": "CleanerBot"}]}})
                return self.send(200, {"query": {"allusers": [{"userid": 900002, "name": "Sweeper"}]}})
            if q.get("prop") == "revisions":
                pid = int(q["pageids"]); part = int(q.get("rvcontinue", 0))
                d = json.load(open(os.path.join(SRC, f"p{pid}_tags_{part}.json")))
                if os.path.exists(os.path.join(SRC, f"p{pid}_tags_{part + 1}.json")):
                    d["continue"] = {"rvcontinue": str(part + 1), "continue": "||"}
                return self.send(200, d, packed=True)
        parts = u.path.strip("/").split("/")
        if len(parts) >= 6 and parts[-2] == "page_id":
            kind, pid = parts[-3], int(parts[-1])
            if pid % 11 == 3 and hits[self.path] == 1:
                return self.send(503, {"detail": "busy"}, {"Retry-After": "0"})
            if pid % 13 == 5:
                return self.send(200, {"success": False, "message": "Article is being processed"})
            if pid % 17 == 7:
                return self.send(404, {"detail": "not found"})
            raw = open(os.path.join(SRC, f"p{pid}_{kind}.json"), "rb").read()
            if pid % 19 == 9 and kind == "all_content":
                raw = raw[:-1] + b', "pad": "' + os.urandom(300000).hex().encode() + b'"}'
            return self.send(200, raw, packed=(kind == "all_content"))
        self.send(400, {"detail": "unknown"})

def main():
    build()
    srv = ThreadingHTTPServer(("127.0.0.1", 0), H)
    threading.Thread(target=srv.serve_forever, daemon=True).start()
    base = f"http://127.0.0.1:{srv.server_address[1]}"
    F.WIKI_API = base + "/w/api.php"; F.WHO_API = base + "/en/api/v1.0.0-beta"
    F.PAUSE = 0.0; F.BACKOFF = 0.05; F.N_DRAWS = 2; F.PER_DRAW = 20; F.N_ARTICLES = 12; F.MAX_REQUESTS = 200
    F.MAX_SINGLE = 250 * 1024
    ok = True
    def check(name, cond):
        nonlocal ok
        print(("  ok   " if cond else "  FAIL ") + name); ok = ok and cond
    out = tempfile.mkdtemp(prefix="stub_out_")
    chosen, st = F.pilot(out, "stub-contact")
    summ = json.load(open(os.path.join(out, "summary.json")))
    log = [json.loads(l) for l in open(os.path.join(out, "fetch_log.jsonl"))]
    dec = {l["page"]: l["decision"] for l in log if l.get("event") == "candidate"}
    check("twelve articles taken, in the order drawn, and the summary written", len(chosen) == 12 and len(summ["chosen"]) == 12 and st["stopped"] is None)
    check("pages too short to qualify are logged as outside the edit range", all(dec[p] == "outside the edit range" for p in dec if p % 7 == 0 and p % 13 != 5 and p % 17 != 7))
    check("a service failure and a missing page are logged as errors, never as too few edits",
          all(dec[p].startswith("error") for p in dec if p % 13 == 5 or p % 17 == 7) and summ["rejected"].get("error", 0) >= 2)
    check("a busy reply is retried and the article then taken", any(p % 11 == 3 and dec[p] == "taken" for p in dec))
    check("an oversized reply is refused and logged, not saved", all(dec[p] != "taken" and not os.path.exists(os.path.join(out, f"p{p}_all_content.json")) for p in dec if p % 19 == 9 and p % 7 and p % 13 != 5 and p % 17 != 7)
          and any(p % 19 == 9 for p in dec))
    check("automated accounts saved with user ids, across two pages of the list", [b["userid"] for b in json.load(open(os.path.join(out, "bots.json")))] == [900001, 900002])
    n1 = st["requests"]
    chosen2, st2 = F.pilot(out, "stub-contact")
    check(f"a rerun keeps the same articles and re-asks only for what failed ({n1} requests first, {st2['requests']} on the rerun)",
          [c["page"] for c in chosen2] == [c["page"] for c in chosen] and st2["requests"] <= summ["rejected"].get("error", 0) * F.TRIES + 2)
    loaded = 0; agree = checked = 0
    for c in chosen:
        art, rep = S.load_fetched(out, c["slug"]); rows = S.parse_article(art); loaded += bool(rows)
        agree += rep["editor_ids_agree"]; checked += rep["editor_ids_checked"]
    check("every taken article reads back and parses; editor ids match the encyclopedia's list", loaded == 12 and agree == checked > 0)
    out2 = tempfile.mkdtemp(prefix="stub_out2_"); F.MAX_REQUESTS = 9
    chosen3, st3 = F.pilot(out2, "stub-contact")
    check("at the request ceiling it stops, never exceeds it, and still writes the summary",
          st3["requests"] == 9 and st3["stopped"] == "request ceiling reached" and os.path.exists(os.path.join(out2, "summary.json")))
    out3 = tempfile.mkdtemp(prefix="stub_out3_"); F.MAX_REQUESTS = 200; F.MAX_BYTES = 300 * 1024
    chosen4, st4 = F.pilot(out3, "stub-contact")
    check(f"at the byte ceiling it stops within one read of the ceiling ({st4['bytes']} bytes against {F.MAX_BYTES})",
          st4["stopped"] == "byte ceiling reached" and st4["bytes"] <= F.MAX_BYTES + (1 << 16))
    F.WIKI_API = "https://example.invalid/w/api.php"
    try:
        F.pilot(tempfile.mkdtemp(), "stub-contact"); refused = False
    except SystemExit:
        refused = True
    check("without approval it refuses any address that is not this machine", refused)
    print("STUB TEST", "passed" if ok else "FAILED")
    return ok

if __name__ == "__main__":
    sys.exit(0 if main() else 1)
