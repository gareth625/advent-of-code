from std.pathlib import Path
from std.testing import TestSuite, assert_equal

from aoc2026 import day01, day02, day03


@fieldwise_init
struct TestCase(Copyable):
    var day: String
    var part: Int
    var func: def(Path) raises thin -> Int
    var expected: Int


comptime test_cases: List[TestCase] = [
    TestCase(
        day="01",
        part=1,
        func=day01.part1,
        expected=186276,
    ),
    TestCase(
        day="01",
        part=2,
        func=day01.part2,
        expected=193050,
    ),
    TestCase(
        day="02",
        part=1,
        func=day02.part1,
        expected=11,
    ),
    TestCase(
        day="02",
        part=2,
        func=day02.part2,
        expected=33,
    ),
    TestCase(
        day="03",
        part=1,
        func=day03.part1,
        expected=30,
    ),
    TestCase(
        day="03",
        part=2,
        func=day03.part2,
        expected=1,
    ),
]


def test_part[test_case: TestCase]() raises:
    var input = Path(
        String(t"inputs/day{test_case.day}/test-input-{test_case.part}.txt")
    )
    assert_equal(test_case.func(input), test_case.expected)


def main() raises:
    var suite = TestSuite()

    comptime for test_case in test_cases:
        suite.test[test_part[test_case]]()

    suite^.run()
