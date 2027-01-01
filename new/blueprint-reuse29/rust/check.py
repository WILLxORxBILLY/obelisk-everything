"""Build and check the standalone Rust panel. Python counts by left subsets."""
import argparse
import csv
import io
import pathlib
import subprocess
import tempfile

HERE = pathlib.Path(__file__).resolve().parent

def verify(tsv):
    data = csv.DictReader(io.StringIO(tsv.decode()), delimiter="\t")
    graphs = 0
    for left in range(3):
        for right in range(4):
            for adj in range(1 << (left*right)):
                edges = adj.bit_count()
                n = left+right
                d = n+edges
                # For each chosen left subset every untouched right vertex
                # may be included independently.
                count = 0
                for s in range(1 << left):
                    blocked = 0
                    for i in range(left):
                        if (s >> i) & 1:
                            blocked |= (adj >> (right*i)) & ((1 << right)-1)
                    count += 1 << (right-blocked.bit_count())
                expected = (left, right, adj, edges, d, 3**d, count, count%2,
                            4*d+n+2*edges, 8*d+32*edges)
                assert tuple(map(int, next(data).values())) == expected
                graphs += 1
    assert graphs == 104 and next(data, None) is None

def main():
    if not __debug__:
        raise ValueError("Assertions must be enabled")
    parser = argparse.ArgumentParser()
    parser.add_argument("--record",action="store_true",help="regenerate the replay files")
    args = parser.parse_args()
    with tempfile.TemporaryDirectory() as temp:
        exe = pathlib.Path(temp)/"panel"
        out = pathlib.Path(temp)/"graphs.tsv"
        subprocess.run(["rustc","--edition=2021","-C","overflow-checks=yes","-O",
                        HERE/"Reuse.rs","-o",exe],check=True)
        log = subprocess.check_output([exe,out])
        tsv = out.read_bytes()
    verify(tsv)
    for name, payload in [("graphs.tsv",tsv),("replay.log",log)]:
        dest = HERE/name
        if args.record:
            dest.write_bytes(payload)
        assert dest.read_bytes() == payload
    print(log.decode(),end="")

if __name__ == "__main__":
    main()
