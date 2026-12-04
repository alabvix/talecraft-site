# AGENTS.md — TaleCraft site

Landing page estática do TaleCraft em GitHub Pages. Este arquivo registra estado,
convenções e armadilhas para quem continuar o trabalho.

## Estado

- Duas páginas: `index.html` (landing) e `download.html` (download e instalação),
  além de `404.html`, `robots.txt`, `.nojekyll`, README e `downloads/`.
- Tema "Manuscrito" em `assets/css/site.css` (papel `#efe7d9`, tinta `#2b2620`,
  roxo `#6a3fbf`, cobre `#a34f2b`). A seção 22 do CSS é exclusiva da página de
  download.
- **35 capturas** em `assets/telas/` (2400×1500, exceto
  `capitulo-personagens.jpg` em 1941×779, `detalhe-personagem-livro.jpg` em
  2004×680, `ficha-curva-livro.jpg` em 1328×799, `painel-livro-grafico.jpg` em
  1989×843 e `arvore-familiar.jpg` em 696×845). Miniaturas de 1200px em
  `assets/telas/mini/` (34, todas menos a árvore familiar). A galeria usa 31
  telas; as três prévias de tema ficam em `#temas` e a árvore familiar em
  `#relacoes`.
- As capturas de 29/11/2026 incluem os mapas por escala, o editor de cidade e o
  editor de prédio (cômodos e portas), a aba Mapas dentro do livro, o editor de
  texto normal e maximizado, as Configurações e a árvore de localidades. Todas
  as antigas foram regeradas com a interface de quatro abas e a topbar atual.
- As capturas de 04/12/2026 incluem o **Sistema Planetário** em fundo Negro e
  Branco, com a estrela central, órbitas, corpos celestes e o painel de
  propriedades do corpo selecionado.
- **Download 0.4.0:** `downloads/TaleCraft_0.4.0_x64-setup.exe` (NSIS, Windows
  10/11 x64), `downloads/TaleCraft_0.4.0_amd64.deb` (DEB, Linux amd64) e
  `downloads/SHA256SUMS.txt`. O botão do topo e o CTA principal da landing
  apontam para `download.html`; a seção `#download` também oferece os arquivos
  diretos. O tamanho e os hashes aparecem no `download.html` e no
  `SHA256SUMS.txt` — atualize os dois ao trocar os instaladores.
- Publicação via `.github/workflows/pages.yml` (GitHub Actions → Pages).
- **Repositório público** (GitHub Pages no plano gratuito exige source público).
  O app continua privado. As notas das versões ficam no repositório separado
  <https://github.com/alabvix/talecraft-releases>; o instalador público fica no
  próprio site.
- **Newsletter oficial:** <https://talecraftapp.substack.com/> — continua no
  rodapé e na página de download, mas o **CTA principal agora é o download**. O
  site **não** divulga o repositório de código-fonte nem issues.
- Sem `gh` CLI nesta máquina: o push e a publicação são tarefas do usuário.

## Como validar

- Servir a pasta por HTTP (`python -m http.server 8080`) e abrir no navegador.
- Conferir que todos os `src`/`href` relativos existem, incluindo
  `download.html`, `downloads/TaleCraft_0.4.0_x64-setup.exe`,
  `downloads/TaleCraft_0.4.0_amd64.deb` e `downloads/SHA256SUMS.txt`.
- Conferir que o hash do `SHA256SUMS.txt` bate com o instalador e com o bloco de
  integridade do `download.html`.
- Conferir que não há `U+FFFD` (caractere de substituição) nos arquivos.
- Verificar o layout em ~1600px, ~900px e ~420px; o menu vira hambúrguer em 820px.
- O lightbox usa `<dialog>`; testar teclado (setas, Esc) e clique no fundo.

## Armadilhas

- **Windows + acentos**: nunca use `Get-Content`/`Set-Content` em arquivos com
  acento; eles corrompem o encoding. Use a ferramenta `edit`/`write` ou
  `[IO.File]::ReadAllText/WriteAllText` com `UTF8Encoding($false)`.
- **Sem visão de imagem** no ambiente do agente: valide as capturas por dimensão e
  peso; peça conferência visual ao usuário quando importar.
- **Não invente telas**: as imagens vêm do app real, com dados de demonstração.
  Ao recapturar, use o banco de demonstração do `capturar-telas.mjs` e atualize
  as duas versões (cheia e `mini/`).
- **Não há arte de mundo** no projeto: a ficha do mundo mostra o placeholder real.
- **Duas versões de cada tela**: a galeria usa `mini/`; o lightbox usa a versão
  cheia (`data-cheia`). Ao trocar uma captura, atualize as duas.
- **Tema da captura não é automático**: o capturador fixa `talecraft.tema` em
  `tundra` antes da galeria (para o papel claro da landing) e gera as três
  prévias de Meus Livros no fim. Ele também fixa `talecraft.menuRetraido` em `0`
  e `talecraft.escalaLeitura` em `100`; sem isso, o localStorage do WebView2
  vaza entre execuções e o menu/escala saem diferentes.
- **`capitulo-personagens` é um recorte de elemento.** A imagem tem 1941×779
  (proporção própria) e usa a classe `.tela--faixa` para ocupar as duas colunas
  sem cortar nomes e controles. Não a force no `aspect-ratio: 8 / 5` das demais,
  nem a coloque em uma coluna só em telas largas.
- O tema da landing é próprio. Não adicione seletor de tema nem copie o seletor do
  aplicativo.
- **Sem links para o código-fonte:** não adicione GitHub, issues ou o repositório
  do app à página. O instalador é um binário publicado em `downloads/`; a
  newsletter (<https://talecraftapp.substack.com/>) continua como acompanhamento.
- **Instalador versionado:** o nome dos arquivos carrega a versão
  (`TaleCraft_0.4.0_x64-setup.exe` e `TaleCraft_0.4.0_amd64.deb`). Ao gerar uma
  build nova, troque os arquivos e atualize todos os links do `index.html` e do
  `download.html`, os tamanhos exibidos, os hashes e o `SHA256SUMS.txt`. Não
  sobrescreva um arquivo antigo mantendo o nome.
- **Caminhos absolutos**: só a `404.html` usa `/talecraft-site/...` (para funcionar em
  URLs profundas do Pages). `index.html` e `download.html` apontam
  `canonical`/`og:*` para esse domínio. Se o repositório ou o domínio mudar,
  atualize os três arquivos.
- **Pesos das fontes**: `fontes.css` declara 500/600/700 apontando para os arquivos
  400 herdados do app. É intencional (mesma tipografia do aplicativo); não troque os
  arquivos sem conferir o desenho das telas.

## Regenerar as capturas

No diretório do aplicativo (irmão deste):

```powershell
node scripts/capturar-telas.mjs
```

Requisitos: `npm install` feito, binário de debug compilado
(`cargo build --manifest-path src-tauri/Cargo.toml`) e Vite (o script sobe sozinho).
As imagens são gravadas em `../talecraft-site/assets/telas/`. Depois regere
`mini/` a partir da raiz do site:

```powershell
powershell -ExecutionPolicy Bypass -File scripts/gerar-miniaturas.ps1
```

O script grava 1200px de largura em JPEG q82 e ignora `arvore-familiar.jpg`.

---

## Próximos passos (04/12/2026)

1. **Revisar as capturas no navegador:** o agente não vê imagens; confira as 31
   telas da galeria, em especial `mapas-kepler`, `mapa-editor`,
   `mapa-sistema-planetario`, `mapa-sistema-planetario-branco`, `mapa-predio`,
   `mapas-livro`, `capitulo-escrita`, `capitulo-escrita-maximizada` e
   `configuracoes`, além das três prévias de tema. Veja em ~1600px, ~900px e
   ~420px (o recorte `capitulo-personagens` vira faixa).
2. **Conferir os instaladores:** rodar `TaleCraft_0.4.0_x64-setup.exe` em uma
   máquina Windows limpa e instalar `TaleCraft_0.4.0_amd64.deb` em uma máquina
   Linux baseada em Debian/Ubuntu; confirmar a versão na splash/topbar e o aviso
   do SmartScreen no Windows. Os hashes têm de bater com o `SHA256SUMS.txt`.
3. **Visibilidade do source:** manter o repositório público (GitHub Pages no
   plano gratuito) ou migrar para Cloudflare Pages/Netlify com repositório
   privado.
4. **Acompanhar o app:** quando chegarem a exportação do livro e o instalador de
   macOS, atualizar `#recursos`, `#roadmap`, `download.html` e as capturas.
5. Último commit: ver `git log` — esta atualização trouxe a página de download,
   os instaladores 0.4.0 para Windows e Linux e as capturas do Sistema
   Planetário, dos mapas e da escrita.
