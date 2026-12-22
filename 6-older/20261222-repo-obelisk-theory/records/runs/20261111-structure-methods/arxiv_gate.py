#!/usr/bin/env python3
"""A shared gate so that several agents together keep arXiv's crawl delay (agent-written).

Run this immediately before EVERY request to an arXiv host (arxiv.org, ar5iv.org,
ar5iv.labs.arxiv.org, export.arxiv.org). It blocks until at least GAP seconds have
passed since any agent's last grant, then records the grant and returns. Standard
library only. State lives in STATE_DIR, outside the repository.

Usage: python3 arxiv_gate.py STATE_DIR
"""
import os
import sys
import time

GAP = 16.0


def main():
    state = sys.argv[1]
    os.makedirs(state, exist_ok=True)
    lock = os.path.join(state, "gate.lock")
    stamp = os.path.join(state, "last_grant")
    while True:
        try:
            os.mkdir(lock)  # atomic: only one holder
            break
        except FileExistsError:
            try:  # break a lock left by a dead process
                if time.time() - os.path.getmtime(lock) > 120:
                    os.rmdir(lock)
            except OSError:
                pass
            time.sleep(0.5)
    try:
        last = 0.0
        if os.path.exists(stamp):
            try:
                last = float(open(stamp).read().strip())
            except ValueError:
                last = 0.0
        wait = last + GAP - time.time()
        if wait > 0:
            time.sleep(wait)
        with open(stamp, "w") as f:
            f.write(repr(time.time()))
        print("granted at %s after waiting %.1f s" % (time.strftime("%H:%M:%SZ", time.gmtime()), max(wait, 0.0)))
    finally:
        os.rmdir(lock)


if __name__ == "__main__":
    main()
