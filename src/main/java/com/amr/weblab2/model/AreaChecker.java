package com.amr.weblab2.model;

import java.util.Arrays;
import java.util.HashSet;
import java.util.Set;

public class AreaChecker {

    private static final Set<Double> VALID_X_FORM = new HashSet<>(Arrays.asList(-2.0, -1.5, -1.0, -0.5, 0.0, 0.5, 1.0, 1.5, 2.0));
    private static final Set<Double> VALID_R = new HashSet<>(Arrays.asList(1.0, 1.5, 2.0, 2.5, 3.0));

    public static void validate(double x, double y, double r) throws ValidationException {

        if (!VALID_X_FORM.contains(x)) {
            throw new ValidationException("X value from form is not a valid selection.");
        }

        if (y <= -5 || y >= 3) {
            throw new ValidationException("Y value is out of range (-5 to 3).");
        }

        if (!VALID_R.contains(r)) {
            throw new ValidationException("R value is not a valid selection.");
        }
    }

    public static boolean checkHit(double x, double y, double r) {
        if (r <= 0) return false;
        if (x >= 0 && y >= 0) return (x * x + y * y) <= (r * r);
        if (x < 0 && y >= 0) return y <= (0.5 * x + r / 2);
        if (x < 0 && y < 0) return false;
        if (x >= 0 && y < 0) return (x <= r / 2) && (y >= -r);
        return false;
    }
}