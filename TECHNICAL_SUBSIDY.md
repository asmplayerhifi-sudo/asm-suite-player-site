# SUBSÍDIO TÉCNICO — ASM Suite Player Website (`asm-suite-player-site`)

> Documento estritamente factual baseado na leitura integral dos **19 arquivos** do repositório `C:\DEV\APPS\asm-suite-player-site` e em verificação cruzada pontual com o repositório local do produto ASM (`C:\DEV\APPS\music_center`). Nenhuma alteração de código foi realizada.

---

## 1. Visão Geral

- **Finalidade do repositório:** Site oficial estático e bilíngue (**EN / PT-BR**) do aplicativo **ASM Suite Player**, hospedado via **GitHub Pages** em `https://asmplayerhifi-sudo.github.io/asm-suite-player-site/` (`pt/` para português do Brasil).
- **Objetivo funcional predominante:** Atuar como página institucional, divulgação de escopo OAuth 2.0 do Google Drive (`https://www.googleapis.com/auth/drive.readonly`) para verificação de aplicativo Google, e hospedagem de Política de Privacidade, Termos de Serviço e canais de Contato/Suporte.
- **Histórico Git verificado (`git log`):**
  - `bdc79ef` (`2026-10-28 20:57:03 -0300`, autor `asmplayerhifi-sudo <asm.player.hifi@gmail.com>`): criação inicial do site bilíngue com 18 arquivos (`2457 insertions`).
  - `eda6b92` (`2026-10-28 21:20:59 -0300`, autor `Anderson Ferreira Canel <ANDERSONFCANEL@GMAIL.COM>`): atualização do `logo.png`, adição do segundo token de verificação Google (`googlef283ab7d643a1a4c.html` + `<meta>`) e inclusão de JSON-LD Schema.org em `index.html` e `pt/index.html`.
- **Remote configurado:** `origin` → `https://github.com/asmplayerhifi-sudo/asm-suite-player-site.git`.

---

## 2. Inventário Tecnológico Real

| Camada / Recurso | Implementação Real Verificada | Observações Factuais |
|---|---|---|
| **HTML** | HTML5 estático (8 páginas + 2 arquivos de verificação Google) | Sem engine de templates ou gerador estático. `index.html` e `pt/index.html` usam extensos estilos inline (`style="..."`) nas seções `#purpose` e `#privacy`. |
| **CSS** | CSS3 puro em `assets/css/style.css` (515 linhas, 10.836 bytes) | Custom properties (`:root`), Flexbox, CSS Grid (`auto-fit`, `minmax(320px, 1fr)`), `backdrop-filter: blur(...)`, gradiente em texto com `-webkit-background-clip: text`, media queries em `900px` e `640px`. |
| **JavaScript** | Vanilla JS ES6+ em `assets/js/main.js` (65 linhas, 2.199 bytes) | Zero frameworks/bibliotecas; listener único `DOMContentLoaded`; APIs usadas: DOM (`querySelector*`, `classList`), `scrollIntoView`, `window.location.pathname`, `navigator.clipboard.writeText`, `setTimeout`. |
| **Fontes e Ícones (CDNs)** | Google Fonts (`Inter` pesos 400, 500, 600, 700, 800) + Font Awesome `6.4.0` via `cdnjs.cloudflare.com` | Carregados nas 8 páginas; `<link rel="preconnect">` para `fonts.googleapis.com` e `fonts.gstatic.com`; sem `integrity` (SRI) no link do `cdnjs`. |
| **SEO & Metadados** | `<link rel="canonical">`, `hreflang`, `<meta name="robots" content="index, follow">`, Open Graph, Twitter Card, JSON-LD `SoftwareApplication`, `sitemap.xml`, `robots.txt` | Open Graph completo apenas em `index.html`/`pt/index.html`; parcial em `privacy.html`/`pt/privacy.html` (sem `og:image`/Twitter); ausente em `terms.html` e `contact.html`. |
| **GitHub Pages & PWA** | `.nojekyll` (0 bytes), `site.webmanifest` (317 bytes) | `.nojekyll` desativa Jekyll no GitHub Pages. `site.webmanifest` define `display: "standalone"`, tema `#0B1120` e 1 ícone. |
| **Assets Gráficos** | `assets/images/logo.png` (1.390.482 bytes, `1024x1024` px) e `assets/images/logo.svg` (3.082 bytes, `viewBox="0 0 512 512"`) | Apenas `logo.png` é referenciado (favicon, navbar `38x38`, footer `32x32`, OG/Twitter/JSON-LD, manifest). `logo.svg` não é referenciado em lugar nenhum. |
| **Build / Package Managers** | Inexistente | Sem `package.json`, bundler, compilador ou etapa de build. |

---

## 3. Mapeamento Arquitetural & Diretórios

O repositório possui **19 arquivos** organizados em 3 níveis:

```text
asm-suite-player-site/
├── .nojekyll                      # Desativa processamento Jekyll no GitHub Pages (0 B)
├── README.md                      # Documentação bilíngue do site (18 linhas / 834 B)
├── robots.txt                     # Libera crawling total e aponta sitemap.xml (3 linhas / 106 B)
├── site.webmanifest               # Manifesto PWA básico (15 linhas / 317 B)
├── sitemap.xml                    # Mapa XML com 8 URLs e xhtml:link alternates (67 linhas / 3.836 B)
├── google3342b60c19189181.html    # Token HTML de verificação Google Search Console (53 B)
├── googlef283ab7d643a1a4c.html    # Segundo token HTML de verificação Google (54 B)
├── index.html                     # Landing page EN (440 linhas / 24.152 B)
├── privacy.html                   # Política de Privacidade EN (194 linhas / 9.900 B)
├── terms.html                     # Termos de Serviço EN (133 linhas / 6.637 B)
├── contact.html                   # Contato e Suporte EN (119 linhas / 5.904 B)
├── pt/
│   ├── index.html                 # Landing page PT-BR (440 linhas / 25.213 B)
│   ├── privacy.html               # Política de Privacidade PT-BR (194 linhas / 10.845 B)
│   ├── terms.html                 # Termos de Serviço PT-BR (133 linhas / 7.003 B)
│   └── contact.html               # Contato e Suporte PT-BR (119 linhas / 6.120 B)
└── assets/
    ├── css/
    │   └── style.css              # Design system e estilos compartilhados (515 linhas / 10.836 B)
    ├── js/
    │   └── main.js                # Script único compartilhado (65 linhas / 2.199 B)
    └── images/
        ├── logo.png               # Logotipo PNG 1024x1024 usado nas páginas (1.390.482 B)
        └── logo.svg               # Logotipo vetorial 512x512 não referenciado (3.082 B)
```

### Padrões Estruturais Observados
- **Duplicação controlada por idioma:** As páginas em `pt/` espelham linha a linha a estrutura das páginas na raiz, ajustando caminhos relativos para `../assets/...` e `../site.webmanifest`.
- **Assimetria estrutural entre páginas:**
  - `index.html` e `pt/index.html` não utilizam `<main>` ao redor do conteúdo e possuem rodapé expandido de 4 colunas (`.footer-grid` + `.footer-bottom`).
  - `privacy.html`, `terms.html`, `contact.html` (e equivalentes em `pt/`) utilizam `<main class="container doc-container">` e possuem rodapé mínimo contendo apenas `.footer-bottom`.

---

## 4. Mapeamento Funcional & Interface

> **Modais e formulários (`<form>`):** Não existem modais nem formulários HTML em nenhuma página do repositório.

### 4.1 Páginas HTML (EN e espelhos PT-BR)

| Página | Estrutura Principal | Status Funcional |
|---|---|---|
| `index.html` / `pt/index.html` | Navbar fixa; Hero + bloco explícito de finalidade OAuth (`#purpose`); Grade de 15 cards de recursos (`#features`); Fluxo de 6 etapas (`#how-it-works`); Resumo de privacidade (`#privacy`); Footer de 4 colunas. | **Implementada** (com defeitos pontuais em SEO/i18n PT-BR e ancoragem sob navbar fixa). |
| `privacy.html` / `pt/privacy.html` | Navbar fixa; `<main class="doc-container">` com caixa resumo e 7 seções jurídicas (inclui escopo `drive.readonly`, retenção, revogação, GDPR/LGPD e contato); Footer compacto. | **Implementada** (conteúdo diverge em pontos técnicos do código ASM real). |
| `terms.html` / `pt/terms.html` | Navbar fixa; `<main class="doc-container">` com 8 cláusulas de Termos de Serviço; Footer compacto. | **Implementada** (cláusula de PI diverge do arquivo `LICENSE` do produto). |
| `contact.html` / `pt/contact.html` | Navbar fixa; `<main class="doc-container">` com 3 cards (E-mail Oficial com cópia JS, Repositório GitHub, Issues GitHub) + seção Tempo de Resposta (`mailto:`); Footer compacto. | **Implementada / Parcial** (botão de cópia tem limitações JS). |

### 4.2 Inventário Completo de Menus, Botões, Links e Ações JS

| Elemento / Localização | Ação Executada | Classificação | Observações Verificadas |
|---|---|---|---|
| **Logo da Navbar** (`.brand-logo` em todas as 8 páginas) | Navega para `index.html` (ou `pt/index.html` estando em `/pt/`). | **Implementada** | Funciona localmente no respectivo idioma. |
| **Botão Hambúrguer Mobile** (`#mobileToggle` em todas as 8 páginas) | Em `<=640px`, alterna classe `.active` em `#navLinks` e alterna classes `fa-bars` ↔ `fa-xmark` no `<i>` interno (`main.js` L8-20). | **Parcial** | Não atualiza `aria-expanded`; ao fechar o menu via clique em âncora `#...`, o ícone permanece travado em `fa-xmark`. |
| **Links da Navbar — Páginas Internas** (`Home`/`Início`, `Privacy Policy`, `Terms of Service`, `Contact`) | Navegam entre as páginas HTML no mesmo idioma. | **Implementada** | Cada página já marca `class="active"` estaticamente no HTML; `main.js` L41-48 reforça por `pathname`. |
| **Links da Navbar — Âncoras** (`#purpose`, `#features`, `#how-it-works` em `index.html`/`pt/index.html`; `index.html#features` em `privacy.html`/`pt/privacy.html`) | Na `index`, interceptados por `main.js` L23-39 (`preventDefault`, fecha `#navLinks`, `scrollIntoView({ behavior: 'smooth', block: 'start' })`). Na `privacy`, navegação padrão. | **Parcial** | A rolagem ignora a altura da navbar fixa (`position: fixed`), cobrindo o topo da seção alvo; não atualiza URL hash nem foco. |
| **Seletor de Idioma** (`.lang-switch` em todas as 8 páginas) | Alterna entre `/` (`PT`) e `/pt/` (`EN`) na página equivalente. | **Parcial** | Funciona na navegação, porém em TODAS as 4 páginas `pt/*.html` o `<a>` de retorno para inglês possui `hreflang="pt-BR" lang="pt-BR"` incorretos. |
| **Botão GitHub da Navbar / Hero / Cards / Docs / Footer** (`https://github.com/AndersonFCanel/ASM-Suite-Player` e `/issues`) | Abre URL externa em nova aba (`target="_blank" rel="noopener"`). | **Não confirmada** | Destino externo não testado via rede; diverge dos remotes observados nos repositórios locais (`asmplayerhifi-sudo/*` e `AndersonFerreiraCanel/music_center`). |
| **CTAs Hero** (`Read Privacy Policy` → `privacy.html`; `Terms of Service` → `terms.html` em `index.html`/`pt/index.html`) | Navegam para as respectivas páginas locais. | **Implementada** | — |
| **CTA Seção `#privacy`** (`Read Complete Privacy Policy` → `privacy.html` em `index.html`/`pt/index.html`) | Navega para a Política de Privacidade do respectivo idioma. | **Implementada** | — |
| **Botão Copiar E-mail** (`.js-copy-email` em `contact.html` L72 e `pt/contact.html` L72) | `e.preventDefault()`; chama `navigator.clipboard.writeText('asm.player.hifi@gmail.com')`; altera `btn.innerHTML` com ícone check + `data-copied` e restaura `origText` após `2000ms` (`main.js` L51-64). | **Parcial** | Sem `.catch()` nem fallback fora de HTTPS; segundo clique em `<2s` sobrescreve `origText` permanentemente com `"Copied!"`/`"Copiado!"`; usa `innerHTML`. |
| **Links `mailto:asm.player.hifi@gmail.com`** (`contact.html`, `privacy.html`, `terms.html` e versões `/pt/`) | Dispara cliente de e-mail padrão do sistema. | **Implementada** | Sintaxe HTML padrão; depende de cliente configurado no SO. |
| **Links Externos Google** (`support.google.com/cloud/answer/15549049`, `developers.google.com/terms/api-services-user-data-policy`, `myaccount.google.com/permissions`, `policies.google.com/terms`) | Abrem documentação/configurações externas do Google em nova aba (`target="_blank" rel="noopener"`). | **Não confirmada** | URLs plausíveis, porém não verificadas via requisição HTTP nesta análise estática. |
| **Links do Footer** (`index.html`/`pt/index.html` 3 colunas; demais páginas `.footer-bottom`) | Navegam para seções `#...`, páginas internas ou links externos listados acima. | **Implementada** (internos) / **Não confirmada** (externos) | Mesmo comportamento descrito acima para âncoras e URLs externas. |

---

## 5. Fluxos de Execução & Interação JS (`assets/js/main.js`)

Toda a lógica JavaScript executa em um único listener `document.addEventListener('DOMContentLoaded', ...)` (linhas 6–65):

1. **Alternância do Menu Mobile (L8–20):**
   - Busca `#mobileToggle` e `#navLinks`.
   - No `click`, alterna `.active` em `#navLinks` (exibido apenas em `@media (max-width: 640px)` no CSS) e alterna `fa-bars` / `fa-xmark` no `<i>` filho.
2. **Smooth Scroll para Âncoras Internas (L23–39):**
   - Seleciona todos `a[href^="#"]`.
   - No `click`, ignora se `href === '#'`. Se `document.querySelector(targetId)` existir, chama `e.preventDefault()`, remove `.active` de `navLinks` (se aberto) e executa `targetElement.scrollIntoView({ behavior: 'smooth', block: 'start' })`.
   - *Efeito colateral:* Não altera o ícone `fa-xmark` de `#mobileToggle` ao remover `.active` de `navLinks`.
3. **Destaque de Página Ativa na Navegação (L42–48):**
   - Calcula `currentPath = window.location.pathname.split('/').pop() || 'index.html'`.
   - Compara cada `a` em `.nav-links` com `href === currentPath` e adiciona `.active`.
   - *Observação:* A condição secundária `currentPath === ''` nunca é atingida por causa do operador `|| 'index.html'`.
4. **Cópia de E-mail para Área de Transferência (L51–64):**
   - Seleciona `.js-copy-email` (presente apenas em `contact.html` e `pt/contact.html`).
   - No `click`, chama `navigator.clipboard.writeText('asm.player.hifi@gmail.com')` (e-mail hardcoded no JS).
   - No `.then()`, salva `origText = btn.innerHTML`, substitui `btn.innerHTML` por ícone `fa-check` + `btn.dataset.copied || 'Copied!'` e agenda `setTimeout(..., 2000)` para restaurar `origText`.

---

## 6. Dependências & Integrações

### 6.1 Dependências Externas e Serviços Web
- **Google Fonts:** `https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap` (+ preconnect em `fonts.googleapis.com` e `fonts.gstatic.com`).
- **Font Awesome CDN:** `https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css` (sem atributo `integrity`).
- **Google Search Console (verificação dupla):**
  - Tokens presentes simultaneamente como arquivos raiz (`google3342b60c19189181.html`, `googlef283ab7d643a1a4c.html`) e como duas `<meta name="google-site-verification">` em todas as 8 páginas.
- **Analytics / Cookies / Formulários:** Nenhum script de analytics, cookie banner ou endpoint de formulário (`<form>`) está integrado ao site.
- **Links de Distribuição:** Não há links de download direto (APK, Windows installer, GitHub Releases), Google Play Store ou Microsoft Store em nenhuma página.

### 6.2 Consistência Factual com o Produto ASM (`C:\DEV\APPS\music_center`)
Cruzamento direto com os arquivos do aplicativo Flutter/C++ **ASM — Audio State Machine** em `C:\DEV\APPS\music_center`:

| Tema Declarado no Site | Evidência Verificada no Código do Produto (`music_center`) | Situação |
|---|---|---|
| **Nome e Versão** | Site cita `ASM Suite Player` sem número de versão. `pubspec.yaml` L1-3 define `name: asm`, `version: 4.3.0+104`; `app_en.arb` L258 traz `ASM Suite Player v4.3.0`. | **Parcial / Omite versão** |
| **Escopo OAuth Drive** | Site declara apenas `https://www.googleapis.com/auth/drive.readonly`. `google_drive_auth.dart` L48-52 solicita `['https://www.googleapis.com/auth/drive.readonly', 'email', 'profile']`. | **Divergente (incompleto no site)** |
| **Armazenamento de Tokens Windows** | `privacy.html` L134 declara `KeyStore on Android / DPAPI on Windows`. `google_drive_auth.dart` L67, 418-445 persiste credenciais no Windows em `SharedPreferences` ofuscadas via `CryptoService.encryptString` (`crypto_service.dart` L128-136: XOR + Base64 com `deviceId`), **sem DPAPI**. | **Divergente (incorreto para Windows)** |
| **Banco Local "Criptografado"** | `privacy.html` L131 declara `encrypted local database`. `db_helper.dart` L87-96 abre `mediacenter.db` via `sqflite`/`sqflite_common_ffi` (`openDatabase`), sem SQLCipher verificado nessa camada. | **Divergente / Não confirmado** |
| **Zero Servidores Externos / Terceiros** | `index.html` L169 e `privacy.html` L116-118 afirmam operação 100% local sem envio a servidores externos (exceto Drive). `pubspec.yaml` L80 e `album_art_service.dart`, `lyrics_service.dart`, `lyrics_translation_service.dart` implementam chamadas HTTP a serviços externos (ex.: Cover Art Archive, APIs de letras e MyMemory API). | **Divergente (requer esclarecimento de escopo)** |
| **Repositório GitHub** | Todas as páginas apontam para `https://github.com/AndersonFCanel/ASM-Suite-Player`. Os remotes reais observados são `asmplayerhifi-sudo/asm-suite-player-site`, `asmplayerhifi-sudo/music_center` e `AndersonFerreiraCanel/music_center`. | **Divergente** |
| **Preço e Propriedade Intelectual** | JSON-LD informa `"price": "0"` e rodapé cita `Open Source Freedom`; `terms.html` §5 reivindica proteção de PI sobre código-fonte; `music_center/LICENSE` usa *The Unlicense* (domínio público) e há módulo `in_app_purchase` + `lib/core/license/`. | **Inconsistente entre si** |
| **Caminhos de UI para Revogação** | `privacy.html` L147 instrui `Settings > Cloud > Sign Out` e `"Hard Reset Library"`. `app_en.arb` usa `Cloud Storage`, `Disconnect` (`settingsCloudDisconnect`) e `Reset cloud library` (`musicResetCloudLibrary`). | **Divergente na nomenclatura** |
| **Formatos Hi-Fi / DSD** | `index.html` L198 lista `32-bit float`, `FLAC`, `WAV`, `DSD`, `ALAC`, `MP3`, `AAC` e `bit-perfect`. Confirmados em `pubspec.yaml` (`ffmpeg_kit`, `flutter_soloud`, `miniaudio_dart`, `media_kit`) e `app_en.arb`, com `compatDsdWindowsOnly` indicando DSD no Windows via `libmpv` e `aboutRoadmapNext3` ainda listando decodificação DSD 2.8/5.6 MHz no roadmap. | **Majoritariamente alinhado (nuance por plataforma)** |

---

## 7. Estratégia de Testes

- **Estado atual verificado:** Não existem testes automatizados, linters, validadores de HTML/CSS/JS ou workflows de CI (`.github/workflows/`) no repositório.
- **Estratégia aplicável recomendada para validação deste projeto estático:**
  1. **Validação estática:** W3C HTML Validator / `htmlhint` nos 8 arquivos HTML; `stylelint` no `style.css`; ESLint em `main.js`; validação XML em `sitemap.xml` e JSON em `site.webmanifest` + blocos JSON-LD.
  2. **Checagem de links e SEO/i18n:** Verificador automático de links internos/âncoras/assets relativos e auditoria automatizada de correspondência entre `<html lang>`, `canonical`, `hreflang`, `.lang-switch` e `sitemap.xml`.
  3. **Testes E2E / visuais (ex.: Playwright + servidor estático local):**
     - Matriz de viewports (`320x568`, `375x812`, `768x1024`, `1280x800`) verificando `scrollWidth <= clientWidth` e ausência de sobreposição na navbar entre `641px` e `1100px`.
     - Fluxo de menu mobile: abrir → clicar em `#features` → confirmar fechamento do menu e estado consistente do ícone + `aria-expanded`.
     - Fluxo `.js-copy-email`: clique único, clique duplo rápido (`<2s`) e simulação de erro em `navigator.clipboard.writeText`.
     - Auditoria automática de acessibilidade (axe-core / Lighthouse: contraste, landmarks, hierarquia de headings, `aria-*`).

---

## 8. Diagnóstico Técnico

### 8.1 Problemas Comprovados (verificados diretamente nos arquivos)
1. **Tags `hreflang` incorretas em todas as 4 páginas em português (`pt/*.html`):**
   - `pt/index.html` L14, `pt/privacy.html` L12, `pt/terms.html` L12 e `pt/contact.html` L12 declaram `<link rel="alternate" hreflang="pt-BR" href=".../pagina-em-ingles">` apontando para a URL em **inglês**, além de omitirem completamente `<link rel="alternate" hreflang="en" ...>`.
2. **Atributos `hreflang`/`lang` incorretos no seletor de idioma (`.lang-switch`) em `pt/*.html`:**
   - Em `pt/index.html` L93, `pt/contact.html` L45, `pt/privacy.html` L54 e `pt/terms.html` L45, o link `EN` para a página em inglês declara `hreflang="pt-BR" lang="pt-BR"`.
3. **Desincronização de estado do ícone do menu mobile (`assets/js/main.js` L12-36):**
   - Ao clicar em uma âncora `#...` com o menu aberto, L31 remove `.active` de `#navLinks`, mas não reverte `fa-xmark` para `fa-bars` em `#mobileToggle`, invertendo o ícone nos cliques seguintes.
4. **Bugs no botão de cópia de e-mail (`assets/js/main.js` L51-64):**
   - Ausência de `.catch()`/fallback gera rejeição silenciosa se `navigator.clipboard` estiver bloqueado ou indisponível; cliques repetidos antes de `2000ms` capturam `"Copied!"`/`"Copiado!"` como `origText` e deixam o botão preso; usa concatenação em `innerHTML`.
5. **CSS inválido e classe fantasma (`assets/css/style.css` e `index.html`):**
   - `style.css` L240 usa propriedade inválida `border: 1px stroke rgba(0, 229, 160, 0.2);` (dentro da classe não utilizada `.privacy-banner-box`).
   - `index.html` L349 e `pt/index.html` L349 aplicam `class="glassmorphism"`, classe inexistente em `style.css`.
6. **Código e assets mortos:**
   - `assets/images/logo.svg` (3.082 B) nunca é referenciado.
   - Variáveis CSS não utilizadas em `style.css`: `--bg-surface`, `--accent-blue`, `--accent-gold`, `--accent-purple`, `--grad-gold`, `--grad-dark`; seletores não utilizados: `.hero-card-preview`, `.privacy-banner-box`; trecho inalcançável `currentPath === ''` em `main.js` L45.
7. **Bugs de responsividade e ancoragem (`assets/css/style.css`):**
   - Falta `scroll-margin-top`/`scroll-padding-top` para `.navbar` fixa (`position: fixed`), fazendo âncoras (`#purpose`, `#features`, `#how-it-works`) rolarem sob o cabeçalho.
   - `.grid-cards` usa `minmax(320px, 1fr)`: somado a `padding: 0 24px` de `.container`, estoura horizontalmente viewports `<368px` (mascarado por `overflow-x: hidden`).
   - Em `index.html`/`pt/index.html` com 9 itens em `.nav-links`, não há `flex-wrap` nem ajuste entre `641px` e `~1050px`.
   - Em `contact.html` L70 (`display: flex; justify-content: space-between;`), o bloco de e-mail + botão não quebra linha em telas estreitas.
8. **Defeitos de acessibilidade (A11y):**
   - `index.html` e `pt/index.html` não possuem `<main>`; nenhuma das 8 páginas possui `<nav>` envolvendo `.nav-links`, nem skip-link, nem `:focus-visible`, nem `@media (prefers-reduced-motion: reduce)`.
   - `#mobileToggle` carece de `aria-expanded` e `aria-controls`.
   - Saltos de heading: `index.html` L352→376 (`h2`→`h4`) e footer (`h3` sem `h2`); `contact.html` L58→68 (`h1`→`h3`); `privacy.html` L67→76 (`h1`→`h3`).
   - Contraste reduzido de `--text-dim` (`#64748B`) sobre `#0B1120` / `#070B14` (~3.88:1, abaixo de 4.5:1 AA).
9. **Inconsistência em `site.webmanifest`:**
   - Declara `"sizes": "512x512"` para `assets/images/logo.png`, cuja dimensão real verificada é `1024x1024`; omite `start_url` e `scope`.
10. **Inconsistências factuais entre site e código real do produto ASM (`music_center`):**
    - Conforme detalhado na Seção 6.2 (DPAPI Windows inexistente no código real, DB `sqflite` sem criptografia verificada, escopos `email`/`profile` omitidos na divulgação do site, existência de requisições HTTP externas de capa/letras vs alegação absoluta de zero servidores externos, divergência de URL GitHub, preço/PI vs *Unlicense* e nomenclatura dos menus de reset).

### 8.2 Suspeitas (não confirmáveis apenas por inspeção estática offline)
- **Possível link quebrado (404) em todos os links do GitHub:** Todas as páginas apontam para `https://github.com/AndersonFCanel/ASM-Suite-Player` (e `/issues`), enquanto os repositórios locais apontam para `asmplayerhifi-sudo/asm-suite-player-site`, `asmplayerhifi-sudo/music_center` e `AndersonFerreiraCanel/music_center`. Suspeita-se que a URL pública possa retornar 404 ou estar desatualizada.
- **Tokens duplicados de verificação Google:** Existência de dois tokens distintos (`google3342b60c19189181` e `googlef283ab7d643a1a4c`) sugere migração de propriedade no Google Search Console em que o token antigo não foi removido.
- **Datas futuras/inconsistentes (`2026`):** `Last Updated: August 4, 2026`, `sitemap.xml` `<lastmod>2026-10-28</lastmod>` e commits de `2026-10-28` podem decorrer de relógio de sistema adiantado ou datas antecipadas manualmente.
- **Armazenamento Android (`KeyStore`):** Declarado em `privacy.html`, mas o código Dart delega ao plugin `google_sign_in`; o uso exato de KeyStore nativo pelo SDK Google Play Services/plugin não foi auditado em código nativo.
- **Impacto de performance do `logo.png`:** Arquivo de `1.390.482 bytes` (`~1,33 MiB`) carregado como logotipo `38x38`px, favicon e ícone de rodapé pode degradar métricas de rede/LCP em conexões móveis.

### 8.3 Oportunidades de Melhoria (sem alterações aplicadas)
- Corrigir `hreflang`/`lang` nas páginas `pt/*.html` e adicionar `hreflang="x-default"` e `pt-BR` consistentes em `sitemap.xml`.
- Substituir `logo.png` (1,33 MiB) nos elementos de UI (`38x38`/`32x32`) pelo `logo.svg` existente (3 KB) ou gerar ícones PNG otimizados (`192x192`, `512x512`, `48x48`) com `width`/`height` explícitos no HTML.
- Extrair estilos inline de `index.html`/`pt/index.html` (`#purpose`, `#privacy`) para `style.css` e unificar o footer entre páginas principais e secundárias.
- Adicionar `scroll-margin-top`, `:focus-visible`, `prefers-reduced-motion`, `<nav>`, `<main>` na `index`, `aria-expanded` e `rel="noopener noreferrer"`.
- Adicionar `integrity` (SRI) ao CSS do Font Awesome ou empacotar os ícones localmente, além de criar página `404.html` para GitHub Pages.
- Alinhar integralmente Política de Privacidade, Termos de Serviço e página inicial às práticas reais de `music_center` e adicionar links reais de download/Releases/Play Store quando publicados.

---

## 9. Limitações da Análise

- **Análise puramente estática e offline:** Não foi executado navegador real, Lighthouse, validadores W3C ou testes de responsividade em runtime; não foram feitas requisições HTTP para testar a disponibilidade ou status (`200`/`404`) de URLs externas (`github.com/AndersonFCanel/ASM-Suite-Player`, links Google, Google Fonts e `cdnjs`).
- **Comparação com o produto ASM (`C:\DEV\APPS\music_center`):** Limitada à leitura pontual de `pubspec.yaml`, `LICENSE`, `git remote`, `google_drive_auth.dart`, `crypto_service.dart`, `db_helper.dart`, `app_en.arb` e ocorrências de serviços HTTP em `lib/`, sem auditar binários compilados ou código nativo Android/Windows de terceiros.
