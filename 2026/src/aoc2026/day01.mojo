from std.collections import Counter
from std.pathlib import Path


def part1(input: Path) raises -> Int:
    var ids = input.read_text().strip().splitlines()

    var id_count = Counter(ids)

    var result: Int = 1
    for tuple in id_count.most_common(3):
        result *= Int(String(tuple._value))

    return result


def part2(input: Path) raises -> Int:
    var ids = input.read_text().strip().splitlines()

    var id_count = Counter(ids)

    var result: Int = 1
    var n_items = len(id_count)
    var most_common = id_count.most_common(n_items)
    for i in range(n_items):
        if i >= n_items - 3:
            result *= Int(String(most_common[i]._value))

    return result
