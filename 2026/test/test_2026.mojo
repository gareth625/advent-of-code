from std.testing import TestSuite, assert_equal


def test_part1() raises:
    assert_equal(0, 42)


def main() raises:
    TestSuite.discover_tests[__functions_in_module()]().run()
