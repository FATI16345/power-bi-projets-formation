// Requête Power Query : Calendar_Lookup
let
    Source = Csv.Document(File.Contents("C:\Data\AdventureWorksFiles\AdventureWorks_Calendar.csv"),[Delimiter=",", Columns=1, Encoding=1252, QuoteStyle=QuoteStyle.None]),
    #"Promoted Headers" = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"Date", type date}}),
    #"Inserted Day Name" = Table.AddColumn(#"Changed Type", "Nom du jour", each Date.DayOfWeekName([Date]), type text),
    #"Inserted Start of Week" = Table.AddColumn(#"Inserted Day Name", "Début de semaine", each Date.StartOfWeek([Date],1), type date),
    #"Inserted Month" = Table.AddColumn(#"Inserted Start of Week", "Mois", each Date.Month([Date]), Int64.Type),
    #"Inserted Days in Month" = Table.AddColumn(#"Inserted Month", "Jours du mois", each Date.DaysInMonth([Date]), Int64.Type),
    #"Removed Columns" = Table.RemoveColumns(#"Inserted Days in Month",{"Jours du mois"}),
    #"Inserted Month Name" = Table.AddColumn(#"Removed Columns", "Nom du mois", each Date.MonthName([Date]), type text),
    #"Inserted Start of Month" = Table.AddColumn(#"Inserted Month Name", "Début de mois", each Date.StartOfMonth([Date]), type date),
    #"Inserted Year" = Table.AddColumn(#"Inserted Start of Month", "Année", each Date.Year([Date]), Int64.Type),
    #"Inserted Start of Year" = Table.AddColumn(#"Inserted Year", "Début d'année", each Date.StartOfYear([Date]), type date)
in
    #"Inserted Start of Year"
