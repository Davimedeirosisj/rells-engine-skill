# RELLS Engine — Skill portátil para cortes virais de pregações

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

Transforme pregações longas em cortes virais (Reels/Shorts) **preservando a fidelidade da mensagem**. Funciona no **OpenCode**, **Claude Code** e como prompt no **ChatGPT / Claude.ai**.

> Extração e ranqueamento, nunca reescrita criativa. Nunca inventa falas, nunca altera o sentido.

---

## ⚡ Instalação rápida

### Opção A —um comando (Windows / PowerShell)

Abra o PowerShell na pasta onde você clonou o repositório e rode:

```powershell
.\install.ps1
```

O script copia a skill para:

```
C:\Users\<seu-usuario>\.config\opencode\skills\rells-engine\
```

Para instalar apenas no projeto atual:

```powershell
.\install.ps1 -ProjectPath "C:\caminho\do\seu\projeto"
```

### Opção B — um comando (Linux / macOS)

```bash
chmod +x install.sh && ./install.sh
```

Copia para `~/.config/opencode/skills/rells-engine/`. Para outro projeto:

```bash
./install.sh /caminho/do/projeto
```

### Opção C — copiar manualmente

Copie esta pasta (`rells-engine-skill/`) para:

| Ambiente | Destino |
|---|---|
| OpenCode (global) | `~/.config/opencode/skills/rells-engine/` |
| OpenCode (projeto) | `<projeto>/.opencode/skills/rells-engine/` |
| Claude Code | `<projeto>/.claude/skills/rells-engine/` |

E pronto: a skill aparece na lista de skills do OpenCode/Claude Code.

### Opção D — ChatGPT / Claude.ai (sem terminal)

1. Baixe o arquivo [`PROMPT.md`](PROMPT.md) deste repositório.
2. Envie o conteúdo como **instrução personalizada** (ChatGPT) ou **instrução do projeto** (Claude.ai).
3. Anexe a transcrição (`.srt`, `.txt` ou `.vtt`) e peça os cortes.
4. Execute o `ffmpeg` localmente com os horários gerados (o comando está no [`reference/regras-completas.md`](reference/regras-completas.md)).

---

## 🚀 Como usar

No OpenCode/Claude Code, depois de instalada:

```
@rells-engine Analise a transcrição deste diretório e gere 10 cortes.
```

Se o carregador não reconhecer a skill, diga:

```
Siga as regras de .opencode/skills/rells-engine/SKILL.md e reference/regras-completas.md.
```

Fluxo aplicado automaticamente:

1. Identificar vídeo + transcrição + quantidade de cortes.
2. Ler **100% da transcrição**.
3. Priorizar **temas virais** realmente falados.
4. Pontuar cada trecho de **0 a 100** (25 pilares).
5. Gerar **JSON válido** com títulos, capas e pontuações.
6. Cortar com **ffmpeg** (após autorização), preservando a resolução original.
7. Validar com **ffprobe**.

> Processe um vídeo por vez: valide o primeiro antes de começar o segundo.

---

## 📁 Estrutura do repositório

```
rells-engine-skill/
├── README.md                    # este arquivo
├── SKILL.md                     # skill pronta (OpenCode / Claude Code)
├── PROMPT.md                    # prompt pronto para ChatGPT / Claude.ai
├── LICENSE                      # MIT
├── .gitignore
├── install.ps1                  # instalador Windows
├── install.sh                   # instalador Linux/macOS
├── reference/
│   └── regras-completas.md      # 25 pilares, pontuação, contrato JSON, temas virais
└── examples/
    └── output-exemplo.json      # exemplo de saída real
```

---

## 🧠 O que a skill faz

- **Fidelidade:** nunca altera o sentido, nunca inventa falas.
- **DNA do perfil:** prioriza temas que performam.
- **Leitura total:** lê a transcrição inteira antes de escolher.
- **25 pilares:** gancho, retenção, emoção, identificação, compartilhamento, comentários, salvamentos, curva emocional, compatibilidade com o perfil e fidelidade, entre outros.
- **Títulos e capas:** `hook_title` (3–9 palavras) e `cover_title` (até 6 palavras).
- **Grounding:** só usa linhas e timestamps presentes na transcrição; nunca costura momentos distantes.
- **Neutralidade:** avalia a qualidade do clipe, não o tema.

Classificação: **S++** (98–100), **S+** (95–97), **S** (90–94), **A** (85–89), **B** (80–84), abaixo de 80 → arquivar.

---

## 🛠️ Requisitos para cortar os vídeos

- `ffmpeg` e `ffprobe` instalados (testado com ffmpeg 9.0.1).
- Um vídeo longo e sua transcrição com timestamps (`.srt` recomendado).

Comando base (mantém a proporção original):

```powershell
ffmpeg -hide_banner -y -ss HH:MM:SS.mmm -i "entrada.mp4" -t DURACAO -map 0:v:0 -map 0:a:0 -c:v libx264 -preset medium -crf 18 -pix_fmt yuv420p -c:a aac -b:a 192k -movflags +faststart "saida.mp4"
```

---

## 📄 Licença

MIT — uso livre para fluxos legítimos de edição. Não use para atribuir ao pregador falas que ele não disse.
