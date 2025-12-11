# 💉 Vacina Machado App

> Um sistema móvel de inteligência de dados para suporte à vigilância epidemiológica e campanhas de vacinação no município de Machado-MG.

---

## 🎯 Objetivo do Projeto

O **Vacina Machado** tem como objetivo principal fornecer aos gestores de saúde uma ferramenta visual e intuitiva para:
1.  **Mapear Áreas de Risco:** Identificar setores censitários com alta densidade de população vulnerável.
2.  **Monitorar Cobertura Vacinal:** Acompanhar a evolução das taxas de imunização municipais (comparativo 2023/2024).
3.  **Analisar Tendências:** Visualizar a curva histórica de notificações de síndromes gripais (SIVEP) para prever surtos.

A aplicação processa dados demográficos e de saúde (operando *offline-first*), transformando tabelas complexas em dashboards de fácil interpretação para tomada de decisão rápida.

---

## 📱 Estrutura e Funcionalidades

O aplicativo conta com uma navegação otimizada dividida em módulos:

### 1. Tela Inicial
* Boas-vindas com identidade visual do projeto.
* Acesso rápido aos módulos do sistema.

### 2. Mapeamento de Risco (Dashboard Principal)
* **Visualização em Grade:** Exibe todos os setores censitários da cidade.
* **Semáforo de Risco:** Classificação automática baseada na população vulnerável:
    * 🔴 **Crítico:** Alta prioridade de intervenção.
    * 🟠 **Atenção:** Monitoramento constante.
    * 🟢 **Estável:** Situação controlada.
* **Filtros Inteligentes:** Permite visualizar apenas setores de um nível específico de risco.
* **Busca Rápida:** Localização de setores pelo código identificador.

### 3. Painel Epidemiológico
* **Gráficos Interativos:**
    * 📊 Comparativo anual de cobertura vacinal.
    * 📈 Série temporal de notificações de casos (SIVEP Gripe).

---

## 🛠️ Tecnologias Utilizadas

* **Linguagem:** [Dart](https://dart.dev/)
* **Framework:** [Flutter](https://flutter.dev/) (Versão 3.x)
* **Bibliotecas Principais:**
    * `fl_chart`: Para renderização de gráficos estatísticos.
    * `flutter/services`: Para leitura e parsing de dados locais (JSON).
* **Dados:** Bases tratadas e convertidas para JSON localizadas em `assets/data/`.

---

## 🚀 Como Instalar e Executar

Siga os passos abaixo para rodar o projeto em seu ambiente local:

### Pré-requisitos
* [Flutter SDK](https://docs.flutter.dev/get-started/install) instalado e configurado no PATH.
* Editor de código (VS Code ou Android Studio).
* Dispositivo físico (Android/iOS) ou Emulador configurado.

### Passo a Passo

1.  **Clone o repositório** (ou extraia a pasta do projeto):
    ```bash
    git clone [https://github.com/RyanPereira18/projeto-vacina-machado-analytics.git](https://github.com/RyanPereira18/projeto-vacina-machado-analytics.git)
    cd vacina_machado_app
    ```

2.  **Instale as dependências:**
    ```bash
    flutter pub get
    ```

3.  **Execute o aplicativo:**
    Conecte seu dispositivo e rode o comando:
    ```bash
    flutter run
    ```

---

## 📚 Documentação Estendida (Wiki)

Para detalhes profundos sobre a metodologia de ciência de dados, origem dos dados (IBGE/SIVEP) e desafios técnicos enfrentados durante o desenvolvimento, acesse nossa documentação completa:

👉 **[Acesse a Wiki do Projeto aqui](WIKI.md)**

---

**Desenvolvedores:**
* [Ryan Pereira Mendes]
* [Sabrina Silva] 
* [Camilo León] 

---

<div align="center">
  <small>Desenvolvido com 💙 para a Saúde Pública de Machado-MG.</small>
</div>