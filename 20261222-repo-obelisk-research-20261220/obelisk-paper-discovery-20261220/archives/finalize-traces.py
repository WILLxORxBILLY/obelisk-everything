from pathlib import Path
import collections
import csv
import hashlib
import io
import json
import re
import zipfile

HERE = Path(__file__).resolve().parent
OB = re.compile(r"obelisk|oblsk|otherness|exchange-and-reconstruction|polyhedral-context|\.codex/visualizations|/Obelisk_real",re.I)
IGN = re.compile(r"(?:/testdata/|/(?:refs?|references|source-cache|node_modules|tool-results|external|\.venv|\.lake|raw|vendor|users?/prod)/|/job-hunt|/{0,1}resum[eé](?:[.-]|/))",re.I)

stats = dict(json.loads((HERE / "screen-counts.json").read_text()))
for name in ("internal-containers", "volume-tree", "seagate-tree"):
    file=HERE / f"{name}.txt"
    if file.exists():
        stats[f"{name} final lines"]=sum(1 for _ in file.open(errors="replace"))

def keep_path(path):
    tail = path
    if path.startswith("/Volumes/"):
        tail = path.split("/",3)[-1]
        tail = re.sub(r"^OBELISK-(?:OUTSIDE-GIT|SNAPSHOT|ARCHIVE|TMP-ARCHIVE|CHECKPOINT)-[^/]+/(?:files/)?","",tail,flags=re.I)
    return bool(OB.search(tail) and not IGN.search(tail))

def rows(name):
    f=(HERE/f"{name}.csv").open()
    try:
        yield from csv.DictReader(f)
    finally:
        f.close()

def write(name, rows):
    if rows:
        with (HERE/f"{name}.csv").open("w",newline="") as f:
            w=csv.DictWriter(f,fieldnames=list(rows[0]))
            w.writeheader()
            w.writerows(rows)

status=[]
members=[]
for suffix in ("","-manifest"):
    status+=list(rows("archive-status"+suffix))
    members+=list(rows("members"+suffix))
stats["container decisions"]=len(status)
stats["container decisions by status"]=dict(collections.Counter(row["decision"] for row in status))
stats["member entries across listings"]=sum(int(row["members"]) for row in status)
stats["shortlisted members with known path"]=len(members)
stats["bounded distinct text previews"]=sum(sum(1 for _ in rows("member-previews"+suffix)) for suffix in ("","-manifest"))
stats["seagate object recoveries"]=sum(1 for _ in rows("seagate-recoveries"))

wanted_member = []
known_containers=set()
for row in members:
    combined = row["container"] + " ! " + row["member"]
    if not keep_path(row["container"]) and not keep_path(row["member"]):
        continue
    if IGN.search(row["member"]) or re.search(r"external-research|paper-writing|archive-tests|webfetch|(?:^|/)20\d\d\.\d{4,}",row["member"],re.I):
        continue
    wanted_member.append(row)
    known_containers.add(row["container"])
wanted_status=[row for row in status if row["container"] in known_containers or keep_path(row["container"])]
write("research-container-inventory",wanted_status)
write("research-member-inventory",wanted_member)

kept=[]
seen=set()
for row in rows("docs"):
    if not keep_path(row["origin"]) or row["prior_exact_or_origin"]:
        continue
    p=Path(row["path"])
    if p.suffix.lower() not in {".pdf",".tex",".ltx",".typ",".qmd",".doc",".docx",".rtf",".org",".odt",".pages"} and not re.search(r"(?:paper|manuscript|preprint|thesis|monograph|final.synthesis|working.note|unpublished)",p.name,re.I):
        continue
    if row["digest"] and row["digest"] in seen:
        continue
    if row["digest"]:
        seen.add(row["digest"])
    kept.append(row)
write("research-document-leads",kept)

# The nested originals are secondary witnesses to the manuscript lane's 17 entries.
outer=Path("/Users/will/.codex/visualizations/2026/12/12/01a26b9b-c271-7340-81c4-9c7d6d50e380/Obelisk-Collected.zip")
inner="Obelisk-Collected/originals/Obelisk-Exchange-Papers.zip"
with zipfile.ZipFile(outer) as z:
    raw=z.read(inner)
with zipfile.ZipFile(io.BytesIO(raw)) as z:
    alternate=[]
    for name in sorted(z.namelist()):
        if not re.search(r"/source/(?:0[1-9]|1[0-7])-.+\.tex$",name):
            continue
        payload=z.read(name)
        title=re.search(r"\\def\\papertitle\{([^\n]+)\}",payload.decode("utf-8")).group(1)
        alternate.append({"title":title,"archive":str(outer),"nested_archive":inner,"member":name,
                          "line":1,"sha256":hashlib.sha256(payload).hexdigest()})
assert len(alternate)==17
write("exchange-alternate-sources",alternate)

stats["retained research containers"] = len(wanted_status)
stats["retained research members"] = len(wanted_member)
stats["retained direct document leads"] = len(kept)
stats["findings"]=sum(1 for _ in rows("findings"))
(HERE / "coverage-counts.json").write_text(json.dumps(stats,indent=2,sort_keys=True)+"\n")
