# ATLAS Logística

[Explorar o painel interativo](https://josealison202-cmyk.github.io/Atlas_Portfolio_GitHub/atlas-logistica/) · [Guia de leitura](imagens/guia.png) · [Abertura animada](imagens/inicio.gif)

**Onde investigar primeiro quando o volume cresce e a qualidade cai?** Desenvolvi o ATLAS em Power BI com Power Query e Vega no Deneb para comparar o desempenho de três centros de distribuição e quatro transportadoras. A análise cobre 67.577 entregas entre janeiro de 2025 e novembro de 2026.

![Visão executiva do ATLAS com volume, qualidade das entregas, custos e desempenho por transportadora](imagens/executivo.png)

## O que mudou em novembro de 2026

O OTIF é o percentual de pedidos que chegaram no prazo e com todos os itens solicitados. Um pedido atrasado e incompleto conta como uma única falha.

| Indicador | Outubro | Novembro | Variação |
|---|---:|---:|---:|
| Pedidos entregues | 3.094 | 4.337 | +40,17% |
| OTIF | 89,59% | 84,71% | −4,88 p.p. |
| Pedidos fora do OTIF | 322 | 663 | +341 |
| Custo por pedido | R$ 45,47 | R$ 49,46 | +8,78% |

**Guarulhos concentrou 63% do aumento** dos pedidos fora do OTIF. O número de falhas passou de 110 para 325 em Guarulhos, de 131 para 213 em Contagem e de 81 para 125 em Curitiba. Em Guarulhos, o OTIF caiu de 90,65% para 79,95%, mesmo considerando o novo volume.

Na demonstração, escolha **Comparar meses** e depois **Investigar Guarulhos**. O próximo passo seria comparar rotas e transportadoras desse centro, mantendo o mesmo serviço nos dois meses. Isso ajuda a separar mudanças na composição dos pedidos de uma piora no desempenho da mesma rota.

![Comparação de outubro e novembro de 2026](imagens/comparativo.png)

### Outras visões

[Prazos](imagens/prazos.png) · [Custos](imagens/custos.png) · [Transportadoras](imagens/transportadoras.png) · [Rotas](imagens/rotas.png) · [Ocorrências](imagens/ocorrencias.png)

## Como reproduzir

Para explorar a versão web, abra o arquivo index.html desta pasta em um navegador atualizado. Mantenha os arquivos vizinhos juntos. A página usa o Vega local e uma cópia dos dados em conteudo.js. Alterar o CSV ou o JSON separadamente não atualiza essa cópia.

Para montar o visual no Power BI Desktop, siga estes passos.

1. Extraia [base-deneb.zip](fonte/base-deneb.zip) em `C:\Atlas` para obter `C:\Atlas\dados\base_deneb.csv`.
2. Crie uma consulta em branco chamada **DADOS**. Cole [DADOS.pq](fonte/DADOS.pq) no Editor Avançado. Se necessário, altere o valor de **Pasta**. Aplique as alterações.
3. Adicione o Deneb e use **DADOS[AtlasCSV]** sem resumir. Selecione **Vega** e cole [atlas.json](fonte/atlas.json) na especificação. Para o layout original, use uma página de 1.320 × 760 px com visual de 1.280 × 720 px.
4. Confira o total sem filtros. Dos 67.577 pedidos, 60.015 cumpriram o OTIF, ou 88,81%.

A consulta agrupa até 60 registros da mesma data por linha. O Vega expande esses blocos e calcula os indicadores a partir das somas filtradas. O painel dispensa medidas DAX. A contagem de linhas da consulta mede blocos, não pedidos.

## Dados e créditos

Os dados são simulados e reproduzem situações semelhantes às de operações reais. Nomes e valores são fictícios para preservar a confidencialidade. Os resultados descrevem apenas o cenário de demonstração.

Projeto de José Alison. [Licença do Vega](VEGA-LICENSE.txt) · [Municípios brasileiros](fonte/LICENCA-MUNICIPIOS.txt) · [Natural Earth](https://www.naturalearthdata.com/)
