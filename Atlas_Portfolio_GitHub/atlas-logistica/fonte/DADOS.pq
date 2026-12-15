let
    Pasta = "C:\Atlas\dados",
    Fonte = Csv.Document(File.Contents(Pasta & "\base_deneb.csv"), [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    Cabecalho = Table.PromoteHeaders(Fonte, [PromoteAllScalars=true]),
    Campos = {"data", "transportadora", "cd", "servico", "cidade", "uf", "regiao", "motivo", "pedidos", "no_prazo", "completos", "otif", "atraso", "incompletos", "primeira", "ocorrencias", "avarias", "dias", "dias_atraso", "itens", "entregues", "peso_g", "distancia_km", "valor", "frete", "pedagio", "adicional", "custo"},
    Base = Table.SelectColumns(Cabecalho, Campos),
    Texto = (v as nullable text) as text =>
        if v = null then "" else if Text.Contains(v,"|") or Text.Contains(v,"~")
        then error "Caractere reservado | ou ~ encontrado no CSV." else Text.Trim(v),
    Registros = Table.AddColumn(Base,"Registro",(linha) => Text.Combine(List.Transform(Campos,(campo) => Texto(Record.Field(linha,campo))),"|"),type text),
    Grupos = Table.Group(Registros, {"data"}, {{"AtlasCSV", each List.Transform(List.Split([Registro],60), (parte) => Text.Combine(parte,"~")), type list}}),
    Expandido = Table.ExpandListColumn(Grupos,"AtlasCSV"),
    Saida = Table.TransformColumnTypes(Table.SelectColumns(Expandido,{"AtlasCSV"}),{{"AtlasCSV",type text}})
in
    Saida