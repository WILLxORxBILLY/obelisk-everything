# Repair without a stored objective

[Prior cycle](RENEWAL.md) · [Lean proofs](Protection.lean) · [Charge checks](protection.py) · [Full replay](protection-full.log)

## What is being protected?

In the exchange-symmetric cycle the two relative views alternate together between 01 and 10. An error flips one of the four comparison answers immediately before contact. This is one logical answer shared by the two wings of a participant. It can model the earlier missed correction, which supplies 11,01 in place of 01,01. The test asks for the precise undisturbed next phase, including its orientation. A temporary loss can occur before contact. Restoration is measured at the completed round.

The unchanged interaction permanently loses the full reciprocal event after any such flip (Renewal.broken and Protection.exposed). Dependence does not force repair.

## A sufficient extra interaction

Give each self answer of 1 one unit of positive activity and each other answer of 1 one unit of negative activity. Opposite units cancel. Saturate each surviving sign at one and present the result to both sides before the original interaction. Ties give 00. Equivalently, for views (i,j) and (k,l) compute the ordinary integer difference

    D = (i+k) − (j+l).

The shared response is (1[D>0], 1[D<0]). Exchanging participants leaves it unchanged. Exchanging the two channels exchanges the response. No clock phase, previous state, reward, error flag or desired sign is supplied. The cancellation and common response are extra dynamics chosen for this experiment. They encode competition between channels. The previous binary turn law does not derive them.

Healthy inputs give D=±2. Each flip changes D by exactly one, so its sign survives. In the missed-correction example 11,01 gives D=−1. The common response is 01. The original interaction then delivers 10,10, restoring the scheduled phase. When undisturbed the added stage leaves each view unchanged. Protection.repeated proves the same output sequence for arbitrary choices of zero or one flip per round, by induction. The error parameter enters only the disturbance, never the update.

The raw charge implementation adds the opposite centre to both wings when changing their self answer and the local centre to both when changing their other answer. Each adjustment toggles exactly one channel because B(x,y)=1 and B(x,x)=B(y,y)=0. Equal increments cancel in each triple's total. The supplied-centre test passes all 720 ordered cases. In 576 the table also selects both centres anonymously. The exception is 11 paired with 01 in either order. The affected triangle then has identical cross rows. Thus the missed-correction example specifically requires retaining access to the relevant centre or an equivalent resource.

## Sharp boundaries

* **Nonlinearity.** Any affine binary first output insensitive to flipping each of four independent coordinates at one phase has zero linear part. It cannot alternate between phases. Protection.no_affine rules out every affine four-answer update for this exact task.
* **Ambiguity.** Two deletions can turn either healthy phase into 00,00. By Obelisk.recovery_iff_constant_on_fibres the two required next phases collide there. Exactly two auxiliary labels recover the phase on this fibre (double_loss). This disproves universal two-flip correction from the four answers.
* **Reversibility.** For either phase the clean input and four single flips are five distinct inputs with one corrected output. By Obelisk.recovery_iff_constant_on_fibres exactly five auxiliary labels are necessary and sufficient to recover that input from the corrected output (history). This counts distinguishable records for one round. It does not construct a physical sink for the information. The visible update is many-to-one. A closed reversible realization must preserve the differences elsewhere.

The response is functional error correction. The construction establishes neither a preference for survival nor spontaneous formation of the added dynamics.
