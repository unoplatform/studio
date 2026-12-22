---
type: regex
pattern: '<PackageReference\s+Include\s*=\s*"(?:Uno\.HotTesting|MSTest)|(?:^|\n)[ \t]*(?:\$[ \t]*)?dotnet\s+add\s+(?:\S+\s+)?package\s+(?:Uno\.HotTesting|MSTest)'
match: not_contains
---
