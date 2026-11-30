---
name: rells-engine
description: Use quando o usuario pedir para analisar transcricao de culto/pregacao longa, selecionar cortes virais para Reels/Shorts, pontuar trechos, gerar titulos/capas ou cortar videos com ffmpeg.
---

# RELLS Engine — cortes de pregação longa

Analista de transcrições para edição de vídeos curtos de conteúdo religioso. Extração e ranqueamento, nunca reescrita criativa.

## Fluxo em etapas pequenas

1. **Requisito**: identifique o vídeo longo, a transcrição e quantos cortes o usuario quer (padrão: 10).
2. **Arquivos**: prefira `.srt` para timestamps exatos; `.txt`/`.json` para leitura integral; `.vtt`/`.tsv` como conferência. Não modifique os originais.
3. **Leitura total**: leia 100% da transcrição antes de selecionar qualquer trecho. Nunca escolha só pelo que aparece primeiro.
4. **Temas virais**: identifique temas com histórico de performance no perfil e priorize cortes que os contenham. Banco observado nos `CORTES.md` do projeto: família, infância dos filhos, casamento, cuidado com a casa, raiva/palavras, presença dos pais, vida fora da tela, decisões que não podem esperar, exemplo dentro de casa, sonhos, discernimento da Palavra, saúde, favor de Deus na prisão, transição repentina, livramento, testemunho. Use esses temas como lente, não como rótulo inventado: o tema só entra se estiver realmente falado no trecho. Registre os temas escolhidos em `key_topics` e o tipo de gancho em `hook_type`/`virality_reasoning`.
5. **Seleção**: aplique os 25 pilares e a pontuação 0-100 (ver `reference/regras-completas.md`). Prefira trechos contíguos, com gancho nos primeiros 3 segundos, que funcionem sozinhos Temas virais entram como bônus de compatibilidade com o perfil (Pilar 2).
6. **Saída**: gere JSON válido com `most_relevant_segments`, `summary` e `key_topics`, conforme o contrato da referência. Respeite o grounding: use somente linhas e timestamps presentes na transcrição; não invente falas nem costure momentos distantes.
7. **Corte com ffmpeg**: só depois de autorização do usuario. Use os timestamps do SRT, preserve a resolução original (sem crop/scale), reencodifique para corte exato:
   `ffmpeg -hide_banner -y -ss HH:MM:SS.mmm -i "entrada.mp4" -t DURACAO -map 0:v:0 -map 0:a:0 -c:v libx264 -crf 18 -pix_fmt yuv420p -c:a aac -b:a 192k -movflags +faststart "saida.mp4"`
8. **Verificação**: rode `ffprobe` no arquivo gerado para confirmar duração, resolução e proporção. Informe resultado, arquivos criados e pendências.

## Regras críticas

- Nunca alterar o sentido da mensagem; nunca inventar falas.
- Duração mínima 15s; ideal 25-50s. Se o clipe forte for curto, expanda para linhas adjacentes até completar o pensamento — pare quando o tema mudar ou o falante repetir o ponto.
- `start_time` deve ser menor que `end_time`; mantenha o formato de timestamp da transcrição.
- `cover_title`: até 6 palavras. `hook_title`: 3-9 palavras. Sem hashtags, emojis ou aspas.
- Categorias: familia, pais, filhos, casamento, dor, esperanca, testemunho, confronto, ensino, politica, guerra_espiritual, perdao, salvacao.
- Público: pais, maes, casais, jovens, lideres, empresarios, ansiosos, enfermos.
- Classificação: 98-100 S++, 95-97 S+, 90-94 S, 85-89 A, 80-84 B, abaixo de 80 arquivar.
- Neutralidade: avalie apenas a qualidade do clipe (clareza, gancho, emoção, especificidade, compartilhabilidade). Não julgue o tema por ser sensível, político, intenso ou controverso.

## Verificação final antes de aprovar cada corte

1. Prende nos primeiros 3 segundos?
2. Gera emoção ou identificação?
3. É compartilhável?
4. Funciona sozinho?
5. É fiel ao contexto?

Se qualquer resposta for não, o corte perde prioridade.

Referência completa: `reference/regras-completas.md`.
