// Requête Power Query : Territories_Lookup
let
    Source = Csv.Document(File.Contents("C:\Data\AdventureWorksFiles\AdventureWorks_Territories.csv"),[Delimiter=",", Columns=4, Encoding=1252, QuoteStyle=QuoteStyle.None]),
    #"Promoted Headers" = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"SalesTerritoryKey", Int64.Type}, {"Region", type text}, {"Country", type text}, {"Continent", type text}})
in
    #"Changed Type"
