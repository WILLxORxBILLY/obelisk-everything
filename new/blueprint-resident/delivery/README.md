# Blueprint 17 · Replaying the same-resident comparison

Download the [illustrated report](Report-17.html), [execution atlas](../visual/index.html) and [five mathematical plates](Plates-17.pdf). Both HTML files work offline. The atlas compares simulated paths with the recorded native runs. It cannot authenticate physical wiring.

The [ZIP](Obelisk-Resident-17.zip) contains the [source checkpoint](https://github.com/WILLxORxBILLY/obelisk-everything/tree/5bab5e52a567a0387c8975a3c3b890026a2d35ce/new/blueprint-resident), full inputs to the historical compiler replay, receipts, proofs and the illustrated edition. It has 328 entries and 1,986,018 bytes. The SHA-256 digest is `f3c39d006abae3b233d40b82e322ef57a2f07d0b0469901d56d11e25a48ced1d`.

From this directory in a checkout run

```sh
sha256sum -c SHA256SUMS
python3 -B check.py
```

These checks compare the 192 study files, 119 historical inputs, 25 dependency receipts, program sources and the [independent replay output](extracted.log). For a fresh execution unzip into a clean directory and follow [REPLAY.md](../REPLAY.md) inside the study. Toolchains, Cargo dependencies and the browser must be available separately. The independent build used the extracted sources and a fresh target directory. Its output agrees byte for byte with the [original log](../evidence/replay.log).

The report's source attachment and delivery assumptions are part of the experimental contract. The checks run the unchanged interpreter on versioned data. No hardware or autonomous scheduler is claimed.
