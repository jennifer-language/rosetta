use io;
use maps;
use strings;

def const DIGITS as map of string to int init {
    "I": 1,
    "V": 5,
    "X": 10,
    "L": 50,
    "C": 100,
    "D": 500,
    "M": 1000
};

func digit(c as string) {
    if (not maps.has(DIGITS, $c)) {
        throw Error{kind: "value", message: "not a Roman digit: \"{$c}\""};
    }
    return DIGITS[$c];
}

func decode(roman as string) {
    if ($roman == "") {
        throw Error{kind: "value", message: "empty numeral"};
    }
    def total as int;
    def letters as list of string init strings.chars($roman);
    def n as int init len($letters);
    for (def i in 0..$n) {
        def v as int init digit($letters[$i]);
        if ($i + 1 < $n and $v < digit($letters[$i + 1])) {
            $total = $total - $v;
        } else {
            $total = $total + $v;
        }
    }
    return $total;
}

for (def r in ["MCMXC", "MMVIII", "MDCLXVI", "IV", "MMMCMXCIX"]) {
    io.printf("%s %d\n", $r, decode($r));
}
