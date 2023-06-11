# Creating Users and Names

```csharp
using Faker.NET.EN.Names;

var firstName = Name.FirstName;
var lastName = Name.LastName;
```

You are able to create an entire user account by doing the following

```csharp
using Faker.NET.EN.Account;

var user = User.NewAccount;
```