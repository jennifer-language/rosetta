use io;

func convertKelvin(k as float) as null {
    io.printf("K  %f|prec=2\n", $k);
    io.printf("C  %f|prec=2\n", $k - 273.15);
    io.printf("F  %f|prec=2\n", $k * 1.8 - 459.67);
    io.printf("R  %f|prec=2\n", $k * 1.8);
}

convertKelvin(21.0);
