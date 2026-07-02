# Skills do fluxo Matt Pocock para o Kiro

Pacote com 7 skills que aparecem como comandos de barra (`/`) no chat do Kiro.

## O que vem aqui

Comandos principais:

| Comando            | O que faz                                                            |
|--------------------|---------------------------------------------------------------------|
| `/grill-me`        | Entrevista você a fundo para afiar um plano ou design               |
| `/grill-with-docs` | Igual ao `grill-me`, mas vai criando ADRs e glossário pelo caminho  |
| `/to-prd`          | Transforma a conversa atual em um PRD e publica no issue tracker    |
| `/to-issues`       | Quebra um plano/PRD em issues de "fatia vertical" (tracer bullets)  |

As outras 3 pastas são **dependências** (os comandos acima chamam elas):

- `grilling` — usada por `/grill-me` e `/grill-with-docs`
- `domain-modeling` — usada por `/grill-with-docs`
- `setup-matt-pocock-skills` — usada por `/to-prd` e `/to-issues`

> Por isso o pacote tem 7 pastas, não 4. Sem as dependências, os comandos quebram.

## Instalação (Windows + Kiro IDE)

Escolha **uma** das opções abaixo.

### Opção 1 — script automático (mais fácil)

1. Extraia este `.zip` em qualquer pasta.
2. Dê duplo clique em **`instalar.bat`**.
3. Feche e abra o Kiro IDE de novo.

O script copia as 7 skills para `%USERPROFILE%\.kiro\skills` (ex.: `C:\Users\SEU_USUARIO\.kiro\skills`).

### Opção 2 — manual pelo Explorador de Arquivos

1. Abra o Explorador de Arquivos.
2. Na barra de endereço, cole isto e tecle Enter:
   ```
   %USERPROFILE%\.kiro\skills
   ```
   (se a pasta `.kiro` ou `.kiro\skills` não existir, crie ela.)
3. Copie as **7 pastas** de dentro de `skills\` deste pacote para lá.
4. Feche e abra o Kiro IDE de novo.

### Opção 3 — pela interface do Kiro IDE

1. No painel do Kiro, abra a seção **Agent Steering & Skills**.
2. Clique no **+** e escolha **Import a skill → Local folder**.
3. Selecione cada uma das 7 pastas dentro de `skills\` (uma de cada vez).

## Como usar

Digite `/` no chat do Kiro e escolha o comando (`/grill-me`, `/grill-with-docs`, etc.).

> **Antes** do primeiro uso de `/to-prd` ou `/to-issues` em um projeto, rode uma vez:
>
> ```
> /setup-matt-pocock-skills
> ```
>
> Isso configura, naquele repositório, onde ficam as issues (GitHub, GitLab ou markdown local) e quais labels de triage usar. Sem esse passo, `/to-prd` e `/to-issues` não sabem onde publicar.

## Global x por projeto

- Instalar em `%USERPROFILE%\.kiro\skills` deixa as skills disponíveis em **todos os projetos**.
- Para limitar a **um projeto só**, copie as 7 pastas para `.kiro\skills` dentro da pasta daquele projeto.
- Se houver uma skill global e uma de projeto com o mesmo nome, o Kiro usa a do projeto.
