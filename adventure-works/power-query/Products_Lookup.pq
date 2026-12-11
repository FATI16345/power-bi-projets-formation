// Requête Power Query : Products_Lookup
let
    Source = Csv.Document(File.Contents("C:\Data\AdventureWorksFiles\AdventureWorks_Products.csv"),[Delimiter=",", Columns=11, Encoding=1252, QuoteStyle=QuoteStyle.None]),
    #"Promoted Headers" = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"ProductKey", Int64.Type}, {"ProductSubcategoryKey", Int64.Type}, {"ProductSKU", type text}, {"ProductName", type text}, {"ModelName", type text}, {"ProductDescription", type text}, {"ProductColor", type text}, {"ProductSize", type text}, {"ProductStyle", type text}, {"ProductCost", type number}, {"ProductPrice", type number}}),
    #"Inserted Multiplication" = Table.AddColumn(#"Changed Type", "Multiplication", each [ProductPrice] * 0.85, type number),
    #"Renamed Columns" = Table.RenameColumns(#"Inserted Multiplication",{{"Multiplication", "Discount Price"}}),
    #"Rounded Off" = Table.TransformColumns(#"Renamed Columns",{{"ProductPrice", each Number.Round(_, 2), type number}, {"Discount Price", each Number.Round(_, 2), type number}}),
    #"Removed Columns" = Table.RemoveColumns(#"Rounded Off",{"ProductSize"}),
    #"Inserted Text Before Delimiter" = Table.AddColumn(#"Removed Columns", "Texte avant le délimiteur", each Text.BeforeDelimiter([ProductSKU], "-", 1), type text),
    #"Renamed Columns1" = Table.RenameColumns(#"Inserted Text Before Delimiter",{{"Texte avant le délimiteur", "SKUType"}}),
    #"Replaced Value" = Table.ReplaceValue(#"Renamed Columns1","0","NA",Replacer.ReplaceText,{"ProductStyle"})
in
    #"Replaced Value"
