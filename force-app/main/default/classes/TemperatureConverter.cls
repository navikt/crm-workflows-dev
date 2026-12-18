/**
 * Class for converting between Farenheit an Celcius
 */
public class TemperatureConverter {
    /**
     * Takes a Fahrenheit temperature and returns the Celsius equivalent.
     * @param fh The Fahrenheit temperature to convert.
     * @return The equivalent Celsius temperature.
     */
    public static Decimal fahrenheitToCelsius(Decimal fh) {
        Decimal cs = (fh - 32) * 5 / 9;
        return cs.setScale(2);
    }

    /**
     * Converts a Celsius temperature to Fahrenheit.
     * @param cs The Celsius temperature to convert.
     * @return The equivalent Fahrenheit temperature.
     */
    public static Decimal celsiusToFahrenheit(Decimal cs) {
        Decimal fh = (cs * 9 / 5) + 32;
        return fh.setScale(2);
    }
}
