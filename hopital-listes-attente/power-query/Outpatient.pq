// Requête Power Query : Outpatient
let
    Source = Folder.Files("C:\Data\Data\Outpatient"),
    #"Fichiers masqués filtrés1" = Table.SelectRows(Source, each [Attributes]?[Hidden]? <> true),
    #"Appeler une fonction personnalisée1" = Table.AddColumn(#"Fichiers masqués filtrés1", "Transformer le fichier (2)", each #"Transformer le fichier (2)"([Content])),
    #"Colonnes renommées1" = Table.RenameColumns(#"Appeler une fonction personnalisée1", {"Name", "Source.Name"}),
    #"Autres colonnes supprimées1" = Table.SelectColumns(#"Colonnes renommées1", {"Source.Name", "Transformer le fichier (2)"}),
    #"Colonne de tables développée1" = Table.ExpandTableColumn(#"Autres colonnes supprimées1", "Transformer le fichier (2)", Table.ColumnNames(#"Transformer le fichier (2)"(#"Exemple de fichier (2)"))),
    #"Type modifié" = Table.TransformColumnTypes(#"Colonne de tables développée1",{{"Source.Name", type text}, {"Archive_Date", type date}, {"Specialty_HIPE", Int64.Type}, {"Speciality", type text}, {"Adult_Child", type text}, {"Age_Profile", type text}, {"Time_Bands", type text}, {"Total", Int64.Type}}),
    #"Colonnes renommées" = Table.RenameColumns(#"Type modifié",{{"Speciality", "Speciality_Name"}}),
    #"Personnalisée ajoutée" = Table.AddColumn(#"Colonnes renommées", "Case_Type", each "Outpatient"),
    #"Colonnes permutées" = Table.ReorderColumns(#"Personnalisée ajoutée",{"Source.Name", "Archive_Date", "Specialty_HIPE", "Speciality_Name", "Case_Type", "Adult_Child", "Age_Profile", "Time_Bands", "Total"})
in
    #"Colonnes permutées"
