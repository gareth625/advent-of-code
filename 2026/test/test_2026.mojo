from std.pathlib import Path
from std.testing import TestSuite, assert_equal

from aoc2026 import day01, day02


@fieldwise_init
struct TestCase(Copyable):
    var day: String
    var part1: def(Path) raises thin -> Int
    var part1_expected: Int
    var part2: def(Path) raises thin -> Int
    var part2_expected: Int


def get_test_cases() -> List[TestCase]:
    return [
        TestCase(
            day="01",
            part1=day01.part1,
            part1_expected=186276,
            part2=day01.part2,
            part2_expected=193050,
        ),
        TestCase(
            day="02",
            part1=day02.part1,
            part1_expected=11,
            part2=day02.part2,
            part2_expected=33,
        ),
    ]


def test_part() raises:
    var test_cases = get_test_cases()
    for test_case in test_cases:
        var input_1 = Path(
            String(t"inputs/day{test_case.day}/test-input-1.txt")
        )
        assert_equal(test_case.part1(input_1), test_case.part1_expected)

        var input_2 = Path(
            String(t"inputs/day{test_case.day}/test-input-2.txt")
        )
        assert_equal(test_case.part2(input_2), test_case.part2_expected)


def main() raises:
    TestSuite.discover_tests[__functions_in_module()]().run()
