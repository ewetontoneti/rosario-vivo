# Pedidos ao coordenador (indonésio, plano 13)

Mudanças em arquivos comuns que o indonésio precisaria, mas que não fiz
(não são arquivos meus).

1. **Preços de exemplo em rupias nas fotos da loja.** Em
   `app/test/helpers/fake_billing.dart`, uma lista `rupiahTips` (por exemplo
   Rp 15.000 / Rp 29.000 / Rp 59.000 / Rp 149.000) e, em
   `integration_test/telas_test.dart`, trocar a minha linha para
   `'id' => FakeBilling.rupiahTips,`. Enquanto isso, as fotos em indonésio
   mostram preços em dólar.
2. **Novidades da 1.8.0 nos outros idiomas.** A frase em indonésio está em
   `docs/loja/ficha-id.md`; a lista das novidades da 1.8.0 em todas as
   línguas da loja é do coordenador.
3. Nenhuma chave nova no ARB, nenhuma regra nova em `normalize` (o indonésio
   não usa acentos) e nenhuma regra nova de calendário foram necessárias.
