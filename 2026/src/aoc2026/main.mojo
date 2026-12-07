from std.pathlib import Path

from argmojo import Parsable, Option

from aoc2026 import day01

struct Search(Parsable):
    var day: Option[Int, help="Day to run", required=True]
    var path: Option[String, help="Relative path to the input file", required=True]

    @staticmethod
    def description() -> String:
        return "Run Advent of Code Day n"

def main() raises:
    var arguments = Search.parse()

    print("-" * 8)
    print("Advent of Code 2026")
    print("\tDay: ", arguments.day.value)
    print("\tPath: ", arguments.path.value)
    print("-" * 4)

    try:
        var input = Path(arguments.path.value)

        if not input.exists():
            raise Error(t"Input file: {input} does not exist")

        if not input.is_file():
            raise Error(t"Input file: {input} is not a file")

        var day = arguments.day.value
        match day:
            case 1:
                print(t"\tDay {day}, part 1: {day01.part1(input)}")
                print(t"\tDay {day}, part 2: {day01.part2(input)}")
            case _:
                print(t"\tUnimplemented day: {day}")
    except e:
        print(e)

    print("-" * 8)
