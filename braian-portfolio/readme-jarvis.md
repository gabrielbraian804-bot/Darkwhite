# JARVIS — assistente de voz em português

Assistente que escuta, pensa e responde em voz alta, rodando **100% na sua máquina**
com um modelo de linguagem local. Sem chave de API, sem mensalidade e sem GPU — foi
feito para funcionar num notebook de 8 GB de RAM.

> Salve este arquivo como `README.md` na raiz do repositório do JARVIS.

## O que ele faz

- Escuta o microfone e transcreve a fala.
- Manda o texto para o `llama3.2:1b` rodando localmente pelo Ollama.
- Responde em voz alta, em português, pelo SAPI do Windows.
- Abre apps e arquivos a partir de comandos ("abre o Word"), usando um mapa dos
  programas que existem na máquina e alternativas quando não existem.
- Guarda contexto entre perguntas, com limite de tamanho para não travar.

## Demonstração

<!-- Grave um GIF curto (10 a 20s) e coloque aqui. É o que mais convence quem abre o repositório. -->
![Demonstração do JARVIS](demo.gif)

## Como rodar

Requisitos: Windows, Python 3.11+, [Ollama](https://ollama.com) instalado, microfone.

```bash
# 1. baixe o modelo (cerca de 1,3 GB, uma vez só)
ollama pull llama3.2:1b

# 2. dependências de áudio
pip install sounddevice SpeechRecognition numpy

# 3. rode
python jarvis.py
```

No dia a dia, use o `JARVIS.bat`: ele verifica se o Ollama está no ar (porta 11434),
sobe o serviço se estiver parado e então abre o assistente.

## Como funciona

```
microfone ──► sounddevice ──► reconhecimento de fala ──► texto
                                                          │
                                          ┌───────────────┴───────────────┐
                                          │  comando de app?               │
                                          │  sim → apps.json → abre o app  │
                                          │  não → Ollama (localhost:11434)│
                                          └───────────────┬───────────────┘
                                                          │
                                          texto da resposta ──► SAPI (voz pt-BR) ──► alto-falante
```

- **Modelo**: só o `llama3.2:1b`, de 1,3 GB. Modelos maiores ficam lentos demais e
  fazem o Windows usar disco como memória.
- **Contexto**: 2048 tokens e temperatura 0.2 — respostas curtas, diretas e sem invenção.
- **HTTP**: feito com a biblioteca padrão do Python, sem `requests`, para não ter
  dependência extra.
- **Voz**: um único processo PowerShell fica aberto falando pelo SAPI, com a voz
  `Microsoft Maria` (pt-BR). Isso evita abrir e fechar processo a cada frase.
- **Apps**: `apps.json` mapeia nome → executável, com fallback (por exemplo, abrir o
  WhatsApp Web quando o app não está instalado).

## Configuração

Tudo o que dá para ajustar fica no `config.json`:

| Chave | Padrão | Para que serve |
| --- | --- | --- |
| `model` | `llama3.2:1b` | modelo usado nas respostas |
| `temperature` | `0.2` | quanto menor, mais previsível |
| `num_ctx` | `2048` | tamanho do contexto em tokens |

## Limitações conhecidas

- **A transcrição da fala precisa de internet.** O reconhecimento usa o serviço do
  Google; modelo e voz são locais, mas o microfone não funciona offline. Por isso este
  projeto é "local", não "100% offline".
- Sem GPU: respostas levam alguns segundos, dependendo do tamanho.
- A voz é a do Windows. Outras vozes pt-BR precisam estar instaladas no sistema.
- O `.bat` **precisa de fim de linha CRLF**, senão o `cmd` não encontra os rótulos.

## Estrutura

```
jarvis.py        # laço principal: escuta, decide, responde
code_helper.py   # modo de ajuda com código (mesmo modelo, prompt diferente)
config.json      # modelo, temperatura e contexto
apps.json        # mapa de aplicativos instalados + alternativas
memory.txt       # anotações e preferências que o assistente carrega
my_codes/        # arquivos gerados no modo código
JARVIS.bat       # atalho: checa o Ollama, sobe se preciso, abre o JARVIS
```

## Próximos passos

- [ ] Trocar o reconhecimento de fala por `faster-whisper` local, para funcionar sem internet.
- [ ] Ícone próprio e atalho com o ícone na área de trabalho.
- [ ] Modo "só teclado" para quando o microfone estiver ocupado.

---

Feito por [Gabriel Braian](https://github.com/gabrielbraian804-bot) · Python + Ollama · 8 GB de RAM, sem GPU.
