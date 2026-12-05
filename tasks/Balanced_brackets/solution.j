use io;
use lists;
use strings;

func balanced(s as string) {
    def depth as int;
    for (def i in 0..len($s)) {
        if ($s[$i..$i + 1] == "[") {
            $depth = $depth + 1;
        } else {
            $depth = $depth - 1;
            if ($depth < 0) {
                return false;
            }
        }
    }
    return $depth == 0;
}

func verdict(s as string) {
    if (balanced($s)) {
        return "OK";
    }
    return "NOT OK";
}

func brackets(n as int) {
    def s as string init strings.replicate("[", $n) + strings.replicate("]", $n);
    return strings.join(lists.shuffle(strings.chars($s)), "");
}

for (def s in ["", "[]", "][", "[][]", "][][", "[[][]]", "[]][[]"]) {
    io.printf("\"%s\" %s\n", $s, verdict($s));
}
for (def n in 0..6) {
    def s as string init brackets($n);
    io.printf("\"%s\" %s\n", $s, verdict($s));
}
