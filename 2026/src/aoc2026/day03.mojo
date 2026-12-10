from std.pathlib import Path


def part1(input: Path) raises -> Int:
    var tree = "#"
    # var ground = "."

    var rows = input.read_text().strip().splitlines()
    var grid = List[String]()

    var ncols = len(rows)
    var nrows = 0
    for row in rows:
        nrows += 1
        for column in row.strip():
            grid.append(String(column))
    var ncells = len(grid)

    print(t"Cells: {ncells}, Rows: {nrows}, Columns: {ncols}")
    print(grid)

    var squares: Int = 0
    for cell_idx in range(ncells - ncols):
        # print("-" * 8)
        # print(t"cell_idx: {cell_idx}")
        if cell_idx % ncols == ncols - 1:
            # print(t"Skipping final column: {cell_idx}, {cell_idx % ncols}")
            continue

        # For each cell in the grid, ask if there's a tree at each of the
        # square coordinates, for all side lengths up to the width of the grid
        # print(t"Max side length: {ncols - (cell_idx % ncols) - 1}")
        for side_length in range(1, ncols - (cell_idx % ncols)):
            # print("-" * 4)
            # print(t"side_length: {side_length}")

            var corner_0 = cell_idx
            var corner_1 = cell_idx + side_length
            var corner_2 = cell_idx + side_length * ncols
            var corner_3 = cell_idx + side_length * ncols + side_length

            # print(t"corner_0: {corner_0}")
            # print(t"corner_1: {corner_1}")
            # print(t"corner_2: {corner_2}")
            # print(t"corner_3: {corner_3}")

            if (corner_2 > (ncells - 1)) or (corner_3 > (ncells - 1)):
                # print(
                #     t"Skipping, corners off the end of the grid, n cells:"
                #     t" {ncells}, coordinate: ({corner_0}, {corner_1},"
                #     t" {corner_2}, {corner_3})"
                # )
                break

            # print("Checking")

            if (
                (grid[corner_0] == tree)
                and (grid[corner_1] == tree)
                and (grid[corner_2] == tree)
                and (grid[corner_3] == tree)
            ):
                # print("tree grid")
                squares += 1

            # print(t"Squares: {squares}")

    return squares


def part2(input: Path) raises -> Int:
    var tree = "#"
    # var ground = "."

    var rows = input.read_text().strip().splitlines()
    var grid = List[String]()

    var ncols = len(rows)
    var nrows = 0
    for row in rows:
        nrows += 1
        for column in row.strip():
            grid.append(String(column))
    var ncells = len(grid)

    print(t"Cells: {ncells}, Rows: {nrows}, Columns: {ncols}")
    print(grid)

    var squares: Int = 0

    return squares
