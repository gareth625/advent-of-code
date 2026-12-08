from std.pathlib import Path


def _distance(program: StringSpan) raises -> Int:
    var from_ = "r"
    var distance = 0
    for to in program:
        var to_s = String(to)
        match (from_, to_s):
            case ("r", "o"):
                distance += 1
            case ("r", "y"):
                distance += 2
            case ("r", "g"):
                distance += 3
            case ("r", "b"):
                distance += 4
            case ("r", "v"):
                distance += 5
            case ("r", "r"):
                distance += 6
            case ("o", "y"):
                distance += 1
            case ("o", "g"):
                distance += 2
            case ("o", "b"):
                distance += 3
            case ("o", "v"):
                distance += 4
            case ("o", "r"):
                distance += 5
            case ("o", "o"):
                distance += 6
            case ("y", "g"):
                distance += 1
            case ("y", "b"):
                distance += 2
            case ("y", "v"):
                distance += 3
            case ("y", "r"):
                distance += 4
            case ("y", "o"):
                distance += 5
            case ("y", "y"):
                distance += 6
            case ("g", "b"):
                distance += 1
            case ("g", "v"):
                distance += 2
            case ("g", "r"):
                distance += 3
            case ("g", "o"):
                distance += 4
            case ("g", "y"):
                distance += 5
            case ("g", "g"):
                distance += 6
            case ("b", "v"):
                distance += 1
            case ("b", "r"):
                distance += 2
            case ("b", "o"):
                distance += 3
            case ("b", "y"):
                distance += 4
            case ("b", "g"):
                distance += 5
            case ("b", "b"):
                distance += 6
            case ("v", "r"):
                distance += 1
            case ("v", "o"):
                distance += 2
            case ("v", "y"):
                distance += 3
            case ("v", "g"):
                distance += 4
            case ("v", "b"):
                distance += 5
            case ("v", "v"):
                distance += 6
            case _:
                raise Error(t"Invalid transition from {from_} to {to}")

        from_ = to_s

    return distance


def part1(input: Path) raises -> Int:
    var program = input.read_text().strip().splitlines()[0]

    return _distance(program)



def part2(input: Path) raises -> Int:
    var program = input.read_text().strip().splitlines()[0]

    var grouped : Dict[String, String] = {
        "r": String(),
        "o": String(),
        "y": String(),
        "g": String(),
        "b": String(),
        "v": String()
    }
    for move in program:
        grouped[String(move)] += String(move)

    var new_program = String()
    for colour in ["r", "v", "b", "g", "y", "o"]:
        new_program += grouped[colour]

    return _distance(new_program)
