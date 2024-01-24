# The Interface
The `IFakerName` interface has multiple properties to create fake names of people/users. The interface is as follows:

```csharp
    public interface IFakerName
    {
        string First { get; }

        string Last { get; }

        string Full { get; }

        string Suffix { get; }

        string Prefix { get; }

        string Job { get; }

        string Email { get; }
    }
```

# Accessing Fake Names

After setting your static `Faker` instance to the locale that you want - you can access any name property that belongs to the `IFakerName` interface.

```csharp
using Faker.NET

Faker.SetLocale(SupportedFakerLocale.English);
Faker.SetSeed(123456789);

Faker.Name.First;
Faker.Name.Last;
Faker.Name.Full;
Faker.Name.Job;
Faker.Name.Suffix;
Faker.Name.Prefix;
Faker.Name.Email;
```
