# Pedidos ao coordenador (holandês, plano 13)

Mudanças em arquivos comuns que o holandês precisaria, ou decisões que não são minhas. Nada disso foi
feito no ramo `plano-13-nl`.

1. **Modelo da ElevenLabs por idioma.** Para o holandês **não é preciso mudar nada**: o
   `eleven_multilingual_v2` (fixo em `tool/audio/gerar_voz.py`) tem neerlandês (API `/v1/models`,
   20/12/2026) e as duas vozes escolhidas são verificadas em `nl` nesse modelo. O
   `tool/audio/idiomas/nl.json` tem `"modelo": "eleven_multilingual_v2"` para ficar igual aos outros
   idiomas novos; quando o `gerar_voz.py` passar a ler o campo `modelo` (pedido do vietnamita e do
   húngaro), o holandês continua funcionando.
2. **Dias especiais.** Fonte do Moederdag (2º domingo de maio em NL e SR) e da padroeira (Onze Lieve
   Vrouw ter Nood, Heiloo, 15/8, só no calendário NL) em `docs/pesquisa/nl/dias-especiais-nl.md`
   (juntar em `docs/pesquisa/dias-especiais.md`).
3. **Novidades da 1.8.0 nos outros idiomas.** A frase em holandês está em `docs/loja/ficha-nl.md`.
4. **Preços nas fotos:** o holandês usa `FakeBilling.euroTips` (já existia); nenhuma moeda nova.
   Suriname (SRD) fica com a conversão automática da loja.
5. **Revisão humana das orações.** Várias orações em `oracoes-nl.md` estão como "TRADUÇÃO NOSSA"
   (sem fonte conferida). Sugiro que um falante católico de holandês leia `assets/conteudo/nl/` antes
   de publicar. 10 orações ficaram escondidas (lista no relatório).
6. **Suriname:** as regras (Epifania e Ascensão no domingo, Corpus na quinta) seguem o único
   calendário da Conferência Episcopal das Antilhas que achamos (Trinidad e Tobago). Se o dono tiver
   contato com o bispado de Paramaribo, vale confirmar.
7. Nenhuma chave nova no ARB, nenhuma regra nova de calendário, nenhuma mudança em `normalize()`
   (ë, ï, é, ü já são tratados) e nenhum país novo em comum: a Bélgica usa o `BE.json` do francês sem
   mudança, só com `BE.nl.names.json`. Com o celular em outra língua na Bélgica (ex. `tr_BE`) o app vai
   para o francês (a lista do francês vem antes), como antes.
