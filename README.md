# Eu culpei a IA por muito tempo: o que fica com você

Você acabou de ver a palestra. Aqui está tudo que eu prometi deixar: o workflow, as skills prontas pra instalar, e o RTK.

Isso não é o pacote inteiro do meu fluxo, é a base. Adapte pro seu jeito.

## O workflow, resumido

Três passos, do jeito que eu apresentei:

1. **`/grill-me`**: a IA te interroga até vocês dois estarem na mesma página. Nenhum código antes disso.
2. **`/to-prd`**: o que foi alinhado no grill vira um documento com problema, solução, escopo e critério de pronto.
3. **`/to-issues`**: o PRD quebra em fatias verticais (tracer bullets), prontas pra executar uma por vez.

Depois, a execução: cada fatia pronta vira uma delegação pra um subagent especializado (o `coder`, no meu caso), que roda com TDD e contexto isolado, e devolve só o essencial pra você.

O crédito desse workflow é do **Matt Pocock**, criador do AI Hero. Eu testei, adaptei, e uso todo dia. Ele documentou o próprio processo aqui:

**[5 Agent Skills I Use Every Day](https://www.aihero.dev/5-agent-skills-i-use-every-day)**: o artigo que originou tudo isso, com `grill-me`, `to-prd`, `to-issues`, `tdd`, e `improve-codebase-architecture`.

## Instalar as skills

### Se você usa Claude Code (ou Codex, ou qualquer agente compatível)

O Pocock mantém um instalador oficial que já pergunta em quais ferramentas você quer instalar. Rode isso no terminal, dentro do projeto onde você quer usar:

```bash
npx skills@latest add mattpocock/skills
```

Ele vai:
1. Perguntar quais skills você quer instalar (marque pelo menos `/grill-me`, `/to-prd`, `/to-issues`, e **`/setup-matt-pocock-skills`**).
2. Perguntar em qual agente instalar (Claude Code, Codex, etc.).
3. Depois de instalado, rode `/setup-matt-pocock-skills` uma vez no projeto. Ele configura onde ficam suas issues (GitHub, Linear, ou arquivos locais) e as labels de triagem.

Repositório oficial, com todos os detalhes: **[github.com/mattpocock/skills](https://github.com/mattpocock/skills)**

### Se você usa Kiro

O instalador oficial do Pocock não cobre Kiro ainda, então adaptei o pacote de skills pra funcionar lá. Está pronto na pasta [`skills-kiro/`](./skills-kiro/) deste repo, com instalador automático (`instalar.bat`) e um guia passo a passo (`LEIA-ME.md`).

Baixe a pasta `skills-kiro/` (ou clone este repo inteiro) e siga o `LEIA-ME.md` de dentro dela.

## RTK, pra ir além

O proxy que eu uso pra economizar token nas chamadas de ferramenta. Já vi sessão economizando mais de 90-100 mil tokens num dia.

**[github.com/rtk-ai/rtk](https://github.com/rtk-ai/rtk)**

```bash
brew install rtk
# ou, sem Homebrew:
curl -fsSL https://raw.githubusercontent.com/rtk-ai/rtk/refs/heads/master/install.sh | sh
```

Depois de instalar, configure pro Claude Code:

```bash
rtk init -g
```

## O melhor workflow é o que você adapta

Isso não é garantido de ser o melhor jeito, é o meu. Testa, quebra, ajusta pro seu projeto e pro seu time.

Se travar em algo, me chama.
