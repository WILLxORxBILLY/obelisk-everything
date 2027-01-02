# Source pins

Integration base: `main` at `8de022d471f67a481a2bd96e3844c7040e960a61`.

Native fixture: `canonical/fixture/closure.obl` blob `61e941cfec76eb8e1aba7cdbd48153cb2ecb959b`.

Interpreter: `20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/engine.rs` blob `d7515b8f130382cca19cd0f55c6add988dd3f433`.

Dictionary: `20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/dictionary.rs` blob `f90e680f86cae83f91f48a853acbfba78f0382bb`.

Locked primitives: `20261222-repo-obelisk-v6/core/Obelisk/Primitives.lean` blob `88f36300e8c5ad53771be93e4cd168790d6fdbff`.

Ray theorem: `20261222-repo-obelisk-v6/core/Obelisk/ScaleGauge.lean` blob `fb70d42f4d8d31dbbdc57eee57b3925442470ddf`.

Shared port: `20261222-repo-obelisk-v6/core/ObeliskV6/Forms/SharedPort.lean` blob `d771da0e21eadb464ca5e9faf01cdf7ff622bb78`.

Study blobs at publication:

| Path | Blob |
|---|---|
| `PROOF.md` | `361231463c1022c8b579f4ad3ecee82e368f4649` |
| `README.md` | `da62a2c029f3ce49ebf84d96cfebd75726ae9e6e` |
| `replay.py` | `fcfc0e71d281bd82cf70b6f16ec3a5954223c060` |
| `independent.py` | `61698bbf484dd0a5121fd3b28d8c584d4e90d3ed` |
| `lean-axioms.lean` | `705a79a8d01fbc43e082dd949f3bf7985cd97340` |
| `native/chart-from-coordinates.obl` | `8b059420fe8110e4322d0d445dab38a6477fde71` |
| `native/chart-not-from-native.obl` | `8b9f38557f2959e2b3293b5bb3cb4b1cfdc6340f` |
| `native/four-cases.obl` | `a5e2cb2c86434a12dc65c647d04a6e9dbe5ce543` |
| `native/native-forced.obl` | `ca4c56df82920aa886517ef459d5426dc73ee60f` |
| `native/occurrence-babble.obl` | `6545fc143330dd1d0cf67163fde0c2d88b7da85e` |
| `native/shared-port.obl` | `8211b7e03ea5d373ce55caafb968f8495a515e60` |
| `native/twins-geometry.obl` | `d415efea11986208365222b5194614910b8075c2` |
| `native/c76-e-characters.obl` | `927b843e32a57da22768e12c057de987678e940f` |
| `receipts/late.json` | `a8d0aabea5edfa936543edbb933fd7d4e247ccde` |

Late sources replayed here, not merged from the research tip:

| Source | Pin |
|---|---|
| Joint tip with CXII | `e76da6c9593dbd30141918ca8a35d957b09b7799` |
| CXI | `6006c51d16b7f64932d4c579025ce610288aeb84` |
| CX | `5864902648f066ac789aeb3f4c5eec7b26de1730` |
| CIX source cited by main | `c88fc9ea609354816efe8aaa7490ff4f06cf26b8` |

Replay command: `python3 -B new/force-geometry-claim/replay.py` with Rust 1.88.0, Python 3.12, and Lean 4.36.0.

Claim status of this branch: finite-rust judgments on the stated banks, including the CXII character compiler, plus Lean kernel checks of the cited geometry and shared-port theorems. The four-profile twin bank does not force withheld `IsCell` labels. The conical chart and C76 twist selection remain outside these runs.
