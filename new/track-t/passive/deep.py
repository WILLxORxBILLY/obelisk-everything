"""Optional larger tower certificate. Uses about 5 GB of working space."""

from residual import certificate, here, json

if __name__ == "__main__":
    d = certificate(243, bits=6)
    assert d["eta"] == d["first_rank"] == 4
    print(d)
    (here / "deep.json").write_text(json.dumps(d, indent=1) + "\n")
