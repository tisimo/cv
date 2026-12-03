# Instruções para o Claude — CV do Tiago Silva

Este repositório é o CV do Tiago em LaTeX. Fala com ele em **português de Portugal** e trata-o
por "tu". O conteúdo do CV é em **inglês**.

> O repositório é **público**: não escrevas aqui (nem em commits) nada que não deva estar no CV.

## Preparar um PC novo

1. **LaTeX:** instalar o MiKTeX (Windows: `winget install MiKTeX.MiKTeX`) ou o TeX Live. No MiKTeX,
   activar "instalar pacotes em falta automaticamente". Pacotes usados pela classe: `inputenc`,
   `fontenc`, `lmodern`, `geometry`, `hyperref`, `titlesec`, `enumitem`, `array`, `tabularx`,
   `graphicx`, `etoolbox`.
2. **Ferramentas de verificação:** `pdftoppm`, `pdftotext` e `pdfinfo`. Vêm com o MiKTeX; noutro
   sistema, instalar o `poppler-utils`.
3. **Skills de CV:** já estão no repositório, em `.claude/skills/` (`tech-resume-optimizer`,
   `resume-ats-optimizer`, `resume-tailor`, `resume-quantifier`), por isso o Claude Code carrega-as
   ao abrir esta pasta. Origem: `github.com/Paramchoudhary/ResumeSkills`, commit `74ae19e`, licença
   MIT (ver `.claude/skills/LICENSE-ResumeSkills`). Não é preciso instalar mais nada.

## Estrutura

| Ficheiro | O que é |
|---|---|
| `tiago_silva_cv/main.tex` | Documento principal: dados de contacto e ordem das secções (`\input`) |
| `tiago_silva_cv/tiago-cv.cls` | Classe: margens, espaçamentos, cabeçalho com foto, macros `\cvsubheading`, `\cvprojectheading`, `\cvoneline` |
| `tiago_silva_cv/sections/*.tex` | Uma secção por ficheiro (`soft-skills.tex` existe mas não está incluída) |
| `tiago_silva_cv/assets/tiago_photo.png` | Foto do cabeçalho |
| `tiago_silva_cv/compile-pdf.ps1` | Script de compilação (PowerShell) |
| `tiago_silva_cv/main.pdf` | PDF compilado |
| `cvTiagoSilva.pdf` | **O PDF que o Tiago envia.** Tem de ser sempre igual a `tiago_silva_cv/main.pdf` |
| `tiago_silva_cv/tiago_silva_cv.tex` | Versão antiga num só ficheiro (Letter). Não é usada |

## Compilar e verificar (sempre, depois de qualquer alteração)

```powershell
cd <repo>\tiago_silva_cv
.\compile-pdf.ps1
Copy-Item -Force .\main.pdf ..\cvTiagoSilva.pdf
```

Antes de dizer que está feito, confirmar:

- `pdfinfo main.pdf` diz **`Pages: 1`** (o CV tem de caber numa página A4);
- `build/main.log` sem `Overfull` e sem erros (`^!`);
- renderizar a página (`pdftoppm -r 110 -png build/main.pdf <pasta-temporária>/cv`) e **olhar para a
  imagem**: datas coladas ao texto, linhas partidas e espaços estranhos não aparecem no log;
- `pdftotext -layout main.pdf -` lê-se bem (é o que um ATS vê);
- `cvTiagoSilva.pdf` é igual a `main.pdf`.

Se passar para 2 páginas, apertar primeiro o conteúdo (pontos mais curtos, actividades numa linha) e só
depois o layout. Dizer ao Tiago o que se cortou.

## Regras de conteúdo

- **Objectivo de carreira:** passar de full-stack para perfil **Backend / Cloud Infrastructure / DevOps**
  (com o mestrado em Cibersegurança e Administração de Sistemas a apoiar o lado de segurança).
- **Tom:** denso, fácil de ler na diagonal, verbos de acção, métricas concretas, impacto arquitectural.
  **Proibido:** chavões de RH como "deep passion", "thrive in agile environments", "highly motivated",
  "results-driven", e verbos inflacionados ("spearheaded", "pioneered") quando não correspondem à realidade.
- **Nunca inventar métricas nem competências.** A skill `resume-quantifier` sugere estimar números:
  aqui não. Perguntar o valor real ao Tiago; sem número, o ponto fica sem número. Só pôr tecnologias que
  ele consiga explicar a fundo numa entrevista.
- As skills instaladas seguem convenções dos EUA. Em Portugal a **foto fica** no CV; ignorar "no photo".
- Alterações em série: explicar o que se muda e porquê, e aplicar quando ele disser "faz".

## Git

- **O Tiago faz todas as operações de Git** (commit, push, branches). Dar-lhe os comandos exactos em
  PowerShell, com `cd` para a pasta do repositório no início e `git add` com caminhos explícitos (nunca
  `git add .`).
- Antes dos comandos de commit, dar-lhe uma **verificação manual** passo a passo (abrir o PDF com
  `Start-Process msedge (Resolve-Path .\cvTiagoSilva.pdf)`, recompilar, `git diff --stat`) e esperar que confirme.
- Mensagens de commit em inglês, **sem linhas de atribuição a IA** (nada de `Co-Authored-By`).
- `tiago_silva_cv/build/` tem ficheiros intermédios da compilação; não os incluir em commits de conteúdo.
