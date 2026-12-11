// Requête Power Query : Product_Category_Lookup
let
    Source = Csv.Document(File.Contents("C:\Data\AdventureWorksFiles\AdventureWorks_Product_Categories.csv"),[Delimiter=",", Columns=2, Encoding=1252, QuoteStyle=QuoteStyle.None]),
    #"Promoted Headers" = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"ProductCategoryKey", Int64.Type}, {"CategoryName", type text}})
in
    #"Changed Type"
