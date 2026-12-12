use io;
use convert;

# Rotate each ASCII letter 13 places within its case; anything else passes
# through unchanged.
func rot13(s as string) as string {
    def out as string init "";
    for (def i in 0..len($s)) {
        def ch as string init $s[$i..$i + 1];
        def c as int init convert.toCodepoint($ch);
        if ($c >= 65 and $c <= 90) {
            $ch = convert.fromCodepoint(65 + ($c - 65 + 13) % 26);
        } elseif ($c >= 97 and $c <= 122) {
            $ch = convert.fromCodepoint(97 + ($c - 97 + 13) % 26);
        }
        $out = $out + $ch;
    }
    return $out;
}

def text as string init "Why did the chicken cross the road? Gb trg gb gur bgure fvqr!";
io.printf("%s\n", rot13($text));
io.printf("%s\n", rot13(rot13($text)));
