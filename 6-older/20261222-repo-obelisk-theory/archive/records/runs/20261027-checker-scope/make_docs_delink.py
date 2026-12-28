# tracker #41: PROPOSAL ONLY (not applied to the repository). Rewrites each Markdown link whose target leaves the
# repository into plain text naming the canonicle path, in the four documents the in-repository checker flags.
# Usage: python3 -I make_docs_delink.py <checkout root>   (edits that checkout; run it on a scratch clone)
import os, posixpath, re, sys
root = sys.argv[1]
docs = ["README.md", "design/PROGRAM-DESIGN-SOURCES.md", "package/src/README.md", "theory/RECONCILIATION-20261020.md"]
link = re.compile(r"\[([^\]]+)\]\(([^)\s]+)\)")
for doc in docs:
    path = os.path.join(root, doc)
    text = open(path, encoding="utf-8").read()
    def repl(m):
        target = m.group(2).split("#")[0]
        resolved = posixpath.normpath(posixpath.join(posixpath.dirname(doc), target))
        if not resolved.startswith("../") or "://" in target:
            return m.group(0)
        return f"{m.group(1)} (canonicle `oversight/{resolved[3:]}`, not in this repository)"
    new, _ = link.subn(repl, text)
    open(path, "w", encoding="utf-8").write(new)
    print(doc, "out-of-repository links rewritten:", len(link.findall(text)) - len(link.findall(new)))
