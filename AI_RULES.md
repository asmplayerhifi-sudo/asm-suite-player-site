# REGRAS DE CONDUTA E GOVERNANÇA DE IA — ASM Suite Player Website

> **Escopo:** Este documento define exclusivamente as regras de governança, engenharia e conduta obrigatória para qualquer IA atuando no repositório `asm-suite-player-site` (site estático institucional, jurídico e de verificação OAuth do **ASM Suite Player** publicado no GitHub Pages). Conhecimento técnico factual do código atual reside exclusivamente em [`TECHNICAL_SUBSIDY.md`](TECHNICAL_SUBSIDY.md).

---

## Mandato & Fonte da Verdade

1. **Fonte soberana da verdade (site):** O código-fonte real deste repositório (`*.html`, `assets/css/style.css`, `assets/js/main.js`, `sitemap.xml`, `robots.txt`, `site.webmanifest`) é a única fonte da verdade sobre o comportamento do site.
2. **Fonte soberana da verdade (produto ASM):** Toda afirmação publicada no site sobre arquitetura, formatos, DSP, escopos OAuth, armazenamento local, privacidade, licença, preços ou canais oficiais do aplicativo **ASM Suite Player** deve ser estritamente fiel à implementação real do aplicativo; é proibido inventar recursos, garantias técnicas ou mecanismos de segurança inexistentes.
3. **Economia de tokens e escopo mínimo:** Alterar apenas o estritamente necessário para a tarefa solicitada, lendo apenas os trechos relevantes e respondendo de forma objetiva e verificável.
4. **Restrição estrita de stack:** Este projeto é um **site web estático em HTML5, CSS3 e JavaScript Vanilla (zero dependências, sem bundler e sem etapa de build)** hospedado em GitHub Pages. É proibido introduzir frameworks (React, Next.js, Flutter, Vue, Tailwind CLI, etc.), servidores backend ou pipelines Node obrigatórios sem solicitação explícita.

---

## 1. Princípios Arquiteturais & Modularização

- **Arquitetura estática pura:** Preservar compatibilidade direta com GitHub Pages via `.nojekyll` e caminhos relativos funcionais tanto na raiz (`/`) quanto no subdiretório de idioma (`/pt/`).
- **Separação de responsabilidades:**
  - **HTML (`*.html`, `pt/*.html`):** Apenas estrutura semântica, metadados SEO/Open Graph/Schema.org e conteúdo textual. Evitar blocos extensos de CSS inline (`style="..."`) e scripts inline; novos estilos devem residir em `assets/css/style.css` e comportamentos em `assets/js/main.js`.
  - **CSS (`assets/css/style.css`):** Centralizar tokens visuais em `:root`, layout, tipografia, responsividade e estados interativos em um único arquivo compartilhado por todas as páginas.
  - **JS (`assets/js/main.js`):** Centralizar interações de UI em Vanilla JS leve, desacoplado e defensivo, sem dependências externas.
- **Espelhamento bilíngue simétrico (`EN` ↔ `PT-BR`):**
  - Toda página na raiz (`/pagina.html`) deve possuir sua equivalente fiel em `/pt/pagina.html` (e vice-versa), mantendo estrutura visual, seções, links equivalentes e paridade funcional.
  - Componentes compartilhados entre páginas (navbar, seletor de idioma e rodapé) devem manter consistência estrutural e de navegação dentro de cada idioma.

---

## 2. Qualidade, Manutenção, Código Morto & Documentação

- **Encoding obrigatório:** Salvar todo arquivo de texto (`.html`, `.css`, `.js`, `.json`, `.xml`, `.txt`, `.md`) rigorosamente em **UTF-8 sem BOM**, preservando acentuação e caracteres especiais sem mojibake.
- **Zero código morto e zero lixo técnico:**
  - Não manter variáveis CSS não utilizadas, seletores órfãos, classes referenciadas no HTML sem definição no CSS, regras CSS com sintaxe inválida ou assets de imagem não referenciados sem finalidade.
  - Remover scripts temporários, comentários obsoletos e duplicações desnecessárias ao editar qualquer arquivo.
- **Revisão integral do arquivo alterado:** Qualquer modificação em um arquivo exige revisão completa desse arquivo (tags, atributos, seletores, comentários e impactos nos dois idiomas).
- **Sincronização documental e links de navegação:**
  - Ao adicionar, renomear ou remover páginas, atualizar obrigatoriamente `sitemap.xml`, links de navegação, rodapés e [`README.md`](README.md).
  - Ao alterar arquitetura, fluxos ou integrações relevantes do site, atualizar [`TECHNICAL_SUBSIDY.md`](TECHNICAL_SUBSIDY.md) para refletir o estado real do código.
  - Sempre que um documento Markdown referenciar outro documento (por nome, caminho ou contexto), incluir link de navegação relativo funcional (`[...](caminho.md)`).

---

## 3. UX/UI, Acessibilidade, Responsividade & SEO/i18n

- **Acessibilidade (WCAG AA mínimo):**
  - Usar landmarks semânticos corretos (`<header>`, `<nav>`, `<main>`, `<footer>`) em todas as páginas, além de mecanismo de salto para o conteúdo principal (*skip link*) quando aplicável.
  - Manter hierarquia estrita de títulos (`<h1>` único por página seguido por `<h2>`, `<h3>`, `<h4>` sem saltos de nível).
  - Garantir contraste adequado entre texto e fundo (mínimo 4.5:1 para texto normal; evitar textos pequenos de baixo contraste sobre fundo escuro).
  - Fornecer estados de foco visíveis (`:focus-visible`) em todos os links e botões, e gerenciar atributos ARIA corretamente (ex.: `aria-expanded` e `aria-controls` no botão do menu mobile; `aria-hidden="true"` em ícones puramente decorativos).
  - Respeitar `@media (prefers-reduced-motion: reduce)` desativando ou suavizando animações e `scroll-behavior: smooth`.
- **Responsividade & Navegação:**
  - Garantir ausência de overflow horizontal e de esmagamento de componentes em viewports móveis estreitos (`320px+`), tablets (`640px–1024px`) e desktops (`>= 1200px`).
  - Compensar a altura da navbar fixa ao rolar para âncoras internas (`scroll-margin-top` / `scroll-padding-top`) para que títulos não fiquem ocultos sob o cabeçalho.
  - Manter sincronização exata entre o estado aberto/fechado do menu mobile e o ícone/estado ARIA do botão alternador em qualquer fluxo de fechamento.
- **SEO & Internacionalização (`EN` / `PT-BR`):**
  - Garantir correspondência exata entre `<html lang="...">`, `<link rel="canonical">`, tags `<link rel="alternate" hreflang="...">` e `<xhtml:link>` do `sitemap.xml` (nunca apontar `hreflang="pt-BR"` para URL em inglês ou vice-versa).
  - O link de troca de idioma (`.lang-switch`) deve declarar `hreflang` e `lang` correspondentes ao **idioma de destino**, e o texto visível da página jamais deve misturar idiomas involuntariamente.
  - Manter metadados consistentes (`title`, `description`, Open Graph, Twitter Card e JSON-LD quando aplicável) e `site.webmanifest` alinhado às dimensões e caminhos reais dos ícones.

---

## 4. Performance & Eficiência Web Estática

- **Zero peso desnecessário:** Manter JS e CSS enxutos e sem frameworks pesados.
- **Otimização de mídia:**
  - Preferir formatos leves (SVG para logotipo/ícones vetoriais ou PNG/WebP dimensionados ao uso real), evitando servir imagens de alta resolução e alto peso (>100 KB) para ícones de `32px–38px`.
  - Declarar `width` e `height` explícitos em elementos `<img>` para evitar *Cumulative Layout Shift* (CLS).
- **Resiliência a recursos externos:** Minimizar bloqueios de renderização; prever fallback tipográfico/visual caso fontes ou pacotes de ícones externos falhem ou estejam indisponíveis.

---

## 5. Segurança, Links Externos & Tratamento de Erros

- **Prevenção de XSS e manipulação segura do DOM:** Em `main.js`, usar `textContent` / criação explícita de nós DOM em vez de concatenação de strings com `innerHTML` ao atualizar textos dinâmicos de botões ou feedback de UI.
- **Integridade de CDNs:** Recursos externos carregados via `<link>` ou `<script>` de terceiros (ex.: Font Awesome CDN) devem utilizar Subresource Integrity (`integrity="..."` e `crossorigin="anonymous"`) ou ser servidos localmente.
- **Segurança de links externos:** Todo link com `target="_blank"` deve incluir obrigatoriamente `rel="noopener noreferrer"`.
- **Tratamento defensivo em JS:**
  - Verificar existência de elementos no DOM antes de registrar listeners.
  - Operações assíncronas ou dependentes de contexto seguro (ex.: `navigator.clipboard.writeText`) devem tratar rejeições com `.catch()`, prever fallback ou feedback claro ao usuário e proteger contra cliques múltiplos simultâneos (ex.: preservação do rótulo original fora do callback temporizado).
- **Veracidade institucional e OAuth:** Nunca publicar tokens de verificação inventados, promessas técnicas não implementadas no aplicativo ASM (como criptografia/mecanismos de sistema ausentes) ou URLs de repositório não confirmadas.

---

## 6. Testes, Validação Visual/HTML/JS & Critérios de Conclusão

Nenhuma alteração no site pode ser dada como concluída sem cumprir **todos** os critérios aplicáveis abaixo:

1. **Validação estrutural e sintática:**
   - HTML válido (tags balanceadas, atributos válidos, zero IDs duplicados).
   - CSS válido (zero propriedades ou valores inválidos, variáveis declaradas e usadas corretamente).
   - JS válido e livre de erros de console em execução.
2. **Auditoria de links, assets e SEO:**
   - Todos os caminhos relativos (`assets/...`, `../assets/...`, links entre páginas) resolvidos corretamente para raiz e `/pt/`.
   - Consistência verificada entre `canonical`, `hreflang`, `.lang-switch`, `sitemap.xml`, `robots.txt` e `site.webmanifest`.
   - Zero assets órfãos ou links externos conhecidos como quebrados.
3. **Verificação interativa e responsiva:**
   - Menu mobile abre, fecha, atualiza ícone e `aria-expanded`, e fecha corretamente ao clicar em âncoras.
   - Rolagem para `#purpose`, `#features`, `#how-it-works` não fica encoberta pela navbar fixa.
   - Botão de copiar e-mail funciona e restaura o rótulo original mesmo sob cliques repetidos ou falha de API.
   - Layout íntegro em `320px`, `375px`, `768px` e `1280px` sem overflow horizontal.
4. **Conferência documental:**
   - Encoding UTF-8 sem BOM confirmado nos arquivos alterados.
   - Paridade EN/PT-BR confirmada.
   - [`TECHNICAL_SUBSIDY.md`](TECHNICAL_SUBSIDY.md) atualizado se houver mudança estrutural/funcional.

---

## 7. Conduta Obrigatória da IA

1. **Ler antes de agir:** Inspecionar os arquivos-alvo (EN, PT-BR, CSS, JS e configs relacionados) antes de propor ou aplicar mudanças.
2. **Não extrapolar nem assumir:** Nunca afirmar que um link externo, build visual ou comportamento em navegador funciona sem tê-lo executado/verificado; declarar explicitamente qualquer limitação de ambiente (ex.: ausência de rede ou browser).
3. **Manter simetria bilíngue:** Qualquer alteração de conteúdo, navegação ou metadados em um idioma deve ser avaliada e aplicada no idioma par, salvo instrução explícita em contrário.
4. **Respeitar a separação documental:** Regras e padrões normativos pertencem a [`AI_RULES.md`](AI_RULES.md); fatos técnicos, inventário e diagnósticos do código pertencem a [`TECHNICAL_SUBSIDY.md`](TECHNICAL_SUBSIDY.md). Toda referência a outro documento deve incluir link de navegação relativo.
5. **Comunicação objetiva:** Reportar apenas caminhos alterados, verificações executadas, resultados observados e eventuais pendências reais.
