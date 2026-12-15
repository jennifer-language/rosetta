use io;
use lists;
use maps;
use regex;
use strings;

def const LIBRARIES as string init
    "des_system_lib   std synopsys std_cell_lib des_system_lib dw02 dw01 ramlib ieee\n" +
    "dw01             ieee dw01 dware gtech\n" +
    "dw02             ieee dw02 dware\n" +
    "dw03             std synopsys dware dw03 dw02 dw01 ieee gtech\n" +
    "dw04             dw04 ieee dw01 dware gtech\n" +
    "dw05             dw05 ieee dware\n" +
    "dw06             dw06 ieee dware\n" +
    "dw07             ieee dware\n" +
    "dware            ieee dware\n" +
    "gtech            ieee gtech\n" +
    "ramlib           std ieee\n" +
    "std_cell_lib     ieee std_cell_lib\n" +
    "synopsys";

# library -> the libraries it needs; a self-dependency is ignored, and a
# library only named as a dependency is added with none of its own.
func parse(text as string) as map of string to list of string {
    def deps as map of string to list of string;
    for (def line in strings.split($text, "\n")) {
        def names as list of string init regex.split('\s+', strings.trim($line));
        def lib as string init $names[0];
        if (not maps.has($deps, $lib)) {
            $deps[$lib] = [];
        }
        for (def dep in $names[1..]) {
            if ($dep == $lib) {
                continue;
            }
            $deps[$lib][] = $dep;
            if (not maps.has($deps, $dep)) {
                $deps[$dep] = [];
            }
        }
    }
    return $deps;
}

# Ready once none of its dependencies is still waiting to be compiled.
func isReady(needs as list of string, pending as map of string to list of string) as bool {
    for (def dep in $needs) {
        if (maps.has($pending, $dep)) {
            return false;
        }
    }
    return true;
}

# Kahn's algorithm, one level at a time: each line can be compiled once the
# lines above it are, and its libraries in any order.
func compileOrder(deps as map of string to list of string) as null {
    def pending as map of string to list of string init $deps;
    while (len($pending) > 0) {
        def ready as list of string;
        for (def lib in lists.sort(maps.keys($pending))) {
            if (isReady($pending[$lib], $pending)) {
                $ready[] = $lib;
            }
        }
        if (len($ready) == 0) {
            def stuck as list of string init lists.sort(maps.keys($pending));
            io.printf("cannot order: %a|sep=\" \"|open=\"\"|close=\"\"\n", $stuck);
            return;
        }
        io.printf("%a|sep=\" \"|open=\"\"|close=\"\"\n", $ready);
        for (def lib in $ready) {
            $pending = maps.delete($pending, $lib);
        }
    }
}

def libraries as map of string to list of string init parse(LIBRARIES);
compileOrder($libraries);

io.printf("\nwith dw01 depending on dw04:\n");
$libraries["dw01"][] = "dw04";
compileOrder($libraries);
