"""Recheck of surface_fetch.py v2 (a copy) against a stand-in server on 127.0.0.1 only. No outside requests."""
import os, sys, json, gzip, time, socket, tempfile, threading, traceback, urllib.parse
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
import surface_test as S
import surface_fetch as F

TMP = os.environ["TMPDIR"]
SRC = tempfile.mkdtemp(prefix="src_", dir=TMP)
GOOD = [301, 302, 303]
for pid in GOOD:
    S.write_fetched(S.gen_article("none", 7, pid, years=5.0), SRC, f"p{pid}")

MODE = {}          # pid -> fault for its revision list
DRAWS = {}         # draw number -> list of pids
BOTFAIL = [False]
SEEN_UA = set(); SEEN_HEADERS = set(); PATHS = []


class Hd(BaseHTTPRequestHandler):
    protocol_version = "HTTP/1.1"
    def log_message(self, *a):
        pass
    def raw(self, code, body, extra=None):
        self.send_response(code)
        for k, v in (extra or {}).items():
            self.send_header(k, v)
        self.end_headers(); self.wfile.write(body); self.wfile.flush()
    def js(self, code, obj, packed=False):
        b = json.dumps(obj).encode() if not isinstance(obj, bytes) else obj
        h = {"Content-Type": "application/json"}
        if packed:
            b = gzip.compress(b); h["Content-Encoding"] = "gzip"
        h["Content-Length"] = str(len(b))
        self.raw(code, b, h)
    def do_GET(self):
        SEEN_UA.add(self.headers.get("User-Agent")); SEEN_HEADERS.update(self.headers.keys()); PATHS.append(self.path)
        u = urllib.parse.urlparse(self.path); q = dict(urllib.parse.parse_qsl(u.query))
        if u.path == "/w/api.php":
            if q.get("list") == "random":
                k = sum(1 for p in PATHS if "list=random" in p) - 1
                return self.js(200, dict(query=dict(random=[dict(id=p, ns=0, title=f"T{p}") for p in DRAWS.get(k, [])])))
            if q.get("list") == "allusers":
                if BOTFAIL[0]:
                    return self.js(503, {"x": 1})
                return self.js(200, {"query": {"allusers": [{"userid": 900001, "name": "CleanerBot"}]}})
            if q.get("prop") == "revisions":
                pid = int(q["pageids"]); part = int(q.get("rvcontinue", 0))
                d = json.load(open(os.path.join(SRC, f"p{pid}_tags_{part}.json")))
                if os.path.exists(os.path.join(SRC, f"p{pid}_tags_{part + 1}.json")):
                    d["continue"] = {"rvcontinue": str(part + 1), "continue": "||"}
                return self.js(200, d)
        parts = u.path.strip("/").split("/")
        kind, pid = parts[-3], int(parts[-1])
        m = MODE.get(pid) if kind == "rev_ids" else None
        if m == "list":
            return self.js(200, [{"id": 1}])
        if m == "Error":
            return self.js(200, {"Error": "The article you are trying to request does not exist"})
        if m == "noreviskey":
            return self.js(200, {"article_title": "x", "success": True})
        if m == "fail":
            return self.js(200, {"success": False, "message": "not processed"})
        if m == "chunked_cut":
            self.send_response(200); self.send_header("Content-Type", "application/json"); self.send_header("Transfer-Encoding", "chunked"); self.end_headers()
            self.wfile.write(b"20\r\n" + b'{"revisions": [{"id": 1, "edit' + b"\r\n"); self.wfile.flush()
            self.close_connection = True; return
        if m == "length_cut":
            body = json.dumps({"revisions": [], "success": True}).encode()
            self.send_response(200); self.send_header("Content-Length", str(len(body) + 500)); self.end_headers()
            self.wfile.write(body[:10]); self.wfile.flush(); self.close_connection = True; return
        if m == "gzip_cut":
            body = gzip.compress(json.dumps({"revisions": [{"id": i} for i in range(300)], "success": True}).encode())[:-30]
            return self.raw(200, body, {"Content-Encoding": "gzip", "Content-Length": str(len(body))})
        if m == "slow":
            time.sleep(3); return self.js(200, {"revisions": [], "success": True})
        if m == "drip":
            body = json.dumps({"revisions": [], "success": True}).encode()
            self.send_response(200); self.send_header("Content-Length", str(len(body))); self.end_headers()
            for ch in body:
                self.wfile.write(bytes([ch])); self.wfile.flush(); time.sleep(0.4)
            return
        p = os.path.join(SRC, f"p{pid}_{kind}.json")
        if not os.path.exists(p):
            return self.js(404, {"detail": "nf"})
        return self.js(200, open(p, "rb").read())


srv = ThreadingHTTPServer(("127.0.0.1", 0), Hd)
threading.Thread(target=srv.serve_forever, daemon=True).start()
base = f"http://127.0.0.1:{srv.server_address[1]}"
F.WIKI_API = base + "/w/api.php"; F.WHO_API = base + "/en/api/v1.0.0-beta"
F.PAUSE = 0.0; F.BACKOFF = 0.01; F.N_DRAWS = 2; F.PER_DRAW = 10; F.N_ARTICLES = 3; F.MAX_REQUESTS = 100


def scenario(name, draws, mode, botfail=False, out=None, timeout=None):
    DRAWS.clear(); DRAWS.update(draws); MODE.clear(); MODE.update(mode); BOTFAIL[0] = botfail; PATHS.clear()
    if timeout:
        F.TIMEOUT = timeout
    out = out or tempfile.mkdtemp(prefix="o_", dir=TMP)
    t0 = time.time()
    try:
        chosen, st = F.pilot(out, "stub-contact")
        res = f"chosen={[c['page'] for c in chosen]} state={ {k: st[k] for k in ('requests', 'failures', 'stopped')} }"
    except Exception as e:
        res = f"CRASH {type(e).__name__}: {str(e)[:80]}"
    summ = json.load(open(os.path.join(out, "summary.json"))) if os.path.exists(os.path.join(out, "summary.json")) else None
    print(f"--- {name} ({time.time() - t0:.1f} s)\n    {res}\n    summary written: {summ is not None}; rejected: {summ and summ['rejected']}")
    F.TIMEOUT = 180
    return out


print("[stdout of the fetch script itself is interleaved below]")
scenario("rev list is a JSON list, not an object", {0: [201] + GOOD}, {201: "list"})
o = scenario("rev list is an error object without success:false", {0: [202] + GOOD}, {202: "Error"})
scenario("rev list object without a revisions key", {0: [203] + GOOD}, {203: "noreviskey"})
scenario("chunked reply cut short", {0: [204] + GOOD}, {204: "chunked_cut"})
scenario("reply shorter than its stated length", {0: [205] + GOOD}, {205: "length_cut"})
scenario("gzip stream cut short", {0: [206] + GOOD}, {206: "gzip_cut"})
scenario("slow reply beyond the timeout (timeout set to 1 s)", {0: [207] + GOOD}, {207: "slow"}, timeout=1)
scenario("drip-fed reply, each byte inside the timeout (timeout 1 s)", {0: [208] + GOOD}, {208: "drip"}, timeout=1)
scenario("draws return the same pages twice", {0: GOOD[:2], 1: GOOD[:2]}, {})
scenario("automated-account list fails", {0: GOOD}, {}, botfail=True)
# rerun: five permanently failing candidates, each separated by a page saved on the first run
F.N_ARTICLES = 3
d = {0: [401, 301, 402, 302, 403, 303]}
o = scenario("first run: three failing candidates interleaved with three good ones", d, {401: "fail", 402: "fail", 403: "fail"})
F.N_ARTICLES = 5
d2 = {0: [401, 301, 402, 302, 403, 303], 1: [404, 405, 309]}
# draw 1 was not asked for on the first run? it was (N_DRAWS=2); make the second draw's file absent to force a fresh draw
os.remove(os.path.join(o, "draw_1.json"))
o = scenario("rerun with a larger target: failures interleaved with cached successes", d2, {401: "fail", 402: "fail", 403: "fail", 404: "fail", 405: "fail"}, out=o)
print("User-Agent strings seen:", SEEN_UA)
print("Request header names seen:", sorted(SEEN_HEADERS))
