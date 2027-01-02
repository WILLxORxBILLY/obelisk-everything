from concurrent.futures import ThreadPoolExecutor
from urllib.parse import urlencode
from urllib.request import Request, urlopen
import json

queries = {
    "Zenodo exact phrase": ("https://zenodo.org/api/records", {"q": 'metadata.title:"phantom codes" OR metadata.description:"phantom qLDPC"', "size": 12}),
    "Zenodo source identifier": ("https://zenodo.org/api/records", {"q": '"2609.16542" OR "below the no-go threshold"', "size": 12}),
    "Crossref phantom title": ("https://api.crossref.org/works", {"query.bibliographic": "phantom codes quantum LDPC logical CNOT distance", "rows": 10}),
    "OpenAlex phrase": ("https://api.openalex.org/works", {"search": '"phantom codes"', "per-page": 20}),
    "GitHub repository": ("https://api.github.com/search/repositories", {"q": '"phantom code" quantum', "per_page": 15}),
    "Semantic Scholar cited by": ("https://api.semanticscholar.org/graph/v1/paper/ARXIV:2609.16542/citations", {"fields": "title,year,url,externalIds", "limit": 50}),
}

def run(item):
    name, (url, params) = item
    try:
        req = Request(url+"?"+urlencode(params), headers={"User-Agent":"research-metadata-check/1.0","Accept":"application/json"})
        with urlopen(req, timeout=12) as response:
            data = json.load(response)
        if name.startswith("Zenodo"):
            hits=data["hits"]
            return (name, hits["total"], [(d["metadata"].get("title"),d.get("links",{}).get("html")) for d in hits["hits"]])
        if name.startswith("Crossref"):
            return (name,[(x.get("title"),x.get("URL")) for x in data["message"]["items"]])
        if name.startswith("OpenAlex"):
            return (name,data["meta"]["count"],[(x["display_name"],x["id"],x.get("doi")) for x in data["results"]])
        if name.startswith("GitHub"):
            return (name,data["total_count"],[(x.get("full_name"),x.get("html_url")) for x in data["items"]])
        return (name, [(x["citingPaper"].get("title"), x["citingPaper"].get("externalIds")) for x in data.get("data",[])])
    except (OSError,ValueError,KeyError) as e:
        return (name, type(e).__name__, str(e))

with ThreadPoolExecutor(max_workers=6) as pool:
    for result in pool.map(run, queries.items()):
        print(json.dumps(result,ensure_ascii=False))
