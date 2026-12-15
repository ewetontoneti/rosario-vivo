# Rosário Vivo — documento de design

Data: 09/12/2026 · Dono: Romero (Toneti Sistemas) · Família de apps do Sarça.
Pesquisa que embasa este documento: `C:\appcatolico\pesquisa\concorrentes\` (liturgia.md, terco-oracoes.md, tudo-em-um-biblia.md, direitos-textos.md). Cerca de 27 mil comentários de 25 apps, na Play e na App Store.

## 1. Intenção e o porquê

Um app católico brasileiro para **rezar todo dia**: o terço, a liturgia do dia, orações e novenas.

O público tem 40 anos ou mais, e muitos são idosos que ganharam o app de um filho.

Os concorrentes erram com esse público de cinco jeitos:
- mostram anúncios no meio da oração;
- cobram caro e de surpresa (Hallow, de R$ 199 a R$ 400 por ano);
- exigem cadastro;
- param o áudio do terço com a tela apagada;
- quebram ou tiram recursos a cada atualização.

O Rosário Vivo é o oposto:
- grátis de verdade e sem anúncio;
- sem conta;
- funciona sem internet;
- letra grande;
- voz humana;
- estável.

O dinheiro vem de um "Apoiador" opcional e barato, que **nunca tranca oração**.

## 2. Objetivos
- Ser o **melhor app de terço do Brasil**:
  - roteiro brasileiro completo;
  - contas grandes que avançam com um toque em qualquer lugar da tela;
  - guarda o lugar;
  - áudio com voz humana que não para.
- Ter a **liturgia do dia** sempre certa e sem internet: tempo litúrgico, cor, celebração, santo do dia, as referências das leituras e os próximos dias.
- Ter um **devocionário e novenas** com textos próprios, com lembrete diário da novena e o progresso guardado.
- Muita gente usando e avaliando bem, com receita vinda do Apoiador.

## 3. Não-objetivos (fora da 1ª versão)
- **Bíblia completa**: entra em 01/2028, com a tradução do Pe. Matos Soares, que fica em domínio público no Brasil nessa data. A Ave Maria e a CNBB só entram se vierem licenças: o dono pediu que eu mande e-mails pedindo, em paralelo.
- **Texto oficial das leituras da missa, do Missal e da Liturgia das Horas** (direitos da CNBB).
- Conta, login, nuvem e sincronização.
- Terço em grupo pela internet, comunidade e pedidos de oração públicos.
- Espanhol e inglês.

## 4. Anti-objetivos (fracasso mesmo que "funcione")
- Qualquer anúncio.
- Qualquer oração, novena ou o áudio do terço atrás do pagamento.
- Voz robótica, ou seja, voz sintética do celular, no terço.
- Exigir cadastro ou internet para rezar.
- Texto com cara de protestante (citação "Jo 3:16", nomes de livros não católicos).
- Erro em oração (texto diferente do que o povo reza na igreja).
- Atualização que tira o que a pessoa usava.
- Cobrança surpresa: período grátis que vira plano anual sem aviso.

## 5. Restrições
- Custo zero: o dono não paga licença, locutor nem servidor.
- Sem IA dentro do app.
- Português do Brasil.
- Android e iPhone, publicados pelas contas do dono que já existem.
- Usar só textos livres, ou seja, nossos ou tradicionais (as orações antigas são de domínio público). Nada copiado de sites ou de outros apps.

## 6. Abordagens consideradas (decisão: o dono delegou o "como")
1. **Projeto novo reaproveitando a base do Sarça (escolhida).** Mesma tecnologia (Flutter), mesmo tema de letra grande, notificações, Apoiador e caminho de publicação nas duas lojas, num repositório novo e separado. É o mais rápido e o caminho já foi aprovado pelas lojas.
2. **Começar do zero.** Repete trabalho já feito e testado, sem ganho.
3. **Colocar o conteúdo católico dentro do Sarça.** Mistura públicos (evangélico e católico). Os dois apps perdem e os comentários viram briga.

## 7. Decisões do dono (registradas como ele decidiu)
> **Decisão do dono em 15/12/2026: sem assinatura; tudo grátis; só oferta avulsa de R$ 5, 10, 20 e 50, repetível.** Isto vale acima do que está escrito abaixo sobre Apoiador, extras e teste grátis.

- **Nome: Rosário Vivo.** Está livre nas duas lojas em 09/12/2026. Falta conferir a base do INPI antes de lançar.
- **Caminho dos textos:** lançar sem depender de licença. Pedido de licença à Editora Ave Maria e à CNBB em paralelo.
- **Sem conta e sem login.** Tudo fica no celular. Não usa Supabase.
- **Dinheiro:**
  - Apoiador sem conta (a compra fica na loja) a R$ 4,99/mês, R$ 24,90/ano ou R$ 49,90 vitalício, mais uma "oferta" avulsa.
  - Nenhuma oração trancada.
  - Extras do Apoiador:
    - calendário litúrgico do mês inteiro;
    - modo dormir com música suave;
    - arte sacra para cada mistério;
    - temas de cores;
    - widget na tela inicial;
    - "Plano de Vida" (constância nas orações).
- **Voz:** não pagar locutor e não usar voz robótica. O dono forneceu a gravação `C:\Users\romer\Downloads\videoplayback.mp3.mpeg` (cerca de 26 min, MP3 de 192 kbps) e **afirmou em 09/12/2026 que o uso está autorizado**. O dono guarda a prova e informa o nome para os créditos ("Vozes: …").
- Sem anúncio, sem IA, custo zero, público de 40+: as mesmas regras do Sarça.

## 8. Decisões do Claude (o dono delegou o "como")

### 8.1 Navegação
São quatro abas: **Hoje · Terço · Orações · Eu.**

```
┌──────────────────────────────┐
│ Terça, 9 de dezembro         │
│ ● 2ª Semana do Advento (roxo)│
│ Santa Valéria · memória      │
├──────────────────────────────┤
│ Terço de hoje: Dolorosos     │
│        [ Rezar o terço ]     │
├──────────────────────────────┤
│ Leituras de hoje             │
│ 1ª: Is 40,1-11               │
│ Sl 95(96)                    │
│ Ev: Mt 18,12-14              │
│ Próximos dias ›              │
├──────────────────────────────┤
│ Novena de N. Sra. de Guadalupe│
│ dia 4 de 9  [ Rezar ]        │
└──────────────────────────────┘
 Hoje   Terço   Orações   Eu
```
(As leituras acima são só um exemplo de formato.)

### 8.2 Terço (o coração do app)
- **Mistério do dia automático:**
  - segunda e sábado: gozosos;
  - terça e sexta: dolorosos;
  - quarta e domingo: gloriosos;
  - quinta: luminosos.
  - A pessoa pode trocar o mistério.
- **Roteiro brasileiro completo**, com cada parte ligando e desligando em Ajustes do terço:
  - sinal da cruz;
  - oferecimento;
  - Creio;
  - Pai-Nosso;
  - 3 Ave-Marias (fé, esperança, caridade);
  - Glória;
  - para cada mistério: anúncio, Pai-Nosso, 10 Ave-Marias, Glória e "Ó meu Jesus";
  - ao final: agradecimento e Salve-Rainha.
- **Terços:**
  - Terço do dia;
  - Rosário completo (os 4 conjuntos, sem repetir nem pular);
  - Terço da Misericórdia.
  - Outros terços ficam para depois.
- **Tela:**
  - contas grandes, com a conta atual destacada;
  - texto grande da oração;
  - **um toque em qualquer lugar passa para a próxima**, e há um botão de voltar;
  - imagem simples para cada mistério (a versão em arte sacra é do Apoiador).
  - Funciona com o leitor de tela para cegos (TalkBack e VoiceOver).
- **Guarda o lugar:**
  - Ao sair, ou se o celular desligar, volta exatamente onde parou.
  - Tem botão "recomeçar".
- **Modos:**
  - **Igreja:** tela escura, brilho baixo, sem som, toque passa a conta.
  - **Carro:** áudio contínuo, tela acesa com letras enormes, sem precisar tocar.
  - **Dormir:** para sozinho ao fim e escurece a tela. A música suave é do Apoiador.
- **Áudio com voz humana**, a partir da gravação do dono (seção 8.6):
  - continua com a tela apagada, fora do app e no fone sem fio;
  - volta depois de uma ligação;
  - tem controle de velocidade.
- **Sem áudio** (opção da pessoa, ou se faltar algum trecho gravado): o terço funciona só com o texto. **Nunca** usa a voz sintética.

### 8.3 Hoje (liturgia do dia)
- **Calendário litúrgico calculado no próprio app, sem internet:**
  - Páscoa e as datas móveis;
  - tempos litúrgicos;
  - ano A, B ou C e ano par ou ímpar;
  - solenidades, festas e memórias do Calendário Romano Geral;
  - **calendário próprio do Brasil** (ex.: N. Sra. Aparecida em 12/10, com as transferências de solenidades para o domingo usadas no Brasil);
  - cor litúrgica.
- **Leituras do dia por referência**: 1ª leitura, salmo responsorial, 2ª leitura e evangelho, no formato católico "Mt 18,12-14". As referências são fatos e não têm dono, mas a tabela precisa ser montada por nós (ver 8.7). Um botão leva à liturgia no site oficial da CNBB, só um link, para quem quiser ler o texto.
- **Santo do dia:** um texto curto nosso, escrito a partir de fatos históricos, para cada dia do ano.
- **Próximos dias:** os próximos 7 dias são grátis. O mês inteiro é do Apoiador.
- **Atalhos:** terço do dia e novena em andamento.

### 8.4 Orações e novenas
- **Devocionário com cerca de 60 orações tradicionais**, com favoritos e busca. Exemplos: Sinal da Cruz, Pai-Nosso, Ave-Maria, Glória, Creio, Salve-Rainha, Santo Anjo, Ângelus e Regina Caeli, Ato de Contrição, Lembrai-vos, Magnificat, Te Deum, Oração a São José, Oração a São Miguel, Ladainha de Nossa Senhora, orações da manhã e da noite, e antes e depois das refeições.
- **Redação igual à que se reza no Brasil hoje.** Quando houver duas formas em uso, fica a do novo Missal da CNBB. Não se copia o livro, mas a redação dessas orações tradicionais é de domínio público.
- **Cerca de 15 novenas** com texto nosso, para os santos mais procurados no Brasil e para as grandes festas.
  - A pessoa começa a novena e o app lembra todo dia, guardando em que dia ela está.
  - O app avisa quando está perto de começar a novena de uma festa (ex.: a de N. Sra. Aparecida começa em 03/10).
- **Lembretes:**
  - terço, no horário escolhido;
  - Ângelus às 12h (opcional);
  - novena;
  - início de novenas.
  - Todos são locais e podem ser desligados um a um.

### 8.5 Eu
Contém:
- tamanho da letra e tema (claro, escuro, sépia);
- ajustes do terço;
- lembretes;
- Apoiador (com "Restaurar compra" e o caminho para cancelar);
- "Oferta";
- créditos (vozes e fontes);
- reportar erro (e-mail contato@tonetisistemas.com.br, o mesmo do Sarça);
- política de privacidade.

O "Plano de Vida", do Apoiador, é um registro discreto de dias rezados, sem cobrar e sem "perder a sequência".

### 8.6 Áudio: como a gravação vira o terço
- O builder analisa a gravação, detectando os silêncios e escutando os trechos, e recorta cada oração num arquivo próprio: Pai-Nosso, Ave-Maria, Glória, "Ó meu Jesus", Creio, Salve-Rainha, anúncios dos mistérios. Se a gravação separar a 1ª parte da Ave-Maria da 2ª, recorta as duas para um "modo diálogo".
- **Risco conhecido:** uma gravação de 26 min costuma ter só **um** conjunto de mistérios. Os anúncios dos outros 15 mistérios não existirão em voz. Nesse caso:
  - o anúncio aparece só na tela, com uma pausa;
  - as orações repetidas (Pai-Nosso, Ave-Maria, Glória) usam a gravação.
  - O builder relata ao dono o que tem e o que falta antes de seguir.
- Os arquivos de áudio vão **dentro do app**, sem download separado e funcionando sem internet. Se o tamanho pesar, o builder usa uma compressão de voz que mantenha a qualidade.
- O texto na tela sempre acompanha o áudio.

### 8.7 Conteúdo e direitos
- **Calendário:** o cálculo é próprio. O builder pode usar uma biblioteca aberta de calendário romano se a licença permitir (ex.: MIT) e conferir o calendário do Brasil contra o Diretório Litúrgico da CNBB do ano.
- **Tabela de referências das leituras (Lecionário):** precisa ser montada para os ciclos de domingo (A, B, C), os dias de semana (anos I e II) e os santos. O builder procura uma fonte aberta de referências. Se não houver, monta a tabela a partir de fontes públicas e confere por amostragem com o Diretório da CNBB, guardando só referências e nunca texto.
- **Orações, novenas e santos:** textos escritos por nós. **Revisão por um padre antes do lançamento** é recomendada; o dono decide quem. O app mostra "Textos revisados por …" se houver.
- Nada de revelações não aprovadas pela Igreja.

### 8.8 Arquitetura
- **App:**
  - Flutter, com o mesmo conjunto do Sarça: Riverpod, go_router, drift e notificações locais;
  - áudio em segundo plano (pacote de áudio com serviço do sistema);
  - RevenueCat para o Apoiador (o mesmo projeto do Sarça, com um app novo);
  - Crashlytics.
- **Sem servidor.** O conteúdo vai embutido no app.
- **Dados da pessoa** (lugar no terço, novenas, favoritos, ajustes) ficam no celular. Vão junto com o backup automático do Android e do iPhone.
- **Repositório GitHub novo**, com os mesmos fluxos automáticos do Sarça: testes, APK, loja e TestFlight. Identificador do app: `app.rosariovivo`. O builder confere se está livre.
- **Site de privacidade e termos** no Easypanel do dono, como o do Sarça.

### 8.9 Identidade visual
- **Paleta:**
  - azul-manto `#1F3A5F`;
  - rosa `#B84A62`;
  - dourado `#D4A64A`;
  - creme `#FBF6EE`.
- Tema claro e tema escuro.
- **Fontes:** as mesmas do Sarça (Atkinson Hyperlegible para ler e uma fonte de título com personalidade, com licença OFL).
- **Ícone:** rosa estilizada com as contas do terço formando um círculo, sobre azul-manto.
- **Na loja:**
  - Título: "Rosário Vivo: Terço e Liturgia".
  - Descrição curta: "Terço com voz humana, liturgia do dia e novenas. Sem anúncio, sem cadastro."
  - Vitrine no estilo que o dono aprovou no Sarça.

### 8.10 Monetização: regras de comportamento
> **Decisão do dono em 15/12/2026: sem assinatura; tudo grátis; só oferta avulsa de R$ 5, 10, 20 e 50, repetível.** Isto vale acima do que está escrito abaixo sobre Apoiador, extras e teste grátis.

- Iguais às do Sarça:
  - sem cobrança na abertura;
  - a oferta aparece só ao tocar num extra, e no máximo 1 vez por semana em outros lugares;
  - 7 dias grátis só nos extras;
  - aviso no 5º dia do teste;
  - restaurar compra fácil.
- **Oferta avulsa:** compra única de valor livre entre opções fixas (ex.: R$ 5, R$ 10, R$ 20). Não dá extras, só agradece.

### 8.11 Decisões tomadas depois da revisão do documento (chamadas do Claude, o dono pode corrigir)
- **Tabela de leituras.** As referências ("Mt 18,12-14") são fatos, e a escolha das leituras é da Igreja universal (Ordo Lectionum Missae), não de um site. **Pode-se extrair só as referências** de fontes públicas; nunca o texto das leituras. A tabela é conferida cruzando pelo menos duas fontes independentes, e as divergências vão para uma lista de conferência manual. **O lançamento espera a tabela completa**: domingos A, B e C, dias de semana I e II, santos, festas e as transferências do Brasil. "Liturgia sempre certa" não admite buracos.
- **Gravação diferente do texto.** Se a voz rezar uma oração com redação diferente da usada hoje no Brasil (Creio, Salve-Rainha, "Ó meu Jesus" etc.), **aquela oração toca sem áudio**, com pausa e só o texto. Diferença só de pronúncia ou ritmo não conta. A tela sempre mostra o texto oficial. O builder entrega ao dono a lista do que tem voz e do que não tem.
- **Data-alvo e corte da 1ª versão.**
  - **Lançar antes da Quaresma de 2027** (Quarta-feira de Cinzas em 10/02/2027), a época de maior procura.
  - **O Apoiador entra no lançamento**, com todos os extras de 7.
    - Arte sacra: pinturas antigas em domínio público.
    - Música do modo dormir: gravações com licença livre (CC0 ou domínio público), com os créditos guardados.
  - Se a data apertar, **o widget e o modo dormir** passam para a 1.1. Nunca se lança algo para tirar depois.
- **Revisão dos textos:** o dono não conhece um padre e confiou no Claude (09/12/2026). Por isso, o app sai sem o selo "Textos revisados por …". Nesse caso os textos das orações seguem a redação tradicional em uso, conferida com pelo menos duas fontes católicas públicas. As novenas e os santos são escritos com cuidado e revisados pelo próprio Claude contra a lista de anti-objetivos.

## 9. Medidas de sucesso
- Nota 4,7 ou mais nas duas lojas.
- Menos de 1% de reclamações de "áudio parou", "não abre" e "perdi o lugar".
- Terços completados por dia.
- Conversão para Apoiador.

## 10. Depois do lançamento
- Bíblia Matos Soares (01/2028), ou Ave Maria e CNBB se vierem as licenças.
- Mais vozes, se outras comunidades autorizarem.
- Missa completa e texto das leituras, se a CNBB licenciar.
- Terço em família por link de WhatsApp.
- Mais terços.
- Espanhol.

## 11. Fica a critério do builder
Ficam a critério do builder:
- a divisão em planos e tarefas;
- as bibliotecas exatas;
- o formato do banco de conteúdo;
- a técnica de recorte do áudio;
- o desenho fino das telas, dentro da seção 8;
- as datas e os textos das ~15 novenas e do santo de cada dia.

Tudo isso deve respeitar as seções 4, 5 e 7.
