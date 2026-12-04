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

A versão **0.4.0** está em `downloads/TaleCraft_0.4.0_x64-setup.exe` (NSIS,
Windows 10/11 x64) e em `downloads/TaleCraft_0.4.0_amd64.deb` (DEB, Linux
amd64). A página `download.html` concentra os botões diretos, os passos de
instalação, o aviso do SmartScreen, os requisitos, as novidades e os SHA-256.
O arquivo `downloads/SHA256SUMS.txt` acompanha os instaladores.

A newsletter oficial (<https://talecraftapp.substack.com/>) continua no rodapé e
na página de download, mas o CTA principal do site passou a ser o download. O site
não expõe o repositório de código-fonte do aplicativo.

## Se o Windows bloquear o instalador

Como o instalador ainda não tem assinatura digital, o Windows pode exibir
**“Não é possível abrir estes arquivos”** ou **“O Windows protegeu o computador”**
ao abrir o `.exe`. Isso não é uma detecção de vírus: é o bloqueio de arquivos
baixados da internet. A página `download.html` tem o passo a passo no bloco
**“Se o Windows bloquear o instalador”**. Resumo:

1. Clique com o botão direito no instalador → **Propriedades** → aba **Geral** →
   marque **Desbloquear** em “Segurança: este arquivo veio de outro computador” →
   **Aplicar** → **OK**.
2. Se o checkbox não aparecer, use o PowerShell:

   ```powershell
   cd $env:USERPROFILE\Downloads
   Unblock-File .\TaleCraft_0.4.0_x64-setup.exe
   .\TaleCraft_0.4.0_x64-setup.exe
   ```

3. Se continuar bloqueado, rode `inetcpl.cpl` e ajuste
   **Segurança → Internet → Nível personalizado → “Iniciar aplicativos e arquivos
   não seguros”** para **Avisar**. Confira também o **Smart App Control** em
   **Segurança do Windows → Controle de aplicativo e navegador**.
4. Em máquina gerenciada por empresa/escola, a política pode vir do domínio; peça
   ao administrador para liberar o instalador.

Antes de executar, confira o tamanho e o SHA-256 com o `SHA256SUMS.txt`.

## Linux

O pacote `downloads/TaleCraft_0.4.0_amd64.deb` é destinado a distribuições
baseadas em Debian/Ubuntu. Instale pelo gerenciador de pacotes ou pelo terminal:

```bash
sudo apt install ./TaleCraft_0.4.0_amd64.deb
```

O `apt` resolve as dependências do WebKitGTK quando necessário. Para conferir a
integridade antes de instalar, rode:

```bash
sha256sum TaleCraft_0.4.0_amd64.deb
```

## Telas do aplicativo

As imagens em `assets/telas/` são capturas reais do aplicativo, feitas com um banco
de demonstração isolado (nenhum dado de usuário é tocado). São **35 capturas**:
as telas do livro, a ficha do personagem, a curva por livro, o detalhe inline do
elenco com a aba Eventos, o quadro de capítulos, os mapas por escala, o editor de
mapa de cidade, de prédio e do Sistema Planetário nos fundos Negro e Branco, os
mapas dentro do livro, o editor de texto normal e maximizado, as configurações,
os gráficos e as três prévias de tema. As miniaturas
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
