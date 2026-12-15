# Rosário Vivo — Plano 6 (lançamento) Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Deixar o Rosário Vivo pronto para enviar às duas lojas: site com termos e privacidade, leituras conferidas, versão de loja do Android, versão de iPhone no TestFlight, os quatro valores da oferta cadastrados, vitrine e textos — e, por último, o atalho do iPhone.

**Architecture:** Mesmo caminho já aprovado no Sarça (C:\appbiblia): site estático em `site/` servido por nginx no Easypanel; Android assinado com chave de envio própria e montado no GitHub (`loja.yml`, etiqueta `loja-*`); iPhone montado num Mac do GitHub (`apple.yml`, etiqueta `apple-*`), assinado com o certificado de distribuição da equipe (o mesmo do Sarça) e perfil próprio do Rosário, enviado ao App Store Connect. Cadastros na Apple feitos por script com a chave da API do App Store Connect (a mesma do Sarça); o que a Apple/Google/RevenueCat só permitem pelo site fica numa lista de passos para o dono.

**Tech Stack:** Flutter 3.44.6, GitHub Actions (ubuntu + macos-26), App Store Connect API (Python + PyJWT), nginx, Python para conferência das leituras.

**Spec:** `docs/superpowers/specs/2026-12-09-rosario-vivo-design.md` (seções 8.9 lançamento, 8.10, 8.11 — "liturgia sempre certa", "lançar antes da Quaresma de 2027"), com a decisão do dono de 15/12/2026: sem assinatura; só oferta `oferta_5/10/20/50`, de consumo.

## Global Constraints

- Repositório `C:\appcatolico` (GitHub `ewetontoneti/rosario-vivo`, privado); ramo `plano-6` criado de `plano-5b` (4dfce42). Commits terminam com `Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>`.
- PC com pouca memória: testes `flutter test --concurrency=1 <arquivos>`; nunca dois comandos `flutter` ao mesmo tempo; montagens de loja só no GitHub, nunca no PC.
- Segredos (chaves, senhas, .p8, .p12, .jks, key.properties) NUNCA entram no git: ficam em `C:\appcatolico\chave\` (já ignorada) e nos segredos do GitHub (`gh secret set`). Nunca imprimir segredo em log.
- Identificadores: Android `app.rosariovivo`; iPhone `app.rosariovivo`; produtos `oferta_5`, `oferta_10`, `oferta_20`, `oferta_50` (consumíveis; preços R$ 4,90/9,90/19,90/49,90 na Apple se os valores exatos não existirem na tabela; R$ 5/10/20/50 na Play).
- Versão de lançamento `1.0.0`; número de montagem = `github.run_number`.
- Site: `https://rosariovivo-site.gqkqsd.easypanel.host` (`kSiteUrl` em `app/lib/core/site.dart`); páginas `/`, `/termos.html`, `/privacidade.html`. Contato `contato@tonetisistemas.com.br`. Nada de assinatura, teste grátis ou doação no texto.
- Textos da loja e do site em português do Brasil, sem prometer doação, sem dizer que é oficial da Igreja/CNBB/Santuário.
- Chave da API da Apple: `C:\appbiblia\chave\AuthKey_2MXT8KS743.p8` + `C:\appbiblia\chave\apple-api.txt` (issuer/team); certificado `C:\appbiblia\chave\sarca_distribuicao.p12` + senha em `sarca_distribuicao_senha.txt`. Só ler; não copiar para dentro de repositório nenhum.

## Review Focus

1. Segredo vazando para o git ou para o log do GitHub (Task 3 e 4: conferir `git status`/diff e os `echo`).
2. Página de privacidade dizendo algo diferente do que o app faz (Task 1: conferir contra o código — sem conta, sem servidor próprio, compras pela loja/RevenueCat com identificador anônimo, nada de anúncio ou rastreio).
3. Dia litúrgico sem leitura ou com leitura errada (Task 2: teste que percorre todos os dias de 2026-11-29 a 2030-12-31 e exige leitura para cada um).
4. Montagem de loja Android saindo assinada com a chave de teste (Task 3: o workflow falha se não houver a chave de loja).
5. iPhone recusado por falta de declarações (Task 4: `ITSAppUsesNonExemptEncryption=false`, modo de áudio em segundo plano declarado, textos de uso de notificações).

---

### Task 1: Site do Rosário

**Files:**
- Create: `site/index.html`, `site/termos.html`, `site/privacidade.html`, `site/estilo.css`, `site/Dockerfile` (nginx igual ao do Sarça), `site/img/icone.png` (cópia de `app/assets/brand/icon.png` reduzida a 256 px)
- Create: `tool/site/conferir_site.py`
- Test: rodar `python -I tool/site/conferir_site.py site` → "site ok"

- [ ] **Step 1:** Escrever `conferir_site.py` (falha se: faltar alguma das 3 páginas; algum link interno quebrado; aparecer "assinatura", "Apoiador", "teste grátis", "doação" ou "doar"; faltar o e-mail de contato; faltar `lang="pt-BR"`). Rodar → falha.
- [ ] **Step 2:** Escrever as páginas (modelo visual e estrutura: `C:\appbiblia\site\`, com as cores do Rosário — azul-manto `#1F3A5F`). Início: nome, frase "Terço com voz humana, liturgia do dia e novenas. Grátis, sem anúncio, sem cadastro.", lugares para os botões das lojas (links preenchidos depois). Privacidade: o app não tem conta nem servidor próprio; tudo fica no celular; ofertas processadas pela Apple/Google e registradas pelo RevenueCat com um identificador anônimo; sem anúncio, sem rastreio; notificações só as que a pessoa liga; como pedir ajuda. Termos: uso pessoal; textos das orações tradicionais; leituras indicadas só pela referência; pinturas e músicas em domínio público (créditos no app); oferta é voluntária, não dá benefício e o reembolso segue a regra de cada loja; sem vínculo oficial com a Igreja ou entidades.
- [ ] **Step 3:** Rodar o conferidor → "site ok". **Step 4: Commit** `feat(site): página inicial, termos e privacidade`.

### Task 2: Leituras conferidas em duas fontes

**Files:**
- Modify: `tool/liturgia/leituras.py` (segunda fonte brasileira), `tool/liturgia/correcoes.json`, `tool/liturgia/conferencia.md`, `app/assets/conteudo/leituras.json`
- Test: `app/test/features/liturgy/leituras_completas_test.dart`

- [ ] **Step 1: Teste** `todos_os_dias_tem_leituras`: para cada dia de 2026-11-29 a 2030-12-31, `dayOf(dia, santoral)` gera uma chave (`readingsKey` ou `fallbackKey`) que existe em `leituras.json` e tem ao menos 1ª leitura, salmo e evangelho. Rodar e anotar quantos dias falham.
- [ ] **Step 2: Segunda fonte em português.** Extrair SÓ as referências (nunca o texto) de uma fonte pública brasileira datada (ex.: páginas diárias de liturgia de 2024, 2025 e 2026, que cobrem anos B, C, A e semanas pares e ímpares), mapeando data → chave pelo calendário do app. Guardar o bruto em `pesquisa/data/` (ignorado). Comparar livro, capítulo e 1º versículo.
- [ ] **Step 3: Resolver.** Para cada divergência (as 17 de hoje e as novas), decidir pelo Lecionário brasileiro com uma terceira consulta e registrar em `correcoes.json` com o motivo. Meta: "Sem 2ª fonte" = 0 (ou lista curta com motivo, ex.: dias que não caíram nos anos consultados) e nenhuma divergência sem decisão.
- [ ] **Step 4:** Regerar `leituras.json`, rodar o teste do Step 1 e `test/features/liturgy/` → PASS. **Step 5: Commit** `fix(liturgia): leituras conferidas em duas fontes`.

### Task 3: Versão de loja do Android

**Files:**
- Modify: `app/pubspec.yaml` (`version: 1.0.0+1`), `app/android/app/build.gradle.kts` (assinatura de loja lida de `android/key.properties` quando existir; senão a de teste)
- Create: `.github/workflows/loja.yml` (adaptado de `C:\appbiblia\.github\workflows\loja.yml`: etiqueta `loja-*`, segredos `ROSARIO_KEYSTORE_B64`, `ROSARIO_KEYSTORE_PASSWORD`, `ROSARIO_KEY_ALIAS`, `ROSARIO_KEY_PASSWORD`, `REVENUECAT_ANDROID_KEY`; `flutter build appbundle --release --build-number=${{ github.run_number }} --dart-define=REVENUECAT_ANDROID_KEY=...`; envia o `.aab` como artefato)
- Create (fora do git): `chave/rosario-upload.jks`, `chave/key.properties` (senhas aleatórias fortes)

- [ ] **Step 1:** Gerar a chave de envio com `keytool` (alias `rosario`, validade 30 anos, RSA 2048) em `C:\appcatolico\chave\`; gravar senhas em `chave/key.properties`. Conferir `git status` limpo.
- [ ] **Step 2:** Ajustar `build.gradle.kts`; o workflow falha com erro claro se faltar a chave de loja (nunca assina loja com a chave de teste).
- [ ] **Step 3:** Enviar os 4 segredos da chave com `gh secret set` (lendo dos arquivos, sem imprimir). `REVENUECAT_ANDROID_KEY` fica para quando o dono criar o app no RevenueCat; até lá o workflow aceita a entrada manual `sem_loja=true` para ensaio.
- [ ] **Step 4:** Disparar o ensaio (`gh workflow run loja.yml -f sem_loja=true`) e acompanhar até gerar o `.aab`. **Step 5: Commit** `feat(loja): versão 1.0.0 e montagem do Android para a Play`.

### Task 4: iPhone no TestFlight

**Files:**
- Create: `tool/apple/asc.py` (cliente mínimo da API do App Store Connect com JWT: listar/criar Bundle ID, criar perfil App Store, listar apps)
- Create: `.github/workflows/apple.yml` (adaptado do Sarça: `app.rosariovivo`, perfil "Rosario App Store", keychain `rosario.keychain-db`, `--dart-define=REVENUECAT_IOS_KEY` opcional por entrada `sem_loja`)
- Modify: `app/ios/Runner/Info.plist` (`ITSAppUsesNonExemptEncryption` = false; conferir `UIBackgroundModes` com `audio`; nome "Rosário Vivo"), `app/ios/Runner.xcodeproj/project.pbxproj` (equipe, se preciso)

- [ ] **Step 1:** `asc.py bundle-id app.rosariovivo "Rosario Vivo"` (cria se não existir) e `asc.py profile app.rosariovivo "Rosario App Store"` usando o certificado de distribuição da equipe já existente; salvar o `.mobileprovision` em `chave/`.
- [ ] **Step 2:** Enviar segredos ao repositório: `ASC_KEY_P8_B64`, `ASC_KEY_ID`, `ASC_ISSUER_ID`, `APPLE_TEAM_ID`, `IOS_DIST_P12_B64`, `IOS_DIST_P12_PASSWORD`, `IOS_PROFILE_B64`.
- [ ] **Step 3:** **Depende do dono:** a ficha do app criada no App Store Connect (passo D2 da lista). Enquanto não existir, parar aqui com status BLOCKED apontando o passo D2.
- [ ] **Step 4:** Disparar `apple.yml` e acompanhar até "Upload succeeded". Se faltar minuto de Mac do GitHub (repositório privado), parar e relatar (decisão do dono: tornar público como o Sarça ou pagar minutos). **Step 5: Commit** `feat(iphone): montagem e envio ao TestFlight`.

### Task 5: Os quatro valores da oferta na Apple

**Files:**
- Modify: `tool/apple/asc.py` (criar compra dentro do app do tipo consumível, com nome e descrição em pt-BR e preço no Brasil)
- Create: `docs/loja/produtos.md` (o que foi criado, ids e preços)

- [ ] **Step 1:** Depois do D2, criar `oferta_5`, `oferta_10`, `oferta_20`, `oferta_50` (CONSUMABLE), nome "Oferta de R$ X", descrição "Ajuda a manter o Rosário Vivo grátis e sem anúncio. Não libera nada no app.", preço do Brasil no ponto da tabela mais próximo, disponível em todos os países. Registrar em `produtos.md`.
- [ ] **Step 2: Commit** `feat(loja): ofertas cadastradas na Apple`.

### Task 6: Vitrine e textos das lojas

**Files:**
- Create: `docs/loja/ficha.md` (Play: nome, descrição curta ≤ 80, descrição completa ≤ 4000, categoria, classificação, formulário de segurança de dados: "nenhum dado coletado"; compras pela Play), `docs/loja/ficha-apple.md` (nome ≤ 30, subtítulo ≤ 30, palavras-chave ≤ 100, descrição, texto promocional, privacidade "Dados não coletados", idade 4+)
- Create: `.github/workflows/telas-loja.yml` + `app/integration_test/telas_test.dart` (adaptados do Sarça: celular virtual tira as telas Hoje, Terço com pintura, Novenas, Ofertar, Plano de Vida)
- Create: `docs/loja/montar_imagens.py` (molduras com legenda no estilo aprovado no Sarça), saída em `docs/loja/saida/`

- [ ] **Step 1:** Escrever as fichas. **Step 2:** Rodar `telas-loja.yml` no GitHub e baixar as telas. **Step 3:** Montar as imagens (Play 1080×1920 e iPhone 1290×2796). **Step 4: Commit** `docs(loja): fichas, telas e imagens da vitrine`.

### Task 7: Atalho do iPhone (por último; não segura o lançamento)

**Files:**
- Create: `app/ios/TercoWidget/` (WidgetKit em SwiftUI: lê `dias` do App Group `group.app.rosariovivo`, mesma regra de reserva por dia da semana do Android), alvo novo no `project.pbxproj`, entitlements de App Group no Runner e no widget
- Modify: `app/lib/features/home_widget/widget_sync.dart` (iPhone também grava, com `HomeWidget.setAppGroupId`), `tool/apple/asc.py` (Bundle ID `app.rosariovivo.TercoWidget`, App Group, perfis), `apple.yml` (perfil do widget)

- [ ] **Step 1:** Testes Dart: no iPhone a porta grava `dias` e chama `update(iOSName: 'TercoWidget')`.
- [ ] **Step 2:** Implementar e montar no GitHub. Se a montagem com o alvo novo não passar em 2 tentativas, parar e registrar como "vai para a 1.1" (o spec permite: "Se a data apertar, o widget … passam para a 1.1").
- [ ] **Step 3: Commit** `feat(iphone): atalho do terço na tela inicial`.

---

## Passos do dono (fora do código — eu aviso a hora de cada um)

- **D1. Easypanel:** criar o app "rosariovivo-site" apontando para o repositório, pasta `site/`, com o Dockerfile.
- **D2. App Store Connect:** criar o app "Rosário Vivo", Bundle ID `app.rosariovivo`, SKU `rosariovivo`, idioma Português (Brasil).
- **D3. Play Console:** criar o app "Rosário Vivo" (grátis, app), enviar o primeiro `.aab` para o teste interno, criar os 4 produtos de consumo e ativar.
- **D4. RevenueCat:** no projeto do Sarça, adicionar os apps Rosário (Play e App Store), cadastrar os 4 produtos e me passar as duas chaves públicas.
- **D5. TestFlight:** instalar no iPhone e testar.
- **D6. Celular:** testar o atalho com letra grande e a música do dormir durante uma ligação.
