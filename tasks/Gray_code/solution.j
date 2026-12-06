use io;

# Binary reflected Gray code on non-negative ints. >> fills with the sign
# bit, so both functions refuse a negative number instead of looping.
func grayEncode(n as int) {
    if ($n < 0) {
        throw Error{kind: "value", message: "negative: {$n}"};
    }
    return $n ^ ($n >> 1);
}

func grayDecode(g as int) {
    if ($g < 0) {
        throw Error{kind: "value", message: "negative: {$g}"};
    }
    def n as int init $g;
    def shift as int init $g >> 1;
    while ($shift != 0) {
        $n = $n ^ $shift;
        $shift = $shift >> 1;
    }
    return $n;
}

io.printf("DEC,   BIN =>  GRAY => DEC\n");
for (def n in 0..32) {
    def g as int init grayEncode($n);
    io.printf(
        "%d|pad=3, %d|base=2|pad=5|fill=0 => %d|base=2|pad=5|fill=0 => %d|pad=2\n",
        $n,
        $n,
        $g,
        grayDecode($g));
}
