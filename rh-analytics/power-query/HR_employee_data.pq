// Requête Power Query : HR employee data
let
    Source = Csv.Document(File.Contents("C:\Data\Clustered HR Data\HR employee data.csv"),[Delimiter=",", Columns=2, Encoding=1252, QuoteStyle=QuoteStyle.None]),
    #"En-têtes promus" = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    #"Type modifié" = Table.TransformColumnTypes(#"En-têtes promus",{{"EmployeeNumber", Int64.Type}, {"Emplyee name", type text}})
in
    #"Type modifié"
