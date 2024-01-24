# CsvFaker

## Using `CsvMapAttribute`

`CsvMapAttribute` Properties:
- DisplayName - This will be the header of the field when generating the csv
- Property - This is the interface type that the `Field` value will come from
- Field - This is the field on the `Faker.{Property}` that will be called through reflection.

```csharp
public IEnumerable<string> GenerateTypeCsv()
{
    var csvFaker = new CsvFaker().Iterations(100);
    return csvFaker.Generate<FakeClass>(); // this will return 1 header row and 100 data rows
}

public class FakeClass
{
    [CsvMap(DisplayName = "name", Property = typeof(IFakerName), Field = "First")]
    public string Name { get; set; } = string.Empty;

    [CsvMap(DisplayName = "last", Property = typeof(IFakerName), Field = "Last")]
    public string Last { get; set; } = string.Empty;

    [CsvMap(DisplayName = "ip_address", Property = typeof(IFakerComputer), Field = "IPv4Address")]
    public string IPAddress { get; set; } = string.Empty;
}
```

## Using a Class instance

```csharp
public IEnumerable<string> GenerateTypeByInstanceCsv()
{
    var classInstance = new NoAttrInteropClass();
    var csvFaker = new CsvFaker().Iterations(100)
    return csvFaker.Generate(classInstance);
}

public class NoAttrInteropClass : IMyClass
{
    public string Name { get => Faker.Name.First; set => throw new NotImplementedException(); }
    public string Last { get => Faker.Name.Last; set => throw new NotImplementedException(); }
    public string IPAddress { get => Faker.Computer.IPv4Address; set => throw new NotImplementedException(); }
}
```

# JsonFaker

Json file faking takes in a type of `<T>` and `Fun<T>` that will create the fake data that will be output to the json.

```csharp
new JsonFaker()
    .AddField<KeyValuePair<string, object>>(() => CreateNameNode("name", Faker.Name.First))
    .AddField<SomeValue>(SomeValue.SetTestValues)
    .AddField<AnotherValue>(AnotherValue.SetTestValues)
    .AddField<DoubleNested>(DoubleNested.SetTestValues);
```