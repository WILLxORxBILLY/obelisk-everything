"""Check documented zbMATH Open structured predicates with title and DOI controls."""
import csv
import json
from pathlib import Path
import time
from urllib.error import HTTPError
from urllib.parse import urlencode
from urllib.request import urlopen

checks = [
    ("APW preprint", {"arXiv ID": "2306.12416"}),
    ("CSS preprint", {"arXiv ID": "2609.19250"}),
    ("CSS preprint title", {"Title": "Achieving the limits of automorphism gates"}),
    ("CSS deposited version", {"DOI": "10.5281/zenodo.23762201"}),
    ("CSS deposited concept", {"DOI": "10.5281/zenodo.23762200"}),
    ("Ribbons preprint", {"arXiv ID": "2601.18516"}),
    ("Ribbons ISIT DOI", {"DOI": "10.1109/ISIT62367.2026.11653695"}),
    ("C-Q ISIT DOI", {"DOI": "10.1109/ISIT62367.2026.11654151"}),
    ("ISIT source", {"Source": "2026 IEEE International Symposium on Information Theory (ISIT)", "Year": "2026"}),
    ("SODA source", {"Source": "Symposium on Discrete Algorithms", "Year": "2026"}),
    ("SODA tomography DOI", {"DOI": "10.1137/1.9781611978971.120"}),
    ("SODA compiled games DOI", {"DOI": "10.1137/1.9781611978971.51"}),
    ("M08 related source", {"Anywhere": '"Wyner common information" "pairwise independent"'}),
    ("M14 primary open question", {"arXiv ID": "2405.08352"}),
]
path = Path(__file__).with_name("ZbStructured.csv")
with path.open("w") as handle:
    writer = csv.writer(handle)
    writer.writerow(["label","url","HTTP","status","total","first returned records"])
    for label, params in checks:
        url = "https://api.zbmath.org/v1/document/_structured_search?" + urlencode({**params, "results_per_page": 5})
        try:
            with urlopen(url, timeout=9) as response:
                code = response.status
                data = json.load(response)
        except HTTPError as error:
            code = error.code
            data = json.load(error)
        except Exception as error:
            code = "request-error"
            data = {"detail": str(error)}
        status = data.get("status") or {}
        records = data.get("result") or []
        titles = " | ".join((row.get("title") or {}).get("title","") for row in records)
        writer.writerow([label,url,code,status.get("execution") or data.get("detail"),status.get("nr_total_results"),titles])
        handle.flush()
        time.sleep(0.5)
