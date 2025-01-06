$modules = Get-ChildItem "D:\src\Faker.NET\src\Faker.NET\Interfaces\Modules\" | Select-Object Name, FullName

foreach ($module in $modules) {
    $fileName = "D:\src\Faker.NET.wiki\Modules\$($module.Name.Trim(".cs")).md"
    $content = Get-Content $module.FullName
    '```csharp' + "`n" | Out-File $fileName
    $content | Out-File $fileName -Append
    "`n" + '```' | Out-File $fileName -Append
}