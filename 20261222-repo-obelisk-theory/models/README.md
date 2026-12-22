# Candidate realizations

A model must state how it realizes theoretical roles; a simulator or target set cannot define those roles by convenience.

The current executable candidate examples live in [tools/fixtures.py](../tools/fixtures.py), with the reusable implementation in [package/src/obelisk](../package/src/obelisk/); the [studies](../studies/) hold specifications rather than implementations. Promote a model here when it is reused by more than one investigation rather than creating a generic simulation framework in advance.

A realization must declare:

- Its system boundary, component identity, time, relevant internal state and transitions.
- Its project/goal relations and the argument connecting them to the theoretical question; A is not automatically a utility function or component target.
- Inputs, actions, disturbances, resources, costs and replacement/composition operations where relevant.
- Observation/acquisition maps, missingness, uncertainty and how supplied L2 and endpoint records are obtained.
- Assumptions, comparison models, calibration versus testing data, and outcomes that would reject its intended use.

Configuration is not being offered as full state. Finite centralized preservation examples test conditional mathematical instruments; they do not establish that all systems are centralized controllers or that preservation success defines goal-directedness.

See [research selection](../research/test-discovery.md) and the [current theoretical boundaries](../theory/current.md).
