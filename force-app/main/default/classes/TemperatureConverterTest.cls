@IsTest
@SuppressWarnings(
    'PMD.ApexUnitTestClassShouldHaveRunAs'
) // Temperature conversion is pure arithmetic, so user context does not affect the results.
private class TemperatureConverterTest {
    @IsTest
    static void fahrenheitToCelsiusWarmTemp() {
        Decimal celsius = TemperatureConverter.FahrenheitToCelsius(70);
        System.Assert.areEqual(21.11, celsius, 'Warm temp test failed');
    }

    @IsTest
    static void fahrenheitToFreezingPoint() {
        Decimal celsius = TemperatureConverter.FahrenheitToCelsius(32);
        System.Assert.areEqual(0, celsius, 'Freezing point test failed');
    }

    @IsTest
    static void fahrenheitToBoilingPoint() {
        Decimal celsius = TemperatureConverter.FahrenheitToCelsius(212);
        System.Assert.areEqual(
            100,
            celsius,
            'Boiling point temperature is not expected.'
        );
    }

    @IsTest
    static void fahrenheitToNegativeTemp() {
        Decimal celsius = TemperatureConverter.FahrenheitToCelsius(-10);
        System.Assert.areEqual(
            -23.33,
            celsius,
            'Negative temp test failed aaa'
        );
    }

    @IsTest
    static void celsiusToFahrenheitWarmTemp() {
        Decimal fahrenheit = TemperatureConverter.celsiusToFahrenheit(21);
        System.Assert.areEqual(69.8, fahrenheit, 'Warm temp test failed');
    }

    @IsTest
    static void celsiusToFahrenheitFreezingPoint() {
        Decimal fahrenheit = TemperatureConverter.celsiusToFahrenheit(0);
        System.Assert.areEqual(32, fahrenheit, 'Freezing point test failed');
    }

    @IsTest
    static void celsiusToFahrenheitBoilingPoint() {
        Decimal fahrenheit = TemperatureConverter.celsiusToFahrenheit(100);
        System.Assert.areEqual(
            212,
            fahrenheit,
            'Boiling point temperature is not expected.'
        );
    }

    @IsTest
    static void celsiusToFahrenheitNegativeTemp() {
        Decimal fahrenheit = TemperatureConverter.celsiusToFahrenheit(-10);
        System.Assert.areEqual(14, fahrenheit, 'Negative temp test failed');
    }

    @IsTest
    static void celsiusToFahrenheitRounding() {
        Decimal fahrenheit = TemperatureConverter.celsiusToFahrenheit(21.11);
        System.Assert.areEqual(70, fahrenheit, 'Rounding test failed');
    }
}
