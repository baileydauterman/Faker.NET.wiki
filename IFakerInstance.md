The `IFakerInstance` is the backbone of `Faker.NET` infrastructure. This provides the static entry point into the application with 6 properties that make up the fake data generation:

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