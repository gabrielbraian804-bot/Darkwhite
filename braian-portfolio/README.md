# Portfólio — Gabriel Braian (BRYAN)

Site pessoal em um único arquivo HTML, sem build, sem instalação. Abra o `index.html`
no navegador e está funcionando.

## Arquivos

| Arquivo | Para que serve |
| --- | --- |
| `index.html` | O site inteiro: hero, sobre, skills, projetos, jornada e contato. CSS e JS estão dentro dele. |
| `foto.jpg` | Sua foto no cartão do Sobre (221×226, vinda do CV). Para trocar por uma de celular, veja abaixo. |
| `cv.pdf` | Currículo de uma página. O botão "Download CV" abre este arquivo. |
| `cv.html` | Fonte do PDF, em tema claro e formato A4. |
| `og.png` | Imagem que aparece quando alguém compartilha o link (1200×630). |
| `og.html` | Fonte da imagem acima. |
| `perfil-github.md` | Bio e README de perfil do GitHub, prontos para colar. |
| `readme-jarvis.md` | README para o repositório do JARVIS. |
| `404.html` | Página de erro, no mesmo visual. |

## Foto no cartão do Sobre

Dois caminhos:

1. **Anexar pela página (rápido).** Abra o `index.html` direto do disco e clique em
   **Anexar foto**, no canto do cartão. A imagem aparece na hora e fica guardada no
   navegador. Serve para conferir como fica — esse botão só existe quando a página é
   aberta do disco, então ele não aparece para quem visita o site publicado.
2. **Publicar de verdade.** Salve a foto como `foto.jpg` dentro desta pasta. Ela entra
   no cartão automaticamente e vai junto quando você publicar.

Recomendado para a foto: vertical (proporção 4:5), no mínimo 800px de largura, com o
rosto na metade de cima do enquadramento — o cartão corta as bordas para preencher.

## Publicar (GitHub Pages)

1. Crie um repositório público, por exemplo `portfolio`.
2. Envie todos os arquivos desta pasta para a raiz do repositório.
3. No repositório: **Settings → Pages → Source: Deploy from a branch → Branch: `main` / `/root` → Save**.
4. Em um ou dois minutos o site fica em `https://gabrielbraian804-bot.github.io/portfolio/`.

Depois de publicado, troque no `<head>` do `index.html` os caminhos relativos das
imagens (`og.png`) pela URL completa, porque WhatsApp e LinkedIn nem sempre resolvem
caminho relativo:

```html
<meta property="og:image" content="https://gabrielbraian804-bot.github.io/portfolio/og.png">
```

## Atualizar o currículo

1. Abra o `cv.html` no navegador.
2. `Ctrl+P` → destino **Salvar como PDF** → papel A4 → margens padrão → sem cabeçalho e rodapé.
3. Substitua o `cv.pdf` gerado.

## O que editar no `index.html`

- **Textos**: estão direto no HTML, na seção correspondente (`<section id="about">`, `#skills`, etc.).
- **Projetos**: os cartões ficam em `<div class="work-grid">` e o conteúdo do modal está no objeto `PROJECTS`, perto do fim do arquivo.
- **Porcentagens das barras**: atributo `data-val` de cada `.bar-fill`.
- **Estatísticas**: `data-count` e `data-suffix` de cada contador.
- **Cores**: todas no bloco `:root`, no começo do `<style>`. O tema claro redefine as mesmas variáveis em `:root[data-theme="light"]`.
- **Links**: e-mail aparece em três lugares (contato, formulário e `CV_TEXT`); o GitHub em `GITHUB` e no botão `social`.

## Pendências

- [x] Colocar `foto.jpg` na pasta. (a atual é pequena: 221px, vem do CV — trocar por uma de 800px+ deixa o rosto nítido)
- [ ] Conferir se as porcentagens das barras estão honestas.
- [ ] Revisar o texto do Devart (hoje descreve só "primeiro repositório em HTML").
- [x] Telefone (99) 98545-9787 e botão de WhatsApp no site.
- [ ] Publicar e colar o link na bio do GitHub.
