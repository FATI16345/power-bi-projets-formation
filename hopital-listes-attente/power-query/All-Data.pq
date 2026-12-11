// Requête Power Query : All-Data
let
    Source = Table.Combine({Inpatient, Outpatient}),
    #"Lignes triées" = Table.Sort(Source,{{"Age_Profile", Order.Ascending}}),
    #"Lignes filtrées" = Table.SelectRows(#"Lignes triées", each true),
    #"Valeur remplacée" = Table.ReplaceValue(#"Lignes filtrées","18 Months +","18+ Months",Replacer.ReplaceText,{"Time_Bands"}),
    #"Lignes filtrées1" = Table.SelectRows(#"Valeur remplacée", each true),
    #"Espaces supprimés" = Table.TransformColumns(#"Lignes filtrées1",{{"Time_Bands", Text.Trim, type text}}),
    #"Valeur remplacée1" = Table.ReplaceValue(#"Espaces supprimés","","No Inputs",Replacer.ReplaceValue,{"Age_Profile", "Time_Bands"}),
    #"Lignes filtrées2" = Table.SelectRows(#"Valeur remplacée1", each true)
in
    #"Lignes filtrées2"
