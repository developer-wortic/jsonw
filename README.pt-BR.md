<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/banner-escuro-pt.svg">
    <img alt="jsonW: o JSON não foi feito para a IA. O jsonW foi." src="assets/banner-claro-pt.svg" width="100%">
  </picture>
</p>

<p align="center">
  <a href="https://www.npmjs.com/package/@wortictecnologia/jsonw"><img alt="npm" src="https://img.shields.io/npm/v/@wortictecnologia/jsonw?style=flat-square&color=cb3837&label=npm"></a>
  <a href="https://jsonw.org"><img alt="site" src="https://img.shields.io/badge/site-jsonw.org-0049ff?style=flat-square"></a>
  <img alt="versão" src="https://img.shields.io/badge/vers%C3%A3o-2.2.0-1d1d1f?style=flat-square">
  <img alt="plataformas" src="https://img.shields.io/badge/macOS%20%C2%B7%20Linux%20%C2%B7%20Windows-bin%C3%A1rios-1d1d1f?style=flat-square">
  <img alt="SDKs" src="https://img.shields.io/badge/SDKs-14%20linguagens%20%2B%20WebAssembly-2ac2f3?style=flat-square">
  <img alt="pós-quântica" src="https://img.shields.io/badge/transmiss%C3%A3o-p%C3%B3s--qu%C3%A2ntica-0049ff?style=flat-square">
  <a href="LICENCA.md"><img alt="licença" src="https://img.shields.io/badge/licen%C3%A7a-Uso%20Sustent%C3%A1vel%202.0-1d1d1f?style=flat-square"></a>
</p>

<p align="center">
  <a href="https://jsonw.org"><b>Site</b></a> ·
  <a href="https://jsonw.org/paper"><b>Paper</b></a> ·
  <a href="#instalar"><b>Instalar</b></a> ·
  <a href="#os-20-recursos"><b>Recursos</b></a> ·
  <a href="#medido"><b>Medido</b></a> ·
  <a href="#perguntas"><b>Perguntas</b></a> ·
  <a href="AGENTS.md"><b>Para agentes de IA</b></a> ·
  <a href="#licença"><b>Licença</b></a> ·
  <a href="README.md"><b>English</b></a>
</p>

---

**O jsonW é um formato de dados para a era da IA: um arquivo que é ao mesmo tempo texto compatível com JSON, armazenamento
em colunas como o Parquet, índice de vetores para a busca por significado e camada de permissão.** O mesmo dado tem três
formas sem perda (linha, coluna e texto), tipos de negócio de verdade (dinheiro com moeda, decimal exato, medida com
unidade, código exato, documento com dígito verificador, vetores) e **22 recursos dentro do arquivo**, da busca top-k por
cosseno à permissão por linha de cada cliente, da custódia por coluna à transmissão pós-quântica. SDKs em 14 linguagens e
WebAssembly, tipos de TypeScript incluídos, feito pela [Wortic](https://wortic.com.br).

Hoje o mesmo registro trafega em **JSON**, é guardado em **CSV ou Parquet**, é copiado para um **banco de vetores** para a
busca por significado e passa por mais uma **camada de permissão**. Cada conversão custa tempo e memória e, às vezes, o
próprio dado: o preço que vira texto, o CPF que perde o zero, o peso que ninguém sabe se era grama ou quilo. O jsonW guarda
tudo num lugar só. A Wortic roda nele os próprios modelos de IA, o índice dos agentes, a API de dados de empresas e a borda
da rede.

```text
6,6×     menor que o JSONL sem compressão
3.397×   mais rápido para ler uma coluna inteira
87×      mais rápido para gravar
```
<sub>Medido em 09/12/2026 com o binário público 2.1.0: 100 mil registros sintéticos, mediana de 10 execuções, contra o mesmo
conjunto em JSONL. O JSONL comprimido com zstd ou xz fica menor que o nível padrão (o nível máximo fica abaixo dos dois), e
leitores de JSON mais rápidos diminuem a diferença. Metodologia e limites no <a href="https://jsonw.org/paper">paper</a>.
Para medir na sua máquina: <code>wjsw medir</code>.</sub>

Com dado real, seis tabelas dos dados abertos de marcas do INPI (30,9 milhões de linhas, 7,05 GB de CSV, convertidas 1:1):

```text
4,0×     menor que o CSV
1,7×     mais rápido que o Parquet (DuckDB, 8 fios) para contar os 2,37 milhões de registros em vigor
1        arquivo com tipos, busca, permissão e custódia dentro
```

## Instalar

| Você usa | Instale | Depois |
|---|---|---|
| **Node.js · TypeScript** (Next.js, Remix, Astro, Nuxt, SvelteKit, NestJS, Express) | `npm install @wortictecnologia/jsonw` | `import { Leitor, Escritor } from "@wortictecnologia/jsonw"`; os tipos vêm no `index.d.ts` |
| **Navegador · React Native · Deno · Bun · borda** | `npm install @wortictecnologia/jsonw` | `import { carregar } from "@wortictecnologia/jsonw/wasm"`; só leitura, 193 KB ([`sdk/wasm`](sdk/wasm/)) |
| **Flutter · Dart** | [`sdk/dart`](sdk/dart/) e a `libjsonw` de `bin/` | `Leitor('dados.jsw')` |
| **iOS · macOS (Objective-C, Swift)** | [`sdk/objc`](sdk/objc/) · [`sdk/swift`](sdk/swift/) e a `libjsonw` | `[JWLeitor leitorComCaminho:erro:]`, com nomes para Swift |
| **COBOL** (GnuCOBOL 3.2+) | [`sdk/cobol`](sdk/cobol/) e a `libjsonw` de `bin/` | `CALL STATIC "jsonw_abrir"` |
| **Linha de comando** (macOS, Linux, Windows) | `npx -p @wortictecnologia/jsonw jsonw` ou os binários em [`bin/`](bin/) | `jsonw de-json dados.jsonl dados.jsw` |
| **Python · Go · Rust · Java · Kotlin · PHP · Ruby · C · C++** | a pasta do SDK em [`sdk/`](sdk/) e a `libjsonw` de `bin/` | uma classe por papel: `Leitor` e `Escritor` |
| **PostgreSQL · MySQL · MariaDB · SQLite · Redis · MongoDB** | o `wcon` de `bin/` | `wcon pg "select …" saida.jsw`, ida e volta sem perda |
| **Apache · nginx · LiteSpeed · Caddy · IIS** | o `wjsw-cgi` de `bin/` e [`servidores-web/`](servidores-web/) | serve `.jsw` com a visão por permissão aplicada |

Telas em React, Vue, Svelte e Solid leem o jsonW pela rota do seu servidor, e a coluna escondida nunca chega ao navegador.

## Em 30 segundos

```bash
git clone https://github.com/developer-wortic/jsonw && cd jsonw
./baixar-binarios.sh        # baixa os binários da versão publicada e confere SHA256 e atestado
P=bin/macos-arm64            # ou bin/linux-x86_64, bin/linux-arm64, bin/windows-x86_64 (wjsw.exe)

printf '%s\n' '{"id":1,"produto":"Café especial","preco":"12,50 BRL","peso":"250 g","sku":"CAF-0250"}' \
              '{"id":2,"produto":"Pão de queijo","preco":"8,90 BRL","peso":"1 kg","sku":"PDQ-1000"}' > vendas.jsonl

$P/wjsw de-texto "id:i64,produto:texto,preco:dinheiro,peso:medida[g],sku:codigo" vendas.jsonl vendas.jsw
$P/wjsw ver vendas.jsw          # linhas em jsonW-texto: o 1 kg virou 1000 g (a coluna é medida[g])
$P/wjsw conferir vendas.jsw     # custódia do arquivo inteiro
$P/wjsw para-texto vendas.jsw --json   # de volta para JSON, sem perda
```

A referência completa de tipos e comandos está no [`AGENTS.md`](AGENTS.md).

## Três formas, um modelo

```mermaid
flowchart LR
    M(("um modelo<br/>de dados"))
    M --- L["<b>Linha</b><br/>binária, valor após valor<br/><i>mensagem · evento · tempo real</i>"]
    M --- C["<b>Coluna</b><br/>arquivo .jsw em blocos por coluna<br/><i>lote · histórico · treino · busca</i>"]
    M --- T["<b>Texto</b><br/>jsonW-texto, todo JSON vale<br/><i>gente lendo e escrevendo</i>"]
```

| Forma | No lugar de | Para |
|---|---|---|
| **Linha** | JSON, MessagePack, CBOR, Protobuf | mensagem, evento, tempo real, o fio |
| **Coluna** (`.jsw`) | JSONL, CSV, Parquet | arquivo, lote, treino, busca; lida direto do disco |
| **Texto** (jsonW-texto) | JSON, TOML, YAML | gente; **todo JSON válido é jsonW-texto válido** |

## Os tipos que o JSON não tem

Decimal exato (`decimal[2]`, nunca ponto flutuante) · dinheiro com moeda ISO 4217 em cada valor (`dinheiro`) · medida com
89 unidades em 14 grandezas, convertida ao gravar (`medida[kg]`) · código guardado byte a byte (`codigo`) · 39 documentos
com dígito verificador (`mascara(cpf)`, `mascara(cnpj)`, `mascara(iban)`…) · texto Unicode inteiro · tempo em
microssegundos UTC · url validada · texto repetido (`dic`) · vetores (`vf32`, `vf16`, `bits`, `vq8`, `vq4`, `vf32[n]+vqx`) ·
tensores (`tensor<bf16>[768,768]`) · mídia · lista, objeto, mapa e JSON aberto (`qualquer`). Quem lê aceita `1.234,56` e
`1,234.56`, sem depender da configuração regional.

## Os 22 recursos

| # | Recurso | Em uma linha |
|---|---|---|
| 1 | **Busca por termos** | vetor esparso com IDF |
| 2 | **Busca por significado** | cosseno sobre vetores `vf32`, `vf16`, `vq8`, `vq4` ou `vqx` |
| 3 | **Grade multilinear** | bilinear, trilinear e além, direto do arquivo |
| 4 | **Nota por pedido** | pesos, cosseno, esparso ou grade num pedido de uma linha |
| 5 | **As k melhores** | sempre na mesma ordem: nota maior primeiro e, no empate, a linha menor |
| 6 | **Zonas** | a busca pula blocos inteiros que não podem ter a resposta, por faixa ou por valor exato |
| 7 | **Dicionário** | texto repetido guardado uma vez por arquivo |
| 8 | **Índice por chave** | vai direto às linhas de uma chave, sem varrer |
| 9 | **Léxico** | acha todos os termos de uma tabela num texto, de uma vez, sem acento e sem caixa |
| 10 | **Gravação viva** | lê enquanto outro processo grava, sem ver bloco pela metade |
| 11 | **Vivo, apagado e histórico** | gravar a chave de novo edita; `_apagado: true` exclui; o compactar guarda só o que vale |
| 12 | **Visão por permissão** | coluna, linha e célula, conforme a credencial |
| 13 | **Custódia** | SHA-256 ou BLAKE3 em cadeia, por bloco ou por coluna: um byte trocado falha no `conferir` |
| 14 | **Leitura remota parcial** | por HTTP Range, baixa só os blocos das linhas lidas |
| 15 | **Grafia e som parecidos** | filtro `~~` em português, inglês, espanhol e chinês |
| 16 | **Sinais do áudio** | tom, pausas, intensidade, jitter, shimmer, formantes e ritmo da fala, numa linha de jsonW |
| 17 | **Sinais do texto** | intensificadores, polaridade, negação, voz passiva, pronomes, risos e ironia, em 4 línguas |
| 18 | **Vídeo em cenas** | cortes de cena, os sinais de cada trecho e um mosaico dos quadros |
| 19 | **Coluna por bloco e por tenant** | o bloco de outro cliente nem abre |
| 20 | **Transmissão pós-quântica** | o fio do jsonW sobre QUIC e TLS 1.3 com troca de chaves `X25519MLKEM768` |
| 21 | **Blocos que se consertam** | paridade Reed-Solomon opcional por faixa de blocos: até 2 blocos estragados em cada 10 voltam byte a byte (`wjsw proteger`, `wjsw consertar`); leitor antigo simplesmente ignora |
| 22 | **Sincronização pela diferença** | duas cópias ficam iguais mandando só o que mudou (`wjsw sincronizar`, por pipe ou ssh): de 37 a 83 vezes menos bytes que o rsync na nossa medida |

Os recursos 16 a 18 medem **como** alguém falou, escreveu ou apareceu; eles não decidem nada (quem interpreta é o seu
modelo). Saem pelos SDKs, sempre como uma linha de jsonW-texto no esquema declarado.

```bash
$P/wjsw filtrar marcas.jsw "nome ~~pt Kokakola"            # acha "Coca-Cola" (e "Kokakola Bebidas")
$P/wjsw avaliar trechos.jsw cosseno v "<vetor da pergunta>" 5  # as 5 melhores pelo cosseno, sem banco de vetores
$P/wjsw reconhecer termos.jsw "texto a classificar" --json  # os termos do léxico achados no texto
$P/wjsw regravar dados.jsw dados-max.jsw --max3             # compressão máxima, para guardar
```

## Medido

Todos os números abaixo foram medidos em 09/12/2026 com o binário público 2.1.0 (`bin/linux-x86_64/wjsw`), num servidor
Linux de 8 núcleos. Saídas brutas e roteiros: [jsonw.org/paper/medidas/2026-12-09](https://jsonw.org/paper/medidas/2026-12-09/).

| 100 mil registros | JSONL | jsonW | Razão (mediana, faixa de 10 execuções) |
|---|---|---|---|
| Gravar | 26.866 ms | 322 ms | **87×** (52 a 142) |
| Ler tudo | 7.186 ms | 113 ms | **64×** (42 a 110) |
| Ler uma coluna | 7.186 ms | 1,97 ms | **3.397×** (1.611 a 5.432) |
| Tamanho, nível padrão | 519,3 MB | 79,1 MB | **6,6×** menor |
| Tamanho, `--max` | 519,3 MB | 1,36 MB | **381×** menor (zstd -19: 194×, xz -9: 332×) |
| Uma mensagem no fio | 5.157 B | 1.073 B | **4,8×** menor |

Vetor `vqx`: 2.000 vetores de 64 dimensões ocuparam 47.300 bytes, contra 136.644 do `vq8` e 512.644 do `vf32`, e a busca
pelo cosseno devolveu a linha certa em primeiro lugar. Custódia por coluna: com um bit trocado em 200 posições de um arquivo
de 20 mil linhas, o `conferir` acusou as 200, a consulta na coluna intacta respondeu certo as 200 vezes, e nenhuma consulta
devolveu número errado como se estivesse certo.

**Dado real (dados abertos de marcas do INPI, seis tabelas, 30.935.397 linhas, 7,05 GB de CSV, cada valor guardado como o texto original):** `.jsw` de 1,75 GB no `--max` (**4,0×** menor que o CSV), Parquet (zstd, DuckDB 2.0.1, tipos deduzidos) de 1,23 GB. Contar os 2.366.016 registros em vigor: **106 ms** no `.jsw` contra 176 ms do Parquet com 8 fios e 165 ms com 1 fio (mediana de 9 rodadas intercaladas). Contagem da classe 35: 145 ms no `--max` contra 125 ms (8 fios) e 188 ms (1 fio).

## jsonW, JSON, Parquet, CSV, Arrow e Protobuf

| | **jsonW** | JSON · JSONL | CSV | Parquet | Arrow IPC | MessagePack · CBOR | Protobuf |
|---|:-:|:-:|:-:|:-:|:-:|:-:|:-:|
| Forma de texto legível | ✅ | ✅ | ✅ | — | — | — | — |
| Forma de linha binária para tempo real | ✅ | — | — | — | ✅ | ✅ | ✅ |
| Arquivo em colunas que pula blocos | ✅ | — | — | ✅ | — | — | — |
| Conversão sem perda entre texto, linha e coluna | ✅ | — | — | — | — | — | — |
| Decimal exato (nunca ponto flutuante) | ✅ | — | — | ✅ | ✅ | — | — |
| Dinheiro com a moeda em cada valor | ✅ | — | — | — | — | — | — |
| Medida com unidade, convertida ao gravar | ✅ | — | — | — | — | — | — |
| Vetores tipados e top-k por cosseno no arquivo | ✅ | — | — | — | — | — | — |
| Permissão por coluna, linha e célula | ✅ | — | — | — | — | — | — |
| Custódia que acusa adulteração (SHA-256 ou BLAKE3 em cadeia) | ✅ | — | — | — | — | — | — |
| Leitura parcial por HTTP Range (S3, R2, CDN) | ✅ | — | — | ✅ | ✅ | — | — |
| Todo JSON válido entra como está | ✅ | ✅ | — | — | — | — | — |

## A permissão dentro do formato

```mermaid
sequenceDiagram
    autonumber
    participant App as Aplicação
    participant S as Servidor (wjsw, wjsw-cgi ou SDK)
    participant F as arquivo .jsw
    App->>S: pedido + credencial assinada (HMAC-SHA256)
    S->>S: confere assinatura, validade, nonce e sequência
    S->>F: abre só os blocos do tenant da credencial
    F-->>S: linhas do cliente
    S->>S: esconde colunas +pessoal e +escopo(x) sem o escopo
    S-->>App: só o que essa sessão pode ver
```

- **Coluna:** `+escopo(x)` só aparece com o escopo `x`; `+pessoal` só com o escopo `pessoal`. Coluna escondida também não
  serve de filtro.
- **Linha:** com uma coluna inteira `tenant` ou `tenant_id`, só as linhas do tenant da credencial aparecem; o bloco de outro
  cliente nem abre.
- **Célula:** os dois juntos. O dado escondido nunca sai do servidor.
- **Cifra em repouso:** o escritor chama `jsonw_cifrar` antes da primeira linha e grava uma chave de dados aleatória por
  arquivo, protegida pela chave do tenant com XChaCha20-Poly1305 (a chave vem de `WJSW_CHAVE_ARQ` ou da credencial `wjsw-chave`
  e nunca passa pela ABI). Sem a chave, nem a custódia abre.

## SDKs

Um SDK por linguagem, sobre a mesma interface estável, todos conferidos pela mesma prova byte a byte (`cd sdk && bash
prova.sh`): **Node.js/TypeScript, Python 3, Go, Rust, Java 22+, Kotlin, Swift, PHP 8, Ruby, Dart, Objective-C, C, C++17 e
COBOL**, e WebAssembly para o navegador.

```python
import jsonw
with jsonw.Escritor("vendas.jsw", "id:i64,produto:texto,preco:dinheiro") as w:
    w.gravar({"id": 1, "produto": "Café especial", "preco": "12,50 BRL"})
with jsonw.Leitor("vendas.jsw") as r:
    r.indexar("produto")                 # índice por chave, montado uma vez
    print(r.campo(0, "preco"))           # acesso direto, sem decodificar o resto
    r.conferir()                         # confere a custódia
```

## Bancos de dados e nuvem

O `wcon` leva os dados do seu banco para um `.jsw` e de volta, **ida e volta sem perda**, numa transação só. O `wremoto`
lê um `.jsw` guardado no R2, no S3 ou em qualquer servidor HTTP e baixa só os blocos que a consulta usa.

| Banco | Banco → jsonW | jsonW → banco |
|---|---|---|
| **PostgreSQL** | `wcon pg "<sql>" saida.jsw` | `wcon pg-gravar arq.jsw esquema.tabela` |
| **MySQL · MariaDB** | `wcon mysql host:porta/banco "<sql>" saida.jsw` | `wcon mysql-gravar arq.jsw host:porta/banco tabela` |
| **SQLite** | `wcon sqlite arq.db "<sql>" saida.jsw` | `wcon sqlite-gravar arq.jsw arq.db tabela` |
| **Redis · Valkey** | `wcon redis host:porta "padrao*" saida.jsw` | `wcon redis-gravar arq.jsw host:porta` |
| **MongoDB** | `wcon mongo host:porta/banco colecao '{"filtro":1}' saida.jsw` | `wcon mongo-gravar arq.jsw host:porta/banco colecao` |
| **JSON · JSONL** | `wjsw de-json entrada.jsonl saida.jsw` (esquema inferido) | `wjsw para-texto arq.jsw --json` |
| **R2 · S3 · HTTP** | `wremoto info\|ver\|filtrar <url>` | só leitura, por Range |

O esquema vem do próprio banco: `numeric` → `decimal` exato, `bigint` → `i64`, `timestamptz` → `tempo`, `vector` e `halfvec`
do pgvector → `vf32[n]` e `vf16[n]`. O valor viaja sempre como dado, nunca montado dentro de um comando, e a senha vem de
um arquivo, nunca da linha de comando. Provado célula a célula contra PostgreSQL 14, 16 e 18, MariaDB 11.8, SQLite, Redis 7
e MongoDB 7.

```bash
export WJSW_R2_CRED=~/.cred/r2                          # arquivo com chave:segredo (nunca na linha de comando)
wremoto filtrar r2://meu-bucket/vendas.jsw "preco > 100" # cabeçalho, rodapé e só os blocos que podem ter a resposta
```

O `wjsw-cgi` serve `.jsw` no **Apache, nginx, LiteSpeed, Caddy e IIS**, e todo pedido passa por ele, então a visão por
permissão vale sempre. Configurações prontas em [`servidores-web/`](servidores-web/).

## Pronto para a computação quântica

O fio do jsonW corre sobre QUIC com TLS 1.3 e a troca de chaves híbrida **X25519MLKEM768** (ML-KEM do NIST, FIPS 203):
vários fluxos numa conexão, sem um travar o outro. O `wremoto` usa HTTPS com TLS 1.3 e a mesma troca híbrida sempre que o
servidor oferece. A custódia e a credencial usam só hash e HMAC de 256 bits, que seguem seguros diante do computador
quântico.

## Plataformas e versões

macOS arm64 · Linux x86_64 e ARM64 (glibc 2.34+) · Windows x86_64 · WebAssembly. O `wcon` e o `wremoto` saem para macOS e
Linux (no Windows, pelo WSL). Todo leitor desde a 1.3 lê todo `.jsw` anterior. Arquivo gravado com custódia por coluna
(`WJSW_VERSAO=11`) pede leitor 2.1; o leitor antigo recusa com `versao do jsonW desconhecida`, nunca lê errado. Atualize
quem lê junto com quem grava.

**Novidades:** a 2.1 trouxe a custódia por coluna (a consulta confere só as colunas que lê). A 2.0 trouxe o salto de bloco
por valor exato, o vetor `vqx`, a compressão máxima (`--max3`), a cifra em repouso e a leitura por valores tipados nos SDKs.

## Perguntas

**O que é o jsonW?**
Um formato de dados e as ferramentas dele. O mesmo dado vive como texto (todo JSON é jsonW-texto válido), como linha binária
para tempo real e como arquivo `.jsw` em colunas, sem perda entre eles. Tipos, busca, permissão e custódia fazem parte do
formato, não de sistemas em volta dele.

**O jsonW substitui o JSON?**
Para guardar, analisar e alimentar IA, sim. No fio você pode continuar com JSON: todo JSON válido é jsonW-texto válido, e o
`wjsw para-texto arq.jsw --json` devolve JSON estrito.

**jsonW ou Parquet?**
Escolha o jsonW quando o dado precisa de tipo de negócio (dinheiro, medida, código exato), busca por significado, permissão
por cliente ou prova de que nenhum byte mudou: o Parquet não traz nada disso sozinho. Na base do INPI, o jsonW contou os registros em vigor 1,7× mais rápido que o Parquet com 8 fios; o Parquet ficou 1,4× menor, porque converte datas e números em tipos binários, e o `.jsw` guardou cada valor como o texto original.

**Como guardo embeddings para RAG sem banco de vetores?**
Declare uma coluna de vetor e busque nela: `wjsw de-texto "id:i64,texto:texto,v:vf16[768]" trechos.jsonl trechos.jsw` e
depois `wjsw avaliar trechos.jsw cosseno v "<vetor da pergunta>" 5`. O `vf16` ocupa metade do `float32`; `vq8`, `vq4` e
`vqx` vão além.

**Dá para ler `.jsw` no navegador ou no React Native?**
Sim. `import { carregar } from "@wortictecnologia/jsonw/wasm"` abre um `.jsw` a partir de bytes: linhas, busca, busca por
chave, nota e custódia, sem servidor. A gravação fica no servidor.

**O jsonW serve para SaaS com vários clientes?**
Marque as colunas pessoais e restritas no esquema (`+pessoal`, `+escopo(x)`) e acrescente uma coluna inteira `tenant`. Quem
lê com a credencial assinada só abre os blocos daquele cliente e recebe a coluna escondida como nula.

**E dinheiro e decimal?**
`decimal[2]` nunca passa por ponto flutuante, e `dinheiro` guarda a moeda ISO 4217 em cada valor, então a soma nunca mistura
moedas. `0,1 + 0,2` continua `0,3`.

**O jsonW é código aberto?**
Não. O jsonW é software proprietário da Wortic, de **uso gratuito** dentro dos seus produtos, sob a
[Licença de Uso Sustentável 2.0](LICENCA.md). A documentação, os SDKs, os tipos de TypeScript e os binários são seus para
usar; a implementação é fechada. Veja a [licença](#licença).

**Quem faz o jsonW?**
A [Wortic](https://wortic.com.br), empresa brasileira de tecnologia. A Wortic roda no jsonW os próprios modelos de IA, o
índice dos agentes, a API de dados de empresas e a borda da rede.

## Como citar

```bibtex
@software{jsonw,
  title   = {jsonW: um formato de dados para a era da IA},
  author  = {{Wortic}},
  year    = {2026},
  version = {2.2.0},
  url     = {https://jsonw.org}
}
```

Paper técnico: [jsonw.org/paper](https://jsonw.org/paper) (texto 3.0, 09/12/2026). Metadados para máquinas:
[`CITATION.cff`](CITATION.cff).

## Binários e segurança

O núcleo do jsonW é fechado (veja a licença), por isso ele é distribuído como binário. Os binários não ficam no código
deste repositório: saem só nas versões publicadas, com o `SHA256SUMS.txt` e um atestado de procedência (Sigstore) de
que cada pacote e cada binário saíram deste repositório. O `./baixar-binarios.sh` confere os dois antes de instalar.
Para conferir à mão:

```bash
sha256sum -c SHA256SUMS.txt
gh attestation verify jsonw-<versão>-<plataforma>.tar.gz -R developer-wortic/jsonw
gh attestation verify bin/linux-x86_64/wjsw -R developer-wortic/jsonw
```

## Licença

**[Licença de Uso Sustentável do jsonW 2.0](LICENCA.md)** (o original em português prevalece; [em inglês](LICENSE.md)):
software proprietário da WORTIC LTDA, **de uso gratuito dentro dos seus produtos, em quantos servidores quiser**. Os seus
arquivos são seus. Sem licença comercial, não vale oferecer a terceiros o próprio jsonW (ou um serviço de formato
concorrente), reimplementar o formato, fazer engenharia reversa dos binários ou usar o jsonW para treinar modelos de IA que
o reproduzam. O produto que leva o jsonW traz o aviso "Usa o jsonW, da Wortic (jsonw.org), sob a Licença de Uso Sustentável
do jsonW." Na primeira vez que roda numa máquina, o `wjsw` avisa só a versão e a plataforma; nenhum nome, caminho, dado ou IP
é guardado. Para desligar: `JSONW_SEM_PING=1`. **A biblioteca e os SDKs nunca acessam a rede.**

---

<p align="center">
  <a href="https://wortic.com.br"><img alt="Wortic" src="https://wortic.com.br/site-novo/v5/assets/wortic-logo.png" height="28"></a><br/>
  <sub>O jsonW é criado e mantido pela <a href="https://wortic.com.br">Wortic</a>.</sub>
</p>
