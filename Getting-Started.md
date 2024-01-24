Faker.NET was created as a port of [faker.js](https://fakerjs.dev/) to the .NET environment. It is available for use in C#, F#, and PowerShell. 

Faker.NET has a main entry point under the static `Faker` class. Inside of this class you control what type of fake data will be created on the fly.
The static `Faker` class uses the `IFakerInstance` under the hood. This can be overridden with pre-defined locales to include:

```csharp
    public enum SupportedFakerLocales
    {
        English,
        Arabic,
        French,
        Russian,
        Mandarin,
        German,
    }
```
or you can create your own custom `IFakerInstance` by extending the `IFakerInstance` interface found under `Faker.NET.Interfaces`.

To change the static `Faker` instance to a supported locale - simply call `Faker.SetLocale(SupportedFakerLocales.German)` (or any other available `SupportedFakerLocale`.

The `IFakerInstance` has 6 properties that make up the fake data generation:

```csharp
public interface IFakerInstance
{
    IFakerComputer Computer { get; }

    IFakerName Name { get; }

    IFakerLocation Location { get; }

    IFakerLorem Lorem { get; }

    IFakerUser User { get; }

    IFakerPhoneNumber PhoneNumber { get; }

    CultureInfo Culture { get; }
}
```
