"""Recover immutable pre-2005 enwiki prose. Only explicitly running --fetch uses the network.

Initial --fetch queries the dated page boundaries; once manifest.json exists its oldids are pinned.
No editor metadata requested. Only cleaned prose and raw-content hashes are redistributed.
"""
from __future__ import annotations

import argparse
import hashlib
import html
import json
import re
import time
import urllib.parse
import urllib.request
from collections import Counter
from pathlib import Path

HERE = Path(__file__).resolve().parent
TITLES = ('Pluto', 'Talk:Pluto', 'Planet', 'Talk:Planet', 'Solar System')
BOUNDARY = '2004-12-31T23:59:59Z'
API = 'https://en.wikipedia.org/w/api.php'
RULE = 'prose-lines/1'


def digest(s: str) -> str:
    return hashlib.sha256(s.encode('utf-8')).hexdigest()


def api(title, oldid=None):
    fields = dict(action='query', prop='revisions', rvslots='main', rvprop='ids|timestamp|sha1|content',
                  format='json', formatversion='2', maxlag='5')
    if oldid is None:
        fields.update(titles=title, rvstart=BOUNDARY, rvlimit='1')
    else:
        fields.update(revids=str(oldid))
    url = API + '?' + urllib.parse.urlencode(fields)
    req = urllib.request.Request(url, headers={'User-Agent': 'ObeliskHistoricalText/1.0 (public historical Wikipedia text study)'})
    with urllib.request.urlopen(req, timeout=20) as response:
        payload = json.load(response)
    page = payload['query']['pages'][0]
    rev = page['revisions'][0]
    content = rev['slots']['main']['content']
    if page['title'] != title or rev['timestamp'] > BOUNDARY or (oldid and rev['revid'] != oldid):
        raise ValueError(f'unexpected title, oldid or date for {title}')
    if hashlib.sha1(content.encode()).hexdigest() != rev['sha1']:
        raise ValueError(f'content SHA1 differs from MediaWiki: {title}')
    return url, page, rev, content


def unmarkup(s):
    # Raw line is the locator, not a rendered text extraction. Cut talk signatures, including labels.
    s = re.split(r'\[\[\s*(?:User(?:[ _]talk)?\s*:|Special\s*:\s*Contributions/)', s, flags=re.I)[0]
    s = re.sub(r'(?:\(?\b\d\d?:\d\d(?:[:, ].*)?|\b(?:\d{1,3}\.){3}\d{1,3}\b.*)$', '', s)
    s = re.sub(r'<!--.*?(?:-->|$)|<ref\b[^>]*?(?:/>|>.*?(?:</ref>|$))', ' ', s, flags=re.I)
    s = re.sub(r'\[\[\s*(?:File|Image|Category):.*?\]\]', ' ', s, flags=re.I)
    for _ in range(6):
        t = re.sub(r'\{\{[^{}]*\}\}', ' ', s)
        t = re.sub(r'\[\[(?:[^\[\]|]+\|)?([^\[\]]+)\]\]', r'\1', t)
        if s == t:
            break
        s = t
    s = re.sub(r'\[(?:https?|ftp)://\S+\s*([^\]]*)\]', r'\1', s)
    s = re.sub(r'(?:https?|ftp)://\S+|<[^>]*>|\S+@\S+', ' ', s)
    s = html.unescape(s.replace("'''", '').replace("''", '').replace('&nbsp;', ' '))
    return ' '.join(s.strip(' :;*#\t\r\n-–—').split())


def extract(title, rev, content):
    rows, stats, seen = [], Counter(), set()
    table = 0
    for n, raw in enumerate(content.splitlines(), 1):
        s = raw.strip()
        if s.startswith('{|'):
            table += 1
        if table:
            if s.startswith('|}'):
                table = max(0, table - 1)
            stats['table_lines'] += 1
            continue
        if not s or s.startswith(('=', '|', '!', '{', '}', '<!--', '----', '* [http', '[[Image:', '[[File:', '[[Category:')):
            stats['markup_or_blank'] += 1
            continue
        clean = unmarkup(s)
        if len(re.findall(r"[A-Za-z]{2,}", clean)) < 10 or not re.search(r'[.!?]', clean):
            stats['short_or_nonprose'] += 1
            continue
        if any(mark in clean for mark in ('[[', ']]', '{{', '}}', '://', '@')):
            stats['unparsed_markup'] += 1
            continue
        key = digest(clean.casefold())
        if key in seen:
            stats['duplicate_in_page'] += 1
            continue
        seen.add(key)
        rows.append({'id': f"enwiki:{rev['revid']}:L{n}", 'oldid': rev['revid'], 'page': title,
                     'timestamp': rev['timestamp'], 'line': n, 'raw_line_sha256': digest(raw),
                     'text': clean, 'text_sha256': digest(clean)})
        stats['retained'] += 1
    assert sum(stats.values()) == len(content.splitlines())
    return rows, dict(sorted(stats.items()))


def fetch():
    manifest = HERE / 'manifest.json'
    prior = {p['page']: p['oldid'] for p in json.loads(manifest.read_text())['pages']} if manifest.exists() else {}
    all_rows, pages = [], []
    for i, title in enumerate(TITLES):
        if i:
            time.sleep(0.4)
        url, page, rev, content = api(title, prior.get(title))
        rows, excluded = extract(title, rev, content)
        oldid = rev['revid']
        pages.append(dict(page=title, pageid=page['pageid'], oldid=oldid, parentid=rev['parentid'],
                          timestamp=rev['timestamp'], wikitext_sha1=rev['sha1'], wikitext_sha256=digest(content),
                          oldid_url=f'https://en.wikipedia.org/w/index.php?oldid={oldid}',
                          history_url='https://en.wikipedia.org/w/index.php?' + urllib.parse.urlencode({'title': title, 'action': 'history'}),
                          line_accounting=excluded))
        all_rows.extend(rows)
        print(f"verified {title} oldid={oldid} {rev['timestamp']} retained={len(rows)}", flush=True)
    body = ''.join(json.dumps(r, sort_keys=True, ensure_ascii=False) + '\n' for r in all_rows)
    data = {'schema': 'pluto-calibration/1', 'selection': 'latest enwiki revision at or before UTC boundary per predeclared title',
            'boundary': BOUNDARY, 'extraction': RULE, 'pages': pages,
            'lines_sha256': digest(body), 'records': len(all_rows), 'license': 'English Wikipedia contributors, CC BY-SA (see oldid and contributor history per page). Excerpts cleaned as documented.'}
    if manifest.exists() and (json.loads(manifest.read_text()) != data or (HERE / 'lines.jsonl').read_text() != body):
        raise ValueError('pinned material differs; do not overwrite evidence')
    if not manifest.exists():
        (HERE / 'lines.jsonl').write_text(body, encoding='utf-8')
        manifest.write_text(json.dumps(data, indent=2, ensure_ascii=False) + '\n', encoding='utf-8')
    print('lines sha256', digest(body), flush=True)


if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--fetch', required=True, action='store_true')
    p.parse_args()
    fetch()
