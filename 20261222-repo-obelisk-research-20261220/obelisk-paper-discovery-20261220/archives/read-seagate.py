from pathlib import Path
import csv
import gzip
import hashlib
import io
import json
import re
import sys

HERE = Path(__file__).resolve().parent
SOURCE = Path("/Volumes/Seagate/2026-11-03-192630.inprogress/Data/Users/founder/Developer/Obelisk_real")
CATALOG = SOURCE / "catalog/documents.jsonl"
PICKS = {32759,32958,116410,117681,117694,118400,118978,119029,119074,119134,119155,119167,119180,119200,119528,119585,119662,119759,119805,120155,120177,120200,120211,120588,120619,120706,125736,130280}
PICKS |= set(map(int,sys.argv[1:]))
ALLOWED = re.compile(r"/(?:obelisk-experiments-20261012|obelisk-two-channel-synthesis-20261019|obelisk-overnight-1564856301371134074|obelisk-envelope-assault-20261019-r2|obelisk-session-seal-2026-09-23-v2)/",re.I)

def main():
    proofs = HERE / "recovered-seagate"
    proofs.mkdir(exist_ok=True)
    with (HERE / "seagate-recoveries.csv").open("w",newline="") as f:
        w=csv.writer(f)
        w.writerow(["catalog","catalog_line","original_path","object","sha256","bytes","verified_recovery"])
        for line_number,line in enumerate(CATALOG.open(),1):
            if line_number not in PICKS: continue
            data=json.loads(line)
            src=data["source"]
            if not ALLOWED.search(src) or not src.lower().endswith(".md") or data["bytes"] > 100_000:
                continue
            obj=SOURCE/data["object"]
            if not obj.is_file():
                print("unavailable",line_number,src)
                continue
            with gzip.open(obj,"rb") as ff: payload=ff.read(100_001)
            if len(payload)!=data["bytes"] or hashlib.sha256(payload).hexdigest()!=data["sha256"]:
                print("mismatch",line_number,src)
                continue
            target=proofs/f"{line_number}-{Path(src).name}"
            if not target.exists():
                target.write_bytes(payload)
            w.writerow([CATALOG,line_number,src,obj,data["sha256"],len(payload),target])
            body=payload.decode("utf-8","replace")
            print(line_number,src)
            for n,text in enumerate(body.splitlines()[:85],1):
                if text.strip() and (text.startswith("#") or n<=13 or ("verdict" in text.lower() and len(text)<160)):
                    print(f"  {n:3} {text[:320]}")

if __name__ == "__main__":
    main()
