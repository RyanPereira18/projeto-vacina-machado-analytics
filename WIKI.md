# Vacina Machado

## 1. Descrição do Tema e Justificativa
O projeto **Vacina Machado** é uma solução móvel de *Business Intelligence* e Vigilância em Saúde desenvolvida para o município de Machado/MG.
O objetivo é auxiliar gestores de saúde a identificar áreas críticas que necessitam de intervenção imediata. A justificativa baseia-se na necessidade de otimizar a alocação de agentes de saúde e campanhas de vacinação, priorizando setores com maior densidade de população vulnerável e baixa cobertura vacinal.

## 2. Origem dos Dados Utilizados
O sistema opera *offline-first* utilizando bases de dados processadas e anonimizadas, convertidas para o formato JSON:
* **SIVEP Gripe (Coleta 1):** Dados históricos de notificações de Síndrome Respiratória Aguda Grave, permitindo análise temporal de surtos.
* **Consolidado Vacinal (Coleta 2):** Dados agregados de cobertura vacinal municipal comparando os anos de 2023 e 2024.
* **População por Setores (Coleta 3):** Dados demográficos detalhados por setor censitário, incluindo população total e população de risco.

## 3. Técnicas de Ciência de Dados Aplicadas
* **Pré-processamento de Dados:** Limpeza e estruturação dos dados brutos (CSV/Excel) para JSON otimizado para mobile.
* **Classificação Baseada em Regras:** Algoritmo que categoriza automaticamente cada setor em três níveis de risco (Crítico, Atenção, Estável) com base em limiares definidos de população vulnerável (>600 e >400 habitantes de risco).
* **Análise Descritiva e Visual:** Uso de gráficos de barras para comparação categórica e gráficos de linha para análise de séries temporais.

## 4. Funcionalidades Extras Implementadas
Além dos requisitos obrigatórios, foram desenvolvidas:
1.  **Sistema de Filtragem Inteligente:** Capacidade de isolar visualmente os setores por nível de risco (ex: ver apenas setores "Críticos").
2.  **Busca por Código:** Funcionalidade de pesquisa textual que permite localizar rapidamente um setor específico pelo seu código identificador.
3.  **Dashboard Híbrido:** Navegação por abas que separa a visão espacial (Grid de Setores) da visão analítica (Estatísticas Gerais).

## 5. Relato das Dificuldades e Soluções
* **Dificuldade:** Visualizar uma grande quantidade de setores (mais de 100) em uma tela pequena de celular sem poluição visual.
    * **Solução:** Implementação de um layout em Grade (GridView) com *Lazy Loading* e uso de cores semânticas (Verde/Laranja/Vermelho) para leitura rápida, além da barra de pesquisa.
* **Dificuldade:** Integrar dados de diferentes fontes e formatos.
    * **Solução:** Padronização prévia dos dados para JSON e criação de Modelos de Dados (`SetorModel`) robustos dentro do Flutter para garantir a tipagem segura.

## 6. Sugestões de Melhorias Futuras
* **Georreferenciamento:** Integrar a API do Google Maps para plotar os setores em um mapa real.
* **Exportação de Relatórios:** Adicionar botão para gerar PDF com a lista de setores prioritários para impressão.
* **Sincronização em Nuvem:** Criar uma API Backend para permitir a atualização dos dados sem precisar atualizar o aplicativo na loja.