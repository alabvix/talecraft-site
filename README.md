# TaleCraft — site

Landing page estática do TaleCraft, o
aplicativo desktop de planejamento de livros de ficção científica, fantasia e terror.

O site não usa bibliotecas, framework nem build. É HTML, um CSS e um JavaScript
curto — publicado como está no GitHub Pages.

## Estrutura

```
.
├── index.html                  landing page
├── download.html               página de download e instalação
├── 404.html                    página de erro
├── robots.txt
├── .nojekyll                   desliga o Jekyll no Pages
├── .github/workflows/pages.yml publicação via GitHub Actions
├── downloads/                  instalador NSIS e checksum
├── scripts/gerar-miniaturas.ps1 miniaturas de 1200px
└── assets/
    ├── css/site.css            todos os estilos (tema "Manuscrito")
    ├── js/site.js              menu, topbar, revelação e lightbox
    ├── fontes/                 Alegreya, Inter, JetBrains Mono (+ temas do app)
    ├── img/                    favicon e ícone
    └── telas/                  capturas reais do aplicativo
        └── mini/               miniaturas 1200px usadas na página
```

## Prévia local

Basta servir a pasta por HTTP (as fontes e o lightbox funcionam melhor assim):

```powershell
# na raiz deste repositório
python -m http.server 8080
# ou
npx serve .
```

Depois abra <http://localhost:8080/>.

## Download

A versão **0.3.0** está em `downloads/TaleCraft_0.3.0_x64-setup.exe` (NSIS,
Windows 10/11 x64). A página `download.html` concentra o botão direto, os passos
de instalação, o aviso do SmartScreen, os requisitos, as novidades e o SHA-256.
O arquivo `downloads/SHA256SUMS.txt` acompanha o instalador.

A newsletter oficial (<https://talecraftapp.substack.com/>) continua no rodapé e
na página de download, mas o CTA principal do site passou a ser o download. O site
não expõe o repositório de código-fonte do aplicativo.

## Telas do aplicativo

As imagens em `assets/telas/` são capturas reais do aplicativo, feitas com um banco
de demonstração isolado (nenhum dado de usuário é tocado). São **33 capturas**:
as telas do livro, a ficha do personagem, a curva por livro, o detalhe inline do
elenco com a aba Eventos, o quadro de capítulos, os mapas por escala, o editor de
mapa de cidade e de prédio, os mapas dentro do livro, o editor de texto normal e
maximizado, as configurações, os gráficos e as três prévias de tema. As miniaturas
de `mini/` têm 1200px de largura e são usadas na galeria; a versão cheia alimenta
o lightbox. O script vive no diretório do aplicativo (irmão deste):

```powershell
cd ../talecraft-app
node scripts/capturar-telas.mjs
```

Ele sobe o Vite, abre o binário de debug do Tauri via CDP, semeia personagens,
relações, mundos, localidades, mapas, facções, dois livros, o texto do capítulo e
os capítulos do livro de demonstração, e grava as imagens em
`../talecraft-site/assets/telas/` a 2400×1500 (o recorte de personagens do
capítulo tem 1941×779). As capturas da galeria usam o tema **Tundra** (claro); ao
final, o script gera também **Meus Livros** nos três temas
(`meus-livros-blade-byte`, `-old-tower` e `-tundra`).

Depois de capturar, regere as miniaturas na raiz do site:

```powershell
powershell -ExecutionPolicy Bypass -File scripts/gerar-miniaturas.ps1
```

O script grava JPEG q82 em `assets/telas/mini/` a partir de todas as capturas,
exceto a árvore familiar.

Se uma tela mudar no app, rode os dois scripts de novo e confira as dimensões no
HTML.

## Publicação

O workflow `.github/workflows/pages.yml` publica a raiz do repositório no GitHub
Pages a cada push na `main`. No repositório, em **Settings → Pages**, a origem deve
estar em **GitHub Actions**.

O instalador é servido como arquivo estático em `downloads/`; o GitHub Pages
aceita o `.exe` sem configuração extra. Para publicar outra versão, troque o
arquivo, atualize o nome nos links de `index.html` e `download.html`, regere o
`SHA256SUMS.txt` e atualize o tamanho/hash exibidos.

A página `404.html` usa caminhos absolutos com o prefixo `/talecraft-site/` — assim
ela continua estilizada mesmo quando o Pages a serve a partir de uma URL profunda.
Se o site mudar de endereço, ajuste esses caminhos e também as metatags `canonical`,
`og:url` e `og:image` do `index.html` e do `download.html`.

## Convenções

- Conteúdo em português do Brasil.
- Um único CSS, com seções numeradas; sem dependências externas.
- Tema próprio ("Manuscrito": papel, tinta e roxo), sem seletor de temas — as três
  opções do aplicativo aparecem apenas como parte do conteúdo.
- Toda imagem precisa de `width`, `height`, `alt` e `loading="lazy"` (exceto a do
  hero, que é prioritária).
- O CTA principal aponta para o **download** (`download.html`). A newsletter oficial
  (<https://talecraftapp.substack.com/>) continua no rodapé e na página de download.
  Não há links para o repositório de código-fonte; o instalador publicado é um
  binário, não o código.
