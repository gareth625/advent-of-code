from std.pathlib import Path

from argmojo import Parsable, Option

from aoc2026 import day01, day02, day03


struct Search(Parsable):
    var day: Option[Int, help="Day to run", required=True]
    var path: Option[
        String, help="Relative path to the input file", required=True
    ]

    @staticmethod
    def description() -> String:
        return "Run Advent of Code Day n"


def main() raises:
    var arguments = Search.parse()
    var day = arguments.day.value
    var input = Path(arguments.path.value)

    print("-" * 8)
    print("Advent of Code 2026")
    print(t"\tDay: {day}")
    print(t"\tInput: {input}")
    print("-" * 4)

    var part1: Int
    var part2: Int
    try:
        if not input.exists():
            raise Error(t"Input file: {input} does not exist")

        if not input.is_file():
            raise Error(t"Input file: {input} is not a file")

        match day:
            case 1:
                part1 = day01.part1(input)
                part2 = day01.part2(input)
            case 2:
                part1 = day02.part1(input)
                part2 = day02.part2(input)
            case 3:
                part1 = day03.part1(input)
                part2 = day03.part2(input)
            case _:
                raise Error(t"\tUnimplemented day: {day}")
    except e:
        print(e)
    else:
        print(t"\tDay {day}, part 1: {part1}")
        print(t"\tDay {day}, part 2: {part2}")

    print("-" * 8)
