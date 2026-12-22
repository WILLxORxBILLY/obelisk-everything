from pathlib import Path as P
import json,gzip,re,collections
base=P('/Volumes/Seagate/2026-11-03-192630.inprogress/Data/Users/founder/Developer/Obelisk_real')
p=next((base/'objects/7f').glob('7f3309dee5*'))
for l in gzip.open(p):
 if re.search(b'REMAINING-SCOPE|OPEN-ITEMS.md|obelisk-reconciliation-20261013T203747Z|obelisk-reconciliation-handoff-20261013T201000Z',l):print(l[:800].decode(errors='ignore'))
