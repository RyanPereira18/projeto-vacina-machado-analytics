# 💉 Vacina Machado Analytics

> **Projeto Integrado:** Ciência de Dados & Desenvolvimento Mobile
> **Instituição:** IFSULDEMINAS - Campus Machado

Aplicativo de inteligência de dados para priorização estratégica de campanhas de vacinação, focado na realidade municipal.

---

## 🎯 Objetivo
Auxiliar gestores de saúde a identificar quais regiões da cidade necessitam de intervenção imediata. O sistema cruza dados de cobertura vacinal, densidade demográfica e incidência de doenças para gerar um **Ranking de Prioridade** automático.

## 🛠️ Estrutura de Uso
O projeto é Fullstack híbrido, dividido em dois módulos:

1.  **Módulo de Análise (Python):** Responsável por gerar os dados, processar a estatística e calcular o Score de Risco.
2.  **Módulo Mobile (Flutter):** Interface para o usuário final visualizar os gráficos e diagnósticos.

```bash
vacina-machado-analytics/
├── analise_dados/          # Scripts Python e Notebooks
├── app_mobile/             # Código fonte do App Flutter
└── WIKI.md                 # Documentação detalhada

🚀 Como Instalar e Executar
Pré-requisitos
Python 3.x

Flutter SDK

Passo 1: Gerar a Inteligência (Python)
Navegue até a pasta analise_dados.

Execute o script/notebook para gerar o arquivo JSON atualizado.

O arquivo dados_prioridade.json será criado. Mova-o para app_mobile/assets/.

Passo 2: Executar o App (Flutter)
Abra o terminal na pasta app_mobile.

Instale as dependências:

Bash

flutter pub get
Execute o aplicativo:

Bash

flutter run
👥 Créditos da Equipe
Trabalho desenvolvido pelos discentes:

[https://github.com/RyanPereira18]

[https://github.com/sabrina702]

[Camilo León]

📚 Documentação Completa
Para detalhes sobre a heurística, origem dos dados e técnicas de Data Science aplicadas, consulte a nossa Wiki do Projeto.