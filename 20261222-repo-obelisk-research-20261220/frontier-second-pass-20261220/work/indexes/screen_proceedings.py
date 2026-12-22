"""Screen the publisher-deposited SODA and ISIT 2026 title indexes."""
from collections import Counter
import csv
from html import unescape
import json
from pathlib import Path
import re

directory = Path(__file__).parent
signals = {
    "APW resolvability": r"resolvability|soft[- ]covering|quantum (channel|state).{0,32}(?:simulat|compression)|fixed.point of quantum channel",
    "Wyner, Sibson, M18": r"wyner|sibson|common information|common randomness|gray.wyner|subadditive information measures|channel synthesis|distributed (?:synthesis|simulation)|r[ée]nyi (?:divergence|mutual|condition|entropy)|chain rule|positive partial transpose|sandwiched",
    "SSD CSS": r"(?:self.dual|automorphism|permutation|symplectic|orthogonal).{0,30}(?:CSS|code|stabilizer)|(?:CSS|stabilizer).{0,30}(?:self.dual|automorphism|permutation|symplectic|orthogonal)|CSS code|logical (?:gate|group)|fold.transversal",
    "Phase retrieval, tomography": r"phase[- ]retrieval|phaseless|phase recovery|pauli tomograph|tomograph|spectrum estimation|pauli measurement|state discrimination",
    "Fisher, Gaussian, moments": r"fisher information|lyapunov equation|commutator|quantum metrology|homodyne|fermioni[cs]|hypercontract|majorana|moment problem",
    "Pauli, Bell, memory": r"magic square|non.local gam|bell (?:inequal|sampling)|self.test|pauli|clifford|anticommut|contextuali|ghz|greenberger|quantum memor|nondemolition|monitored quantum|stabilizer",
    "Adaptive diagnosis": r"noisy quer|feedback cod|channel with feedback|binary symmetric channel|bsc with|noisy (?:binary )?search|adaptive (?:sensing|testing|hypothesis|inference|quer)|active (?:simple )?hypothesis|twenty questions|active sensing|noisy diagnosis",
    "Geometry, parity, circuits": r"hadamard matri|cross.polytope|nested polytop|non.negative rank|simplex embed|quadrics?\b|supersaturation|cut enumerator|maximum cuts?|hamming (?:sphere|layer)|krawtchouk|multiplicative complexity|xor.and|fourier (?:weight|degree)|hamiltonian cycle|boolean circuit lower",
    "Dynamics, inverse, topology": r"koopman|lumpab|lumping|closure of (?:moment|observ)|exact closure|finite.time prediction|markov parameter|reversible (?:autom|comput|simulat)|transfer function|identifiab|inverse heat|hypergraph reconstruction|binary tomography|hemispher|borromean|dic?k?graaf|gauging|braided fusion|topological order",
}
restricted_topics = re.compile(r"cryptanal|cryptograph|cryptosystem|trapdoor|discrete log|encryption|secret key|wiretap|privacy amplification|zero.knowledge|security reduction|\bsecure\b", re.I)

def clean(text):
    return re.sub(r"\s+", " ", re.sub(r"<[^>]+>", "", unescape(text))).strip()

def citations(row):
    return "; ".join(f"{a.get('given', '')} {a.get('family', '')}".strip() for a in row.get("author", []))

with (directory / "Proceedings.csv").open("w") as all_records, (directory / "ProceedingsHits.csv").open("w") as hit_records:
    all_writer = csv.writer(all_records)
    hit_writer = csv.writer(hit_records)
    columns = ["venue", "doi", "paper", "pages", "authors", "topic hits"]
    all_writer.writerow(columns)
    hit_writer.writerow(columns)
    for filename, venue in [("soda_isbn.json", "SODA"), ("isit_exact.json", "ISIT")]:
        report = json.loads((directory / filename).read_text())["message"]
        outcomes = Counter()
        numbers = []
        for row in sorted(report["items"], key=lambda row: row["DOI"]):
            doi = row["DOI"]
            title = clean(row.get("title", [""])[0])
            if venue == "SODA":
                paper = row["type"] == "book-chapter"
            else:
                paper = not re.match(r"(?i)^(ISIT 2026\b|2026 IEEE International Symposium on Information Theory \(ISIT\)$)", title)
            if paper:
                numbers.append(int(doi.rsplit(".",1)[-1]))
            outcomes["papers" if paper else "ancillary"] += 1
            flags = []
            if paper and not restricted_topics.search(title):
                flags = [name for name, query in signals.items() if re.search(query, title, re.I)]
            if paper and restricted_topics.search(title):
                outcomes["lexically excluded"] += 1
            output = [venue, f"https://doi.org/{doi}", title, row.get("page", ""), citations(row), " | ".join(flags)]
            all_writer.writerow(output)
            if flags:
                hit_writer.writerow(output)
                outcomes["hits"] += 1
        print(venue, "registered", report["total-results"], "read", len(report["items"]), dict(outcomes))
        print(venue, "paper DOI integer suffix range", min(numbers), max(numbers), "missing", sorted(set(range(min(numbers), max(numbers) + 1)) - set(numbers)))
