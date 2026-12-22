"""Compare the zbMATH Open SODA query with SIAM's chapter DOI inventory."""
import csv
import json
from pathlib import Path
import time
from urllib.parse import urlencode
from urllib.request import urlopen

root = Path(__file__).parent
source = "https://api.zbmath.org/v1/document/_structured_search"
matched_dois = set()
with (root / "ZbSoda.csv").open("w") as file:
    writer = csv.writer(file)
    writer.writerow(["URL","page","rank","title","zbMATH URL","source","DOI"])
    for page in range(3):
        url = source + "?" + urlencode({"Source":"Symposium on Discrete Algorithms","Year":2026,"page":page,"results_per_page":100})
        with urlopen(url, timeout=12) as response:
            outcome = json.load(response)
        status = outcome["status"]
        print(page, status["nr_total_results"], status["nr_request_results"])
        for rank, item in enumerate(outcome["result"], 1):
            links = [link.get("url","") for link in item["links"] if isinstance(link, dict)]
            dois = [u.removeprefix("https://doi.org/").lower() for u in links if u.startswith("https://doi.org/")]
            matched_dois.update(dois)
            writer.writerow([url,page,rank,item["title"]["title"],item["zbmath_url"],item["source"]["source"]," ".join(dois)])
        time.sleep(0.5)
papers = {row["DOI"] for row in json.loads((root / "soda_isbn.json").read_text())["message"]["items"] if row["type"]=="book-chapter"}
print("published chapters matched by DOI",len(papers & matched_dois),"of",len(papers))
print("DOIs still unmatched",sorted(papers-matched_dois))
