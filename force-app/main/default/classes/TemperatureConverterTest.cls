@IsTest
private class TemperatureConverterTest {
    @IsTest
    static void fahrenheitToCelsiusWarmTemp() {
        Decimal celsius = TemperatureConverter.FahrenheitToCelsius(70);
        Assert.areEqual(21.11, celsius, 'Warm temp test failed');
    }

    @IsTest
    static void fahrenheitToFreezingPoint() {
        Decimal celsius = TemperatureConverter.FahrenheitToCelsius(32);
        Assert.areEqual(0, celsius, 'Freezing point test failed');
    }

    @IsTest
    static void fahrenheitToBoilingPoint() {
        Decimal celsius = TemperatureConverter.FahrenheitToCelsius(212);
        Assert.areEqual(
            100,
            celsius,
            'Boiling point temperature is not expected.'
        );
    }

    @IsTest
    static void fahrenheitToNegativeTemp() {
        Decimal celsius = TemperatureConverter.FahrenheitToCelsius(-10);
        Assert.areEqual(-23.33, celsius, 'Negative temp test failed aaa');
    }

    @IsTest
    static void celsiusToFahrenheitWarmTemp() {
        Decimal fahrenheit = TemperatureConverter.celsiusToFahrenheit(21);
        Assert.areEqual(69.8, fahrenheit, 'Warm temp test failed');
    }

    @IsTest
    static void celsiusToFahrenheitFreezingPoint() {
        Decimal fahrenheit = TemperatureConverter.celsiusToFahrenheit(0);
        Assert.areEqual(32, fahrenheit, 'Freezing point test failed');
    }

    @IsTest
    static void celsiusToFahrenheitBoilingPoint() {
        Decimal fahrenheit = TemperatureConverter.celsiusToFahrenheit(100);
        Assert.areEqual(
            212,
            fahrenheit,
            'Boiling point temperature is not expected.'
        );
    }

    @IsTest
    static void celsiusToFahrenheitNegativeTemp() {
        Decimal fahrenheit = TemperatureConverter.celsiusToFahrenheit(-10);
        Assert.areEqual(14, fahrenheit, 'Negative temp test failed');
    }

    @IsTest
    static void celsiusToFahrenheitRounding() {
        Decimal fahrenheit = TemperatureConverter.celsiusToFahrenheit(21.11);
        Assert.areEqual(70, fahrenheit, 'Rounding test failed');
    }
}
