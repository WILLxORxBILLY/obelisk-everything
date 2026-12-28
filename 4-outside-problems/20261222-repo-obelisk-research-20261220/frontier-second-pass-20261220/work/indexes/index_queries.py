"""Run exact and thematic bibliographic controls against public zbMATH Open."""
from datetime import datetime, timezone
import csv
import json
from pathlib import Path
import re
import time
from urllib.error import HTTPError
from urllib.parse import urlencode, urlsplit
from urllib.request import Request, urlopen

directory = Path(__file__).parent
queries = {
    "soda-volume-control": "doi:10.1137/1.9781611978971",
    "soda-proceedings-test": 'so:"Symposium on Discrete Algorithms" py:2026',
    "isit-proceedings-test": 'so:"IEEE International Symposium on Information Theory" py:2026',
    "wyner-1975-control": "doi:10.1109/TIT.1975.1055346",
    "classical-cq-positive-control": 'ti:"Resolvability of classical-quantum channels"',
    "apw-journal-control": "doi:10.1142/S0219749924400136",
    "rank-resolvability": 'ti:resolvability (ab:rank | ti:quantum)',
    "partial-trace-phrase": '"channel resolvability" "partial trace"',
    "quantum-output-synthesis": '"quantum channel" "minimum rank" "output"',
    "koh-preprint-control": "arxiv:2609.19250",
    "kornstein-exact-control": "doi:10.5281/zenodo.23762201",
    "css-logical-groups": '"self-dual CSS" "permutation group"',
    "css-symplectic-quotient": '"CSS codes" "permutation" "symplectic"',
    "noisy-parity-interior": '"common information" "noisy parity"',
    "wyner-multivariate": '"Wyner" "common information" "multivariate"',
    "wyner-parity": '"common information" "parity" "binary"',
    "sibson-chain-rule": '"Sibson" "chain rule"',
    "sandwiched-entangled-reference": '"sandwiched Rényi" "entangled reference"',
    "fisher-resolvent": '"Fisher information" "commutator"',
    "quantum-css-general": 'ti:"CSS codes" ti:automorphism',
    "phase-retrieval-bilinear": '"phase retrieval" "symmetric bilinear forms"',
    "extremal-simplex": '"cross-polytope" "simplex" "cube"',
    "bitstream-delayed": '"binary shifts" "Toeplitz"',
    "adaptive-four": '"feedback" "four messages" "binary symmetric channel"',
    "adaptive-noisy": '"noisy twenty questions" "adaptive"',
    "attribute-lumping": '"lumpability" "exact" "affine"',
    "pauli-rigidity": '"linear constraint system" "Pauli" "dimension"',
    "fermionic-multientropy": '"multi-entropy" fermion',
}

def read(url):
    request = Request(url, headers={"User-Agent": "Codex bibliography audit", "Accept": "application/json,text/html"})
    try:
        with urlopen(request, timeout=10) as response:
            return response.status, response.url, response.read()
    except HTTPError as error:
        return error.code, error.url, error.read()
    except (OSError, TimeoutError) as error:
        return "error", url, repr(error).encode()

def clock():
    return datetime.now(timezone.utc).strftime("%Y-%m-%d %H:%M:%S")

def titles(b):
    text = b.decode("utf-8", errors="replace")
    found = re.search(r"<title[^>]*>(.*?)</title>", text, re.I | re.S)
    return " ".join(found.group(1).split()) if found else ""

with (directory / "IndexAccess.csv").open("w") as access_file:
    access = csv.writer(access_file)
    access.writerow(["service", "control", "original URL", "final URL", "HTTP", "page title", "UTC"])

    direct_checks = [
        ("Scholar", "APW exact title", "https://scholar.google.com/scholar?" + urlencode({"q": '"Quantum soft-covering lemma with applications to rate-distortion coding, resolvability and identification via quantum channels"'})),
        ("MathSciNet", "APW exact DOI", "https://mathscinet.ams.org/mathscinet/search/publications.html?" + urlencode({"pg1": "ALLF", "s1": "10.1142/S0219749924400136"})),
        ("AMS mref", "Public reference resolver landing", "https://www.ams.org/mref"),
    ]
    for name, label, url in direct_checks:
        status, last, raw = read(url)
        if name == "Scholar":
            target = urlsplit(last)
            last = f"{target.scheme}://{target.netloc}{target.path}"
        print(name, status, last, titles(raw), flush=True)
        access.writerow([name, label, url, last, status, titles(raw), clock()])
        if name != "Scholar":
            (directory / f"access-{name.split()[0].lower()}.html").write_bytes(raw)
        access_file.flush()

with (directory / "ZbQueries.csv").open("w") as outfile, (directory / "ZbHits.csv").open("w") as hitfile:
    out = csv.writer(outfile)
    hits = csv.writer(hitfile)
    out.writerow(["query name", "syntax", "URL", "http", "status", "result count", "records read", "UTC"])
    hits.writerow(["query name", "rank", "record ID", "year", "title", "source", "stable URL", "primary article links"])
    for key, search in queries.items():
        u = "https://api.zbmath.org/v1/document/_search?" + urlencode({"search_string": search, "results_per_page": 12})
        status, last, raw = read(u)
        count = 0
        outcome = ""
        records = []
        try:
            result = json.loads(raw)
            info = result.get("status", {})
            outcome = info.get("execution", "")
            count = info.get("nr_total_results")
            records = result.get("result") or []
            for n, item in enumerate(records, 1):
                title = item.get("title") or {}
                source = item.get("source") or {}
                links = item.get("links") or []
                links = [link.get("url") or link.get("id") or "" for link in links if isinstance(link, dict)]
                hits.writerow([key, n, item.get("identifier"), item.get("year"), title.get("title"), source.get("source"), item.get("zbmath_url"), " ".join(links)])
        except (ValueError, TypeError):
            outcome = titles(raw) or "Unparsed response"
        out.writerow([key, search, u, status, outcome, count, len(records), clock()])
        print(key, status, count, len(records), outcome, flush=True)
        outfile.flush()
        hitfile.flush()
        time.sleep(0.5)
