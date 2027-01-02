"""Trusted Python callers may use run(tool, arguments) for in-process calculation."""

__version__ = "1.6.0"


def run(tool: str, arguments: dict) -> dict:
    from .boundary import check_tree
    from .registry import dispatch
    from .repeat import repeat

    check_tree(arguments)
    return repeat(dispatch, tool, arguments)
