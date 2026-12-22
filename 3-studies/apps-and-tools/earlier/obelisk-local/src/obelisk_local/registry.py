"""All executable capabilities are named here. No import or reference comes from a request."""

from jsonschema import Draft202012Validator, validators

from . import (
    analysis,
    charges,
    composition,
    core,
    corpus,
    duality,
    dynamics,
    encodings,
    geometry,
    graph,
    kernel,
    links,
    memory,
    model,
    native,
    offline,
    orthogonal,
    problems,
    quantum,
    recovery,
    science,
    snapshot,
    source_adapters,
    stages,
    study,
    witness,
)
from .boundary import MAX_REQUEST, MAX_RESULT, Invalid, check_tree, encode

TOOLS = {}
for module in (
    analysis,
    core,
    corpus,
    recovery,
    model,
    charges,
    geometry,
    memory,
    composition,
    quantum,
    dynamics,
    encodings,
    duality,
    orthogonal,
    stages,
    witness,
    science,
    kernel,
    links,
    snapshot,
    source_adapters,
    study,
    native,
    offline,
    problems,
    graph,
):
    if TOOLS.keys() & module.TOOLS.keys():
        raise RuntimeError("Duplicate tool name")
    TOOLS.update(module.TOOLS)

Strict = validators.extend(
    Draft202012Validator,
    type_checker=Draft202012Validator.TYPE_CHECKER.redefine("integer", lambda checker, v: type(v) is int),
)
VALIDATORS = {name: Strict(schema) for name, (_, schema, _) in TOOLS.items()}


def dispatch(name, data):
    if type(name) is not str or name not in TOOLS:
        raise Invalid("Unknown tool. Use list to see available tools.")
    check_tree(data)
    if len(encode(data)) > MAX_REQUEST:
        raise Invalid("Encoded inputs exceed 128 KiB.")
    error = next(VALIDATORS[name].iter_errors(data), None)
    if error is not None:
        # No string interpolation of input values or unknown field names.
        path = ".".join(
            str(item)
            for item in error.absolute_path
            if isinstance(item, int) or (isinstance(item, str) and item in TOOLS[name][1]["properties"])
        )
        if error.validator == "required":
            missing = [k for k in error.validator_value if k not in error.instance]
            raise Invalid(f"Missing required field(s) at {path or 'input'}: {', '.join(missing)}.")
        raise Invalid(f"Invalid {path or 'input'} ({error.validator}). Check {name} schema.")
    result = TOOLS[name][2](data)
    if type(result) is not dict or len(encode(result)) > MAX_RESULT:
        raise Invalid("Result exceeds 100 KiB. Reduce dimensions or detail.")
    return result
