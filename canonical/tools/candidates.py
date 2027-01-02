"""Exhaust the fixed-sum false frames and matching paths in dimension four."""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations


def linear_form(mask, value):
    return (mask & value).bit_count() % 2


def extend_false_frames(prefix, span, dimension, candidate):
    """Choose every prefix independent with the candidate, then close the sum."""
    if len(prefix) == dimension - 1:
        final = candidate
        for value in prefix:
            final ^= value
        yield (*prefix, final)
        return
    for value in range(1 << dimension):
        if value not in span:
            yield from extend_false_frames(
                (*prefix, value), span | {value ^ z for z in span}, dimension, candidate
            )


def main():
    dimension, candidate = 4, 1
    frames = list(extend_false_frames((), {0, candidate}, dimension, candidate))
    assert len(frames) == 1344 and all(candidate not in frame for frame in frames)
    settings_checked = 0
    for width in (1, 2):
        prefix_length = dimension - width - 1
        prefixes = [defaultdict(Counter) for _ in range(prefix_length)]
        for frame in frames:
            for k, table in enumerate(prefixes):
                table[frame[:k]][frame[k] ^ candidate] += 1

        def matches(value, masks):
            return all(linear_form(mask, value) == 0 for mask in masks)

        for masks in combinations(range(1, 1 << dimension), width):
            for table in prefixes:
                for counts in table.values():
                    assert len(set(counts.values())) == 1
                    favorable = sum(count for value, count in counts.items() if matches(value, masks))
                    assert Fraction(favorable, sum(counts.values())) >= Fraction(1, 2 ** (width + 1))
            disjoint = sum(all(not matches(value ^ candidate, masks) for value in frame)
                           for frame in frames)
            assert Fraction(disjoint, len(frames)) <= (
                1 - Fraction(1, 2 ** (width + 1))
            ) ** prefix_length
            settings_checked += 1
    print(f'{len(frames)} actual false frames, {settings_checked} linear settings.')
    print('Conditional prefix collision and full-setting miss bounds verified exactly.')


if __name__ == '__main__':
    main()
