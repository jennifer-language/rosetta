use io;
use math;

# compose returns a new function: a func literal that captures f and g.
func compose(f as func(float) as float, g as func(float) as float) as func(float) as float {
    return func(x as float) as float {
        return $f($g($x));
    };
}

def sinAsin as func(float) as float init compose(math.sin, math.asin);
io.printf("%v\n", $sinAsin(0.5));
