"""tracker #219, #224: make a commit that is the REVIEWED tree (GR4 reviewed abfd3cfc) with only this branch's
claims_register.py, so GR4's plants can be rerun unchanged without the head's later TC-047 (formal pages), which their
own planted TC-047 record collides with. Writes no branch, and nothing in the working tree: it prints the commit (a
dangling commit object; `git gc` removes it in time).

  python3 records/runs/20261113-stable-refs/fix_on_reviewed_tree.py REVIEWED FIX
"""
import os
import subprocess
import sys
import tempfile

reviewed, fix = sys.argv[1], sys.argv[2]
path = ".github/scripts/claims_register.py"
with tempfile.TemporaryDirectory() as tmp:
    env = dict(os.environ, GIT_INDEX_FILE=os.path.join(tmp, "index"))
    run = lambda *a, **k: subprocess.run(["git", *a], capture_output=True, text=True, check=True, env=env, **k).stdout.strip()
    run("read-tree", reviewed)
    blob = run("rev-parse", f"{fix}:{path}")
    run("update-index", "--cacheinfo", f"100644,{blob},{path}")
    tree = run("write-tree")
    commit = run("commit-tree", tree, "-p", reviewed, "-m",
                 f"scratch: {reviewed} with {path} from {fix} (tracker #219, #224; for GR4's plant rerun only)")
print(commit)
