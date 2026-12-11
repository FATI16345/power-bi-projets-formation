// Requête Power Query : Customers_Lookup
let
    Source = Csv.Document(File.Contents("C:\Data\AdventureWorksFiles\AdventureWorks_Customers.csv"),[Delimiter=",", Columns=13, Encoding=1252, QuoteStyle=QuoteStyle.None]),
    #"Promoted Headers" = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"CustomerKey", Int64.Type}, {"Prefix", type text}, {"FirstName", type text}, {"LastName", type text}, {"BirthDate", type date}, {"MaritalStatus", type text}, {"Gender", type text}, {"EmailAddress", type text}, {"AnnualIncome", Currency.Type}, {"TotalChildren", Int64.Type}, {"EducationLevel", type text}, {"Occupation", type text}, {"HomeOwner", type text}}),
    #"Inserted Year" = Table.AddColumn(#"Changed Type", "Année", each Date.Year([BirthDate]), Int64.Type),
    #"Renamed Columns" = Table.RenameColumns(#"Inserted Year",{{"Année", "BirthYear"}}),
    #"Added Conditional Column" = Table.AddColumn(#"Renamed Columns", "Personnalisé", each if [AnnualIncome] >= 150000 then "Very High" else if [AnnualIncome] >= 100000 then "High" else if [AnnualIncome] >= 50000 then "Average" else "Low"),
    #"Filtered Rows" = Table.SelectRows(#"Added Conditional Column", each true),
    #"Capitalized Each Word" = Table.TransformColumns(#"Filtered Rows",{{"Prefix", Text.Proper, type text}, {"FirstName", Text.Proper, type text}, {"LastName", Text.Proper, type text}}),
    #"Inserted Merged Column" = Table.AddColumn(#"Capitalized Each Word", "Fusionné", each Text.Combine({[Prefix], [FirstName], [LastName]}, " "), type text),
    #"Filtered Rows1" = Table.SelectRows(#"Inserted Merged Column", each true),
    #"Renamed Columns1" = Table.RenameColumns(#"Filtered Rows1",{{"Fusionné", "Full Name"}}),
    #"Reordered Columns" = Table.ReorderColumns(#"Renamed Columns1",{"CustomerKey", "Prefix", "FirstName", "LastName", "BirthDate", "MaritalStatus", "Gender", "EmailAddress", "AnnualIncome", "TotalChildren", "EducationLevel", "Occupation", "HomeOwner", "Full Name", "BirthYear", "Personnalisé"})
in
    #"Reordered Columns"
