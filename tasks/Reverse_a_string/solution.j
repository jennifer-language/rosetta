use io;
use lists;
use strings;

# Strings index by rune (code point), so this reverses code points.
func reverse(s as string) {
    return strings.join(lists.reverse(strings.chars($s)), "");
}

# Extra credit: keep each combining mark with the base it modifies by
# reversing graphemes (user-perceived characters) instead.
func reverseCombining(s as string) {
    return strings.join(lists.reverse(strings.graphemes($s)), "");
}

io.printf("%s\n", reverse("asdf"));
io.printf("%s\n", reverse("as\u20DDdf\u0305"));
io.printf("%s\n", reverseCombining("as\u20DDdf\u0305"));
