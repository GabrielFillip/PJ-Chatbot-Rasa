# Barber-Chatbot

Chatbot de agendamento para barbearia desenvolvido com **Rasa 3.6** e uma interface web em HTML/CSS/JS puro. O usuário conversa com o bot em linguagem natural para agendar serviços, consultar preços e verificar horários de funcionamento — tudo direto no navegador.

---

## Demonstração do fluxo

```
Bot  → Olá! Como posso te ajudar?
User → Quero agendar um corte
Bot  → Aqui estão nossos serviços: Corte (R$ 35), Barba (R$ 25)...
User → Quero corte e barba
Bot  → Qual é o seu nome?
User → João
Bot  → Qual dia você prefere?
User → Sexta-feira
Bot  → Qual o melhor horário?
User → 14h
Bot  → Resumo: João | Corte + Barba | Sexta-feira | 14h | Total: R$ 55,00
       Posso confirmar o agendamento?
User → Sim
Bot  → Agendamento confirmado!
```

---

## Serviços e preços

| Serviço            | Preço    |
|--------------------|----------|
| Corte de cabelo    | R$ 35,00 |
| Barba              | R$ 25,00 |
| Corte + Barba      | R$ 55,00 |
| Degradê            | R$ 40,00 |
| Degradê + Barba    | R$ 60,00 |
| Hidratação         | R$ 30,00 |

**Horários de funcionamento:**
- Segunda a Sexta: 09h às 20h
- Sábado: 08h às 18h
- Domingo: Fechado

---

## Tecnologias

| Camada      | Tecnologia                          |
|-------------|-------------------------------------|
| NLU         | Rasa 3.6.20 — DIET Classifier       |
| Diálogo     | Rasa TED Policy + RulePolicy        |
| Backend     | Python 3.10 — Custom Actions        |
| Frontend    | HTML5 / CSS3 / JavaScript (vanilla) |
| Comunicação | REST API (Rasa Webhook)             |

---

## Estrutura do projeto

```
PJ-Chatbot-Rasa/
├── chatbot/
│   ├── actions/
│   │   └── actions.py        # Ações customizadas (salvar nome, resumo)
│   ├── data/
│   │   ├── nlu.yml           # Exemplos de treino de intenções e entidades
│   │   ├── stories.yml       # Histórias de conversas
│   │   └── rules.yml         # Regras determinísticas do diálogo
│   ├── config.yml            # Pipeline NLU e políticas de diálogo
│   ├── domain.yml            # Domínio (intenções, entidades, slots, respostas)
│   └── endpoints.yml         # Configuração dos servidores
├── frontend/
│   ├── index.html            # Interface web do chat
│   └── fotos/                # Imagens de fundo animadas
├── setup.bat                 # Instala dependências (execute só na 1ª vez)
├── treinar.bat               # Treina o modelo Rasa
└── iniciar.bat               # Inicia os servidores e abre o chat
```

---

## Como rodar o projeto

### Pré-requisitos

- [Python 3.10](https://www.python.org/downloads/release/python-3100/) instalado e adicionado ao PATH
- Windows (os scripts `.bat` e `.ps1` são para Windows)

---

### Primeira vez — instalação

Na pasta `chatbot/`, abra um terminal com Python 3.10 e execute:

```powershell
py -3.10 -m venv venv
.\venv\Scripts\Activate.ps1
pip install "setuptools<66" wheel
pip install randomname --use-pep517
pip install rasa==3.6.20
pip install --force-reinstall "setuptools==67.8.0"
```

---

### Toda vez que for usar

São necessários **3 terminais abertos** na pasta `chatbot/`.

#### Terminal 1 — Treinar o modelo

> Só é necessário na primeira vez ou quando você alterar arquivos em `data/`, `domain.yml`, `config.yml` ou `actions/`.

```powershell
.\venv\Scripts\Activate.ps1
rasa train
```

Aguarde terminar (alguns minutos). Quando aparecer `Your Rasa model is trained`, pode fechar esse terminal.

---

#### Terminal 2 — Actions Server

```powershell
.\venv\Scripts\Activate.ps1
rasa run actions
```

Deixe rodando. A saída esperada é:

```
Starting action endpoint server...
Action endpoint is up and running on http://0.0.0.0:5055
```

---

#### Terminal 3 — Rasa Server

```powershell
.\venv\Scripts\Activate.ps1
rasa run --cors "*" --enable-api
```

Deixe rodando. A saída esperada é:

```
Rasa server is up and running.
```

---

### Abrir o chat

Abra o arquivo `frontend/index.html` diretamente no navegador. Pronto — o chat estará funcional.

---

## Detalhes técnicos

### Intenções reconhecidas

| Intenção                | Exemplos                                       |
|-------------------------|------------------------------------------------|
| `saudacao`              | "oi", "olá", "bom dia", "tudo bem"             |
| `ver_servicos`          | "quais são os serviços?", "o que vocês fazem"  |
| `agendar_horario`       | "quero agendar", "marcar um horário"           |
| `informar_servico`      | "corte de cabelo", "barba", "degradê"          |
| `informar_nome`         | "meu nome é João", "pode chamar de Pedro"      |
| `informar_dia`          | "segunda-feira", "amanhã", "dia 10"            |
| `informar_horario`      | "14h", "às 10 horas", "nove da manhã"          |
| `confirmar_agendamento` | "sim", "confirmar", "pode confirmar"           |
| `cancelar_agendamento`  | "não", "cancelar", "quero cancelar"            |
| `ver_horarios`          | "qual o horário de funcionamento?"             |
| `despedida`             | "tchau", "até mais", "obrigado"                |

### Portas utilizadas

| Serviço        | Porta |
|----------------|-------|
| Rasa Server    | 5005  |
| Actions Server | 5055  |
