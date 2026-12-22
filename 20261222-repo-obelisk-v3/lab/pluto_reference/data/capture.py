#!/usr/bin/env python3
"""Optional Wikimedia re-retrieval; the bundled fixtures need no network.
Usage: python3 capture.py --package PATH_TO_ORIGINAL_ZIP --out NEW_DIRECTORY
Only GETs to Wikipedia. --resume verifies saved request URLs and bytes before reuse.
"""
import argparse
import csv
from datetime import datetime, timezone
import gzip
import hashlib
import io
import json
from pathlib import Path
import re
import time
from urllib.error import HTTPError
from urllib.parse import urlencode
from urllib.request import Request, urlopen
from zipfile import ZipFile

SOURCE_ZIP_SHA256 = 'ae2d64d0e6f22760627fca8a458157ac6a95ce040ce27f16f5577fa6c5c7cb7b'
UA = 'ObeliskHistoricalRevisionResearch/1.0 (read-only public-source verification; https://github.com/WILLxORxBILLY)'
WIKI = 'https://en.wikipedia.org/w/api.php'
WINDOWS = {'vote': ('2006-08-14', '2006-09-04'), 'flyby': ('2015-07-10', '2015-07-19')}
CONTROLS = [96479788, 390276146, 390308721, 390323300, 96479865, 390325340, 209557067]

def sha(data):
    return hashlib.sha256(data).hexdigest()

def selected(archive):
    """Union of the original pin lists, seven talk controls, and prespecified contrast snapshots."""
    with ZipFile(archive) as z:
        lead = [r['revid'] for r in json.loads(z.read('wiki/revisions.json'))]
        context = list(map(int, re.findall(r'oldid=(\d+)\)',z.read('context-evidence.md').decode())))
        activity = list(csv.DictReader(io.StringIO(z.read('activity.csv').decode())))
    # No ranking by wording: last surviving save on or before the end of these UTC dates,
    # restricted to the metadata window (this is not necessarily a save ON that date).
    extra = []
    for win, titles, dates in [('flyby', ['Pluto','New Horizons'], ['2015-07-13','2015-07-14','2015-07-18']),
                               ('vote', ['Solar System','Ceres (dwarf planet)'], ['2006-08-23','2006-08-24'])]:
        for title in titles:
            for day in dates:
                pool = [r for r in activity if r['window']==win and r['current_title']==title and r['timestamp'][:10]<=day]
                if pool:
                    r = max(pool,key=lambda r:(r['timestamp'],int(r['oldid'])))
                    extra.append({'window':win,'page':title,'end_utc_date':day,'oldid':int(r['oldid'])})
    ids = list(dict.fromkeys(lead + context + CONTROLS + [r['oldid'] for r in extra]))
    return activity, ids, extra

def acquire(archive, out, resume=False):
    if sha(archive.read_bytes()) != SOURCE_ZIP_SHA256: raise ValueError('Unrecognized original package')
    if out.exists() and not resume: raise ValueError('Output directory must be new (or use --resume)')
    out.mkdir(parents=True,exist_ok=resume)
    log = out / 'requests.jsonl'
    cached={e['file']:e for e in map(json.loads,log.read_text().splitlines())} if resume and log.is_file() else {}
    def get(key, url):
        file=key+'.gz'
        if file in cached:
            e=cached[file]; data=gzip.decompress((out/file).read_bytes())
            if e['requested_url']!=url or e['sha256_uncompressed']!=sha(data) or e['http_status']!=200:
                raise ValueError('Invalid cache receipt: '+file)
            return data
        if (out/file).exists(): raise ValueError('Orphaned fixture: '+file)
        stamp = datetime.now(timezone.utc).isoformat(timespec='seconds')
        try:
            resp=urlopen(Request(url,headers={'User-Agent':UA,'Accept-Encoding':'identity'}),timeout=35)
        except HTTPError as err:
            resp=err
        with resp:
            data=resp.read(); status=resp.status
            file=key+'.gz'; (out/file).parent.mkdir(parents=True,exist_ok=True)
            (out/file).write_bytes(gzip.compress(data,mtime=0))
            event={'file':file,'requested_url':url,'final_url':resp.geturl(),'retrieved_at_utc':stamp,
                   'http_status':status,'content_type':resp.headers.get('Content-Type'),
                   'server_date':resp.headers.get('Date'),'bytes':len(data),'sha256_uncompressed':sha(data)}
        with log.open('a',encoding='utf-8') as fp: print(json.dumps(event,ensure_ascii=False),file=fp)
        print(f"{key}: HTTP {status}, {len(data)} bytes",flush=True)
        if status!=200: raise RuntimeError(f'{key}: HTTP {status}; no retry')
        return data
    meta, ids, _ = selected(archive)
    for k in range(0,len(ids),4):
        group=ids[k:k+4]; key=f'wiki/content-{k//4+1:02}.json'
        q=dict(action='query',format='json',formatversion=2,prop='revisions',revids='|'.join(map(str,group)),rvprop='ids|timestamp|sha1|content',rvslots='main')
        body=json.loads(get(key,WIKI+'?'+urlencode(q)))
        got={r['revid'] for p in body['query']['pages'] for r in p['revisions']}
        if got!=set(group): raise ValueError(f'Missing or unexpected content: {group}, {got}')
        time.sleep(.45)
    print('STAGE pinned-text complete',flush=True)
    pages=list(dict.fromkeys((int(r['pageid']),r['current_title']) for r in meta))
    for pid,title in pages:
        for win,(start,end) in WINDOWS.items():
            q=dict(action='query',format='json',formatversion=2,prop='revisions',pageids=pid,rvprop='ids|timestamp|sha1',rvstart=start+'T00:00:00Z',rvend=end+'T00:00:00Z',rvdir='newer',rvlimit=500,maxlag=5)
            for batch in range(1,51):
                key=f'wiki/meta-{pid}-{win}-{batch:02}.json'
                o=json.loads(get(key,WIKI+'?'+urlencode(q)))
                if 'error' in o: raise ValueError(o['error'])
                if o['query']['pages'][0]['pageid']!=pid: raise ValueError('Page ID mismatch')
                time.sleep(.4)
                if 'continue' not in o: break
                q.update(o['continue'])
            else: raise ValueError('Pagination limit')
    print('STAGE activity-metadata complete',flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--package',type=Path,required=True); ap.add_argument('--out',type=Path,required=True)
    ap.add_argument('--resume',action='store_true',help='reuse verified responses in --out')
    args=ap.parse_args(); acquire(args.package,args.out,args.resume)
