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