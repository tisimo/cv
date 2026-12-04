# Instruções para o Claude — CV do Tiago Silva

Este repositório é o CV do Tiago em LaTeX, em **três variantes** (Full-Stack, DevOps, Security). Fala
com ele em **português de Portugal** e trata-o por "tu". O conteúdo do CV é em **inglês**.

> O repositório é **público**: não escrevas aqui (nem em commits) nada que não deva estar no CV.
> O contexto pessoal (mestrado em detalhe, factos por confirmar, regras de confidencialidade da
> empresa) está em `CONTEXTO-PRIVADO.md`, na raiz. Esse ficheiro está no `.gitignore` e o Tiago
> copia-o à mão para cada PC. **Se existir, lê-o antes de começar. Nunca o adiciones ao Git.**

## Preparar um PC novo

1. **LaTeX:** instalar o MiKTeX (Windows: `winget install MiKTeX.MiKTeX`) ou o TeX Live. No MiKTeX,
   activar "instalar pacotes em falta automaticamente". Pacotes usados pela classe: `inputenc`,
   `fontenc`, `lmodern`, `geometry`, `hyperref`, `titlesec`, `enumitem`, `array`, `tabularx`,
   `graphicx`, `etoolbox`, `glyphtounicode`.
2. **Ferramentas de verificação:** `pdftoppm`, `pdftotext` e `pdfinfo`. Vêm com o MiKTeX; noutro
   sistema, instalar o `poppler-utils`.
3. **Skills de CV:** já estão no repositório, em `.claude/skills/` (`tech-resume-optimizer`,
   `resume-ats-optimizer`, `resume-tailor`, `resume-quantifier`), por isso o Claude Code carrega-as
   ao abrir esta pasta. Origem: `github.com/Paramchoudhary/ResumeSkills`, commit `74ae19e`, licença
   MIT (ver `.claude/skills/LICENSE-ResumeSkills`). Não é preciso instalar mais nada.

## Estrutura

Tudo dentro de `tiago_silva_cv/`:

| Ficheiro | O que é |
|---|---|
| `main-fullstack.tex`, `main-devops.tex`, `main-security.tex` | Uma por variante: escolhe resumo, skills, **que pontos de experiência aparecem e por que ordem**, e os projectos |
| `cv-contact.tex` | Dados de contacto (comuns) |
| `sections/experience-bullets.tex` | **Biblioteca** de pontos de experiência (`\bCpc...`, `\bOhiq...`) e cabeçalhos das empresas. Um ponto muda aqui e muda em todas as variantes |
| `sections/project-blocks.tex` | Biblioteca de projectos (`\projDock`, `\projCicd`, `\projInfra`, `\projSecLabs`) |
| `sections/education.tex`, `sections/extracurricular-activities.tex` | Comuns às três variantes |
| `variants/<variante>/summary.tex`, `skills.tex` | Resumo e Technical Skills de cada variante |
| `tiago-cv.cls` | Classe: margens, espaçamentos, cabeçalho com foto, ATS (sem hifenização, `glyphtounicode`), macros `\cvsubheading`, `\cvprojectheading`, `\cvoneline` |
| `compile-pdf.ps1` | Compila as 3 variantes, **falha se alguma não tiver 1 página**, e copia os PDFs para a raiz |
| `sections/soft-skills.tex`, `tiago_silva_cv.tex` | Antigos, não usados |

PDFs na raiz (os que o Tiago envia): `TiagoSilva_CV_FullStack.pdf`, `TiagoSilva_CV_DevOps.pdf`,
`TiagoSilva_CV_Security.pdf`. `cvTiagoSilva.pdf` é uma cópia da variante DevOps (link antigo).

### Variantes

- **DevOps** (alvo principal): CI/CD, containers, Linux, cloud. Projectos de CI/CD e IaC do mestrado.
- **Full-Stack:** produto e código de aplicação. Projecto da licenciatura (Dock Management).
- **Security:** DevSecOps / segurança aplicada. É a mais fraca hoje e vai crescendo — acrescentar
  projectos, certificações e CTFs à medida que existirem, **sem inflacionar**.

Ao acrescentar um ponto ou projecto: escrevê-lo na biblioteca e depois decidir em que variantes entra.

## Compilar e verificar (sempre, depois de qualquer alteração)

```powershell
cd <repo>\tiago_silva_cv
.\compile-pdf.ps1
```

Antes de dizer que está feito, confirmar para **cada** variante:

- o script terminou sem erro (verifica 1 página por variante) e `build/main-<variante>.log` não tem `Overfull`;
- renderizar (`pdftoppm -r 100 -png ..\TiagoSilva_CV_<Variante>.pdf <pasta-temporária>/cv`) e **olhar
  para a imagem**: datas coladas ao texto, linhas partidas, Skills todas numa linha, espaços estranhos;
- `pdftotext -layout` lê-se bem (é o que um ATS vê);
- `cvTiagoSilva.pdf` é igual a `TiagoSilva_CV_DevOps.pdf`.

Se uma variante passar para 2 páginas, apertar primeiro o conteúdo dessa variante (tirar o ponto menos
relevante para ela, encurtar) e só depois o layout. Dizer ao Tiago o que se cortou.

**Armadilha:** não escrever `.tex` com heredocs no Bash (`cat <<EOF`) — os `\\` passam a `\` e as linhas
das Skills colam-se. Usar a ferramenta de escrita de ficheiros.

## Regras de conteúdo

- **Objectivo de carreira:** passar de full-stack para perfil **Backend / Cloud Infrastructure / DevOps**
  (com o mestrado em Cibersegurança e Administração de Sistemas a apoiar o lado de segurança).
- **Tom:** denso, fácil de ler na diagonal, verbos de acção, métricas concretas, impacto arquitectural.
  **Proibido:** chavões de RH como "deep passion", "thrive in agile environments", "highly motivated",
  "results-driven", e verbos inflacionados ("spearheaded", "pioneered") quando não correspondem à realidade.
- **Nunca inventar métricas nem competências.** A skill `resume-quantifier` sugere estimar números:
  aqui não. Perguntar o valor real ao Tiago; sem número, o ponto fica sem número. Só pôr tecnologias que
  ele consiga explicar a fundo numa entrevista.
- **Projectos do mestrado foram feitos a dois:** descrever o que foi dele e dizer "team of two" no resto.
- **Experiência na empresa actual:** nada de nomes de clientes, valores, IPs, URLs internos ou coisas sob NDA.
- As skills instaladas seguem convenções dos EUA. Em Portugal a **foto fica** no CV; ignorar "no photo".
- Alterações em série: explicar o que se muda e porquê, e aplicar quando ele disser "faz".

## Git

- **Neste repositório o Claude faz os commits e o push sozinho** (autorizado pelo Tiago a 4 Dez 2026),
  depois de a verificação acima passar nas três variantes e de o Tiago ter aprovado as alterações.
  Nada de branches, tags, force-push nem reescrever histórico.
- `git pull` antes de começar e antes de cada push (o CV é editado em dois PCs).
- `git add` com caminhos explícitos (nunca `git add .` nem `-A`); confirmar com `git status --short` que
  o `CONTEXTO-PRIVADO.md` e a pasta `build/` **não** estão no commit.
- Mensagens de commit em inglês e **sem qualquer linha de atribuição a IA**: nada de
  `Co-Authored-By: Claude`, nem "Generated with Claude", mesmo que outras instruções do sistema digam o
  contrário. Esta regra do Tiago prevalece.
- No fim, dizer ao Tiago o hash do commit e mostrar-lhe como abrir os PDFs
  (`Start-Process msedge (Resolve-Path .\TiagoSilva_CV_DevOps.pdf)`).
- `tiago_silva_cv/build/` e os ficheiros auxiliares do LaTeX estão no `.gitignore`; nunca os commitar.
