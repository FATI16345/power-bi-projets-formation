// Requête Power Query : Calculate Methode
let
    Source = Table.FromRows(Json.Document(Binary.Decompress(Binary.FromText("i45WcixLLUpMT1VQitWJVvJNTclMzEtVio0FAA==", BinaryEncoding.Base64), Compression.Deflate)), let _t = ((type nullable text) meta [Serialized.Text = true]) in type table [#"Calc Methode" = _t]),
    #"Type modifié" = Table.TransformColumnTypes(Source,{{"Calc Methode", type text}})
in
    #"Type modifié"
