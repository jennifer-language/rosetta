use io;
use strings;

# "#" is a live cell, "." a dead one. Cells beyond the edge are always dead.
func liveNeighbours(grid as list of list of string, row as int, col as int) as int {
    def n as int init 0;
    for (def r in $row - 1..$row + 2) {
        for (def c in $col - 1..$col + 2) {
            def inside as bool init $r >= 0 and $r < len($grid) and $c >= 0 and $c < len($grid[0]);
            if ($inside and not ($r == $row and $c == $col) and $grid[$r][$c] == "#") {
                $n = $n + 1;
            }
        }
    }
    return $n;
}

func nextGeneration(grid as list of list of string) as list of list of string {
    # Assignment copies, so writing to next leaves grid as it was.
    def next as list of list of string init $grid;
    for (def r in 0..len($grid)) {
        for (def c in 0..len($grid[0])) {
            def n as int init liveNeighbours($grid, $r, $c);
            if ($n == 3 or ($n == 2 and $grid[$r][$c] == "#")) {
                $next[$r][$c] = "#";
            } else {
                $next[$r][$c] = ".";
            }
        }
    }
    return $next;
}

func show(name as string, rows as list of string, generations as int) {
    def grid as list of list of string init [];
    for (def row in $rows) {
        $grid[] = strings.chars($row);
    }
    for (def g in 0..$generations) {
        io.printf("%s, generation %d\n", $name, $g);
        for (def row in $grid) {
            io.printf("%s\n", strings.join($row, ""));
        }
        $grid = nextGeneration($grid);
    }
}

show("Blinker", ["...", "###", "..."], 3);
# After four generations a glider has moved one cell down and to the right.
show("Glider", [".#...", "..#..", "###..", ".....", "....."], 5);
