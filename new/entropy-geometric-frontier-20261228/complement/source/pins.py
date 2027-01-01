"""Witness archive, exact member bytes and visible line windows. No archived code execution."""
from hashlib import sha256
from io import BytesIO
from subprocess import check_output
from zipfile import ZipFile
assert __debug__
pin="2927c299f7af64086ca1e3372cb32d4aeb477bd7"
alg="4e55549d9fce8b6c72efdcfde647feca1faec91a"
zipname="5-conversations/20261223-drive-recovery-syntheses/Codex-Obelisk-all-recoverable-breakthrough-passages-20261222.zip"
base="recovery-20261228/reports/"
def report(key,b):
    print(sha256(b).hexdigest(),key)
    return b
def blob(path,r=pin):
    ref=r+":"+path
    return report(ref,check_output(["git","show",ref]))
def lines(b,checks):
    w=b.decode().splitlines(keepends=True)
    for start,stop,word in checks:
        bound="".join(w[start-1:stop])
        assert stop<=len(w)and word in bound
        report("  L"+str(start)+"-"+str(stop),bound.encode())
lines(blob("algorithm-20261223/ALGORITHM.md",alg),[
    (377,406,"the passage does not define the cap"),(1283,1336,"Step 2b")])
lines(blob("2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/SharedPorts.lean"),
      [(62,74,"def crossH")])
lines(blob(base+"RECOVERED-THREADS.md.parts/0002.part"),[
    (7919,7947,"absolute self-"),(7949,7974,"two consecutive admissible rim"),(8263,8293,"cylinder cap")])
lines(blob(base+"Codex-verbatim-load-bearing-excerpts.md"),[
    (245,286,"PT(I-P)TP"),(507,544,"6:48 AM")])
lines(blob(base+"Codex-midnight-to-morning-breakthrough-chain.md"),[(1,28,"F09")])
with ZipFile(BytesIO(blob(zipname)))as z:
    def member(name,checks):
        name="sources/SRC-"+name+".md"
        data=report(name,z.read(name))
        assert name.split("-")[1]==sha256(data).hexdigest()[:16]
        lines(data,checks)
    member("1d550a35ee745fa0-Fork-0527-to-0547-reconstruction",[
        (1,5,"gaps"),(143,188,"4,788"),(259,344,"999-to-1"),(346,381,"both marginals"),
        (389,433,"arcsin(1/8)"),(435,471,"clock"),(721,764,"G00621")])
    member("ec1d908caac8eb23-Native-rate-Fork-geometry-and-pivot",[
        (341,399,"port"),(502,568,"intermediate expressions also fitting")])
    member("ba071b67a961e252-Fork-pre6AM-load-bearing-supplement",[
        (189,261,"calibration correction"),(275,311,"No finished output is rescaled")])
    member("c88918d811690ab7-Fork-load-bearing-excerpts-sprint30",[
        (37,118,"independently reconstructing"),(149,180,"6:48 AM"),(188,206,"excludes exact zero-depth"),
        (288,324,"smaller depth")])
