use io;

# Arguments are evaluated before a call, so x(x) is wrapped in a function to
# delay it (the strict form of Y, also called Z). No function here refers to
# itself by name.
func y(f as func) as func {
    def half as func init func(x as func) as func {
        return $f(func(n as int) as int {
            return $x($x)($n);
        });
    };
    return $half($half);
}

def factorial as func init y(func(self as func) as func {
    return func(n as int) as int {
        if ($n < 2) {
            return 1;
        }
        return $n * $self($n - 1);
    };
});

def fibonacci as func init y(func(self as func) as func {
    return func(n as int) as int {
        if ($n < 2) {
            return $n;
        }
        return $self($n - 1) + $self($n - 2);
    };
});

for (def n in 0..11) {
    io.printf("%d: %d %d\n", $n, $factorial($n), $fibonacci($n));
}
