import os, json, tempfile
import probe_fetch as P   # reuses the stand-in server (runs its scenarios first; output discarded by the caller)
S, F = P.S, P.F
for pid in (304, 305):
    S.write_fetched(S.gen_article("none", 7, pid, years=5.0), P.SRC, f"p{pid}")
F.N_ARTICLES = 5; F.N_DRAWS = 1
order = [401, 301, 402, 302, 403, 303, 404, 304, 405, 305]
fails = {p: "fail" for p in order if p > 400}
o = P.scenario("RERUN-CHECK first run", {0: order}, fails)
print("RERUN-CHECK pilot_pages after first run:", json.load(open(os.path.join(o, "pilot_pages.json"))))
o = P.scenario("RERUN-CHECK same folder, nothing changed", {0: order}, fails, out=o)
print("RERUN-CHECK pilot_pages after rerun:", json.load(open(os.path.join(o, "pilot_pages.json"))))
print("RERUN-CHECK files of 305 still on disk:", sorted(f for f in os.listdir(o) if f.startswith("p305_")))
o2 = P.scenario("RERUN-CHECK list reply, first run", {0: [201] + P.GOOD}, {201: "list"})
o2 = P.scenario("RERUN-CHECK list reply, rerun", {0: [201] + P.GOOD}, {}, out=o2)
print("RERUN-CHECK saved list file:", os.path.exists(os.path.join(o2, "p201_rev_ids.json")))
o3 = P.scenario("RERUN-CHECK bots fail", {0: P.GOOD}, {}, botfail=True)
print("RERUN-CHECK bots.json:", open(os.path.join(o3, "bots.json")).read(), "| summary keys:", list(json.load(open(os.path.join(o3, "summary.json")))))
