# Release verification

SHA-256 of the portable ZIP

    c43c2f47a2f398db9abd84f22f6eb9ea4e6797b44bd2d60acd4b76bc9e4f756b

Two independent extraction roots, 44 payloads plus SHA256SUMS in each. Both rebuilt archives matched byte for byte. The portable run passed with the external variables unset. Full replay passed on the second extraction with all external inputs. Browser controls passed on the second extraction. [Commands and scope](../Replay.md).

~~~text
PASS 258 repository sources
PASS factory
PASS shorten
PASS return_test
PASS echo
PASS panel
PASS sign
PASS native
PASS Lean 9 declarations
PASS both v6 pins
PASS four prior PDF byte digests
PASS overlap, 510 tree selections, recurrences, cost curves and both widths
~~~

See [native judgments](../native.txt), [Lean dependencies](../lean.txt), [exact echo check](../echo.txt) and the other pinned transcripts. This is a software receipt.
