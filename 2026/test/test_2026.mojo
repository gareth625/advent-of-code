from std.pathlib import Path
from std.testing import TestSuite, assert_equal

from aoc2026 import day01

def test_day01_part1() raises:
    var input = Path("inputs/day01/test-input.txt")
    assert_equal(day01.part1(input), 186276)

def test_day01_part2() raises:
    var input = Path("inputs/day01/test-input.txt")
    assert_equal(day01.part2(input), 193050)

def main() raises:
    TestSuite.discover_tests[__functions_in_module()]().run()
