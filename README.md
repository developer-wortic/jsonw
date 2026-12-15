<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/banner-escuro-en.svg">
    <img alt="jsonW: JSON was not built for AI. jsonW was." src="assets/banner-claro-en.svg" width="100%">
  </picture>
</p>

<p align="center">
  <a href="https://www.npmjs.com/package/@wortictecnologia/jsonw"><img alt="npm" src="https://img.shields.io/npm/v/@wortictecnologia/jsonw?style=flat-square&color=cb3837&label=npm"></a>
  <a href="https://jsonw.org"><img alt="site" src="https://img.shields.io/badge/site-jsonw.org-0049ff?style=flat-square"></a>
  <img alt="version" src="https://img.shields.io/badge/version-2.2.0-1d1d1f?style=flat-square">
  <img alt="platforms" src="https://img.shields.io/badge/macOS%20%C2%B7%20Linux%20%C2%B7%20Windows-binaries-1d1d1f?style=flat-square">
  <img alt="SDKs" src="https://img.shields.io/badge/SDKs-14%20languages%20%2B%20WebAssembly-2ac2f3?style=flat-square">
  <img alt="TypeScript types" src="https://img.shields.io/badge/TypeScript-types%20included-3178c6?style=flat-square">
  <img alt="post-quantum" src="https://img.shields.io/badge/transport-post--quantum-0049ff?style=flat-square">
  <a href="LICENSE.md"><img alt="license" src="https://img.shields.io/badge/license-Sustainable%20Use%202.0-1d1d1f?style=flat-square"></a>
</p>

<p align="center">
  <a href="https://jsonw.org"><b>Site</b></a> ·
  <a href="https://jsonw.org/paper/en"><b>Paper</b></a> ·
  <a href="#install"><b>Install</b></a> ·
  <a href="#the-20-features"><b>Features</b></a> ·
  <a href="#measured"><b>Measured</b></a> ·
  <a href="#faq"><b>FAQ</b></a> ·
  <a href="AGENTS.md"><b>For AI agents</b></a> ·
  <a href="#license"><b>License</b></a> ·
  <a href="README.pt-BR.md"><b>Português</b></a>
</p>

---

**jsonW is a data format for the AI era: one file that is at once JSON-compatible text, a columnar store like Parquet, a
vector index for semantic search and a permission layer.** The same data has three lossless forms (row, column, text), real
business types (money with currency, exact decimals, units of measure, exact codes, documents with check digits, embeddings)
and **22 built-in features**, from top-k cosine search to row-level multi-tenant permissions, per-column custody,
self-repairing blocks, sync by difference and post-quantum transport. SDKs in 14 languages plus WebAssembly, TypeScript types included, made by
[Wortic](https://wortic.com.br).

Today the same record travels as **JSON**, is stored as **CSV or Parquet**, is copied into a **vector database** for semantic
search and goes through yet another **permission layer**. Every conversion costs time and memory, and sometimes the data
itself: the price that became a string, the ID that lost its leading zero, the weight nobody knows was grams or kilos.
jsonW keeps all of it in one place. Wortic runs its own AI models, agent index, company data API and network edge on it.

```text
6.6×     smaller than uncompressed JSONL
3,397×   faster to read a whole column
87×      faster to write
```
<sub>Measured 2026-12-09 with the public 2.1.0 binary: 100,000 synthetic records, median of 10 runs, against the same set
in JSONL. JSONL compressed with zstd or xz is smaller than the default level (the maximum level is below both), and faster
JSON libraries narrow the gap. Methodology and limits in the <a href="https://jsonw.org/paper/en">paper</a>. Measure on your
machine: <code>wjsw medir</code>.</sub>

With real data, six tables of the INPI (Brazil) open trademark data (30.9 million rows, 7.05 GB of CSV, converted 1:1):

```text
4.0×     smaller than the CSV
1.7×     faster than Parquet (DuckDB, 8 threads) to count the 2.37 million in-force records
1        file with types, search, permissions and custody inside
```

## Install

| You use | Install | Then |
|---|---|---|
| **Node.js · TypeScript** (Next.js, Remix, Astro, Nuxt, SvelteKit, NestJS, Express) | `npm install @wortictecnologia/jsonw` | `import { Leitor, Escritor } from "@wortictecnologia/jsonw"`; types ship in `index.d.ts` |
| **Browser · React Native · Deno · Bun · edge** | `npm install @wortictecnologia/jsonw` | `import { carregar } from "@wortictecnologia/jsonw/wasm"`; read-only, 193 KB ([`sdk/wasm`](sdk/wasm/)) |
| **Flutter · Dart** | [`sdk/dart`](sdk/dart/) plus `libjsonw` from `bin/` | `Leitor('data.jsw')` |
| **iOS · macOS (Objective-C, Swift)** | [`sdk/objc`](sdk/objc/) · [`sdk/swift`](sdk/swift/) plus `libjsonw` | `[JWLeitor leitorComCaminho:erro:]`, Swift names included |
| **COBOL** (GnuCOBOL 3.2+) | [`sdk/cobol`](sdk/cobol/) plus `libjsonw` from `bin/` | `CALL STATIC "jsonw_abrir"` |
| **Command line** (macOS, Linux, Windows) | `npx -p @wortictecnologia/jsonw jsonw` or the binaries in [`bin/`](bin/) | `jsonw de-json data.jsonl data.jsw` |
| **Python · Go · Rust · Java · Kotlin · PHP · Ruby · C · C++** | the SDK folder in [`sdk/`](sdk/) plus `libjsonw` from `bin/` | one class per role: `Leitor` (reader), `Escritor` (writer) |
| **PostgreSQL · MySQL · MariaDB · SQLite · Redis · MongoDB** | `wcon` from `bin/` | `wcon pg "select …" out.jsw`, round trip with no loss |
| **Apache · nginx · LiteSpeed · Caddy · IIS** | `wjsw-cgi` from `bin/` + [`servidores-web/`](servidores-web/) | serve `.jsw` with the permission view enforced |

React, Vue, Svelte and Solid front ends read jsonW through your server route, so hidden columns never reach the browser.

## 30-second start

```bash
git clone https://github.com/developer-wortic/jsonw && cd jsonw
./baixar-binarios.sh        # downloads the released binaries and checks SHA256 and attestation
P=bin/macos-arm64            # or bin/linux-x86_64, bin/linux-arm64, bin/windows-x86_64 (wjsw.exe)

printf '%s\n' '{"id":1,"product":"Coffee","price":"12.50 USD","weight":"250 g","sku":"CAF-0250"}' \
              '{"id":2,"product":"Cheese bread","price":"8.90 USD","weight":"1 kg","sku":"PDQ-1000"}' > sales.jsonl

$P/wjsw de-texto "id:i64,product:texto,price:dinheiro,weight:medida[g],sku:codigo" sales.jsonl sales.jsw
$P/wjsw ver sales.jsw          # rows in jsonW-text: weight 1 kg became 1000 g (column is medida[g])
$P/wjsw conferir sales.jsw     # full custody check
$P/wjsw para-texto sales.jsw --json   # back to JSON, lossless
```

> The schema and the CLI speak Portuguese (`texto` = text, `dinheiro` = money, `medida` = measure, `codigo` = exact code,
> `ver` = view, `conferir` = verify, `filtrar` = filter). The full type and command reference is in [`AGENTS.md`](AGENTS.md).

## Three forms, one model

```mermaid
flowchart LR
    M(("one data<br/>model"))
    M --- L["<b>Row</b><br/>binary, value after value<br/><i>messages · events · real time</i>"]
    M --- C["<b>Column</b><br/>.jsw file in column blocks<br/><i>batch · history · training · search</i>"]
    M --- T["<b>Text</b><br/>jsonW-text, every JSON is valid<br/><i>humans reading and writing</i>"]
```

| Form | Replaces | For |
|---|---|---|
| **Row** | JSON, MessagePack, CBOR, Protobuf | messages, events, real time, the wire |
| **Column** (`.jsw`) | JSONL, CSV, Parquet | files, batches, training, search; read straight from disk |
| **Text** (jsonW-text) | JSON, TOML, YAML | humans; **every valid JSON is valid jsonW-text** |

## Types JSON doesn't have

Exact decimal (`decimal[2]`, never floating point) · money with ISO 4217 currency per value (`dinheiro`) · measures with 89
units in 14 quantities, converted on write (`medida[kg]`) · exact codes stored byte for byte (`codigo`) · 39 documents with
check digits (`mascara(cpf)`, `mascara(iban)`, EIN, SSN, SIRET, NIF…) · full Unicode text · microsecond UTC time · validated
URLs · dictionary text (`dic`) · vectors (`vf32`, `vf16`, `bits`, `vq8`, `vq4`, `vf32[n]+vqx`) · tensors
(`tensor<bf16>[768,768]`) · media · lists, objects, maps and open JSON (`qualquer`). Readers accept both `1,234.56` and
`1.234,56`, independent of process locale.

## The 22 features

| # | Feature | In one line |
|---|---|---|
| 1 | **Term search** | sparse vector with IDF |
| 2 | **Semantic search** | cosine over `vf32`, `vf16`, `vq8`, `vq4` or `vqx` vectors |
| 3 | **Multilinear grid** | bilinear, trilinear and beyond, straight from the file |
| 4 | **Scoring request** | weights, cosine, sparse or grid in a one-line request |
| 5 | **Top-k** | deterministic: higher score first, ties by lower row |
| 6 | **Zones** | searches skip whole blocks that cannot hold the answer, by range or by exact value |
| 7 | **Dictionary** | repeated text stored once per file |
| 8 | **Key index** | straight to a key's rows, no scan |
| 9 | **Lexicon** | finds every term of a table in a text at once; whole words, accent- and case-insensitive |
| 10 | **Live writing** | read while another process writes, never seeing half a block |
| 11 | **Live, deleted and history** | rewrite a key to edit; `_apagado: true` deletes; compaction keeps only what's live |
| 12 | **Permission views** | column, row and cell, per credential |
| 13 | **Custody** | chained SHA-256 or BLAKE3, per block or per column: any changed byte fails `conferir` |
| 14 | **Partial remote read** | via HTTP Range, fetch only the blocks of the rows you read |
| 15 | **Similar spelling and sound** | `~~` filter in Brazilian Portuguese, US English, Spanish and Chinese |
| 16 | **Audio signals** | pitch, pauses, intensity, jitter, shimmer, formants and speech rate, as one jsonW row |
| 17 | **Text signals** | intensifiers, polarity, negation, passive voice, pronouns, laughter and irony cues, in 4 languages |
| 18 | **Video into scenes** | scene cuts, the signals of each stretch and a frame mosaic |
| 19 | **Per-block and per-tenant columns** | another customer's block is never opened |
| 20 | **Post-quantum transport** | the jsonW wire over QUIC and TLS 1.3 with the `X25519MLKEM768` key exchange |
| 21 | **Self-repairing blocks** | optional Reed-Solomon parity per stripe of blocks: up to 2 damaged blocks in every 10 come back byte for byte (`wjsw proteger`, `wjsw consertar`); old readers just ignore it |
| 22 | **Sync by difference** | two copies become identical sending only what changed (`wjsw sincronizar`, over a pipe or ssh): 37 to 83 times fewer bytes than rsync in our measurement |

Features 16 to 18 measure **how** someone spoke, wrote or appeared; they decide nothing (your model interprets). They come
out through the SDKs, always as one row of jsonW-text in the declared schema.

```bash
$P/wjsw filtrar marcas.jsw "nome ~~pt Kokakola"            # finds "Coca-Cola" (and "Kokakola Bebidas")
$P/wjsw avaliar chunks.jsw cosseno v "<query embedding>" 5  # top 5 by cosine, no vector database
$P/wjsw reconhecer termos.jsw "texto a classificar" --json  # every lexicon term found in the text
$P/wjsw regravar data.jsw data-max.jsw --max3               # maximum compression, for storage
```

## Measured

All numbers below were taken on 2026-12-09 with the public 2.1.0 binary (`bin/linux-x86_64/wjsw`) on an 8-core Linux
server. Raw outputs and scripts: [jsonw.org/paper/medidas/2026-12-09](https://jsonw.org/paper/medidas/2026-12-09/).

| 100,000 records | JSONL | jsonW | Ratio (median, range of 10 runs) |
|---|---|---|---|
| Write | 26,866 ms | 322 ms | **87×** (52 to 142) |
| Read everything | 7,186 ms | 113 ms | **64×** (42 to 110) |
| Read one column | 7,186 ms | 1.97 ms | **3,397×** (1,611 to 5,432) |
| Size, default level | 519.3 MB | 79.1 MB | **6.6×** smaller |
| Size, `--max` | 519.3 MB | 1.36 MB | **381×** smaller (zstd -19: 194×, xz -9: 332×) |
| One message on the wire | 5,157 B | 1,073 B | **4.8×** smaller |

`vqx` vectors: 2,000 vectors of 64 dimensions took 47,300 bytes, against 136,644 for `vq8` and 512,644 for `vf32`, and cosine
search still returned the right row first. Per-column custody: with one bit flipped at 200 positions of a 20,000-row file,
`conferir` caught all 200, queries on the intact column answered right all 200 times, and no query ever returned a wrong
number as if it were right.

**Real data (INPI open trademark data, six tables, 30,935,397 rows, 7.05 GB of CSV, every value kept as its original text):** `.jsw` 1.75 GB at `--max` (**4.0×** smaller than the CSV), Parquet (zstd, DuckDB 2.0.1, types inferred) 1.23 GB. Counting the 2,366,016 in-force records: **106 ms** for `.jsw` against 176 ms for Parquet with 8 threads and 165 ms with 1 thread (median of 9 interleaved rounds). Class 35 count: 145 ms at `--max` against 125 ms (8 threads) and 188 ms (1 thread).

## jsonW vs JSON, Parquet, CSV, Arrow and Protobuf

| | **jsonW** | JSON · JSONL | CSV | Parquet | Arrow IPC | MessagePack · CBOR | Protobuf |
|---|:-:|:-:|:-:|:-:|:-:|:-:|:-:|
| Human-readable text form | ✅ | ✅ | ✅ | — | — | — | — |
| Binary row form for streaming | ✅ | — | — | — | ✅ | ✅ | ✅ |
| Columnar file that skips blocks | ✅ | — | — | ✅ | — | — | — |
| Lossless conversion between text, row and column | ✅ | — | — | — | — | — | — |
| Exact decimals (never floating point) | ✅ | — | — | ✅ | ✅ | — | — |
| Money with its currency in every value | ✅ | — | — | — | — | — | — |
| Units of measure, converted on write | ✅ | — | — | — | — | — | — |
| Typed embeddings and cosine top-k in the file | ✅ | — | — | — | — | — | — |
| Column, row and cell permissions per credential | ✅ | — | — | — | — | — | — |
| Tamper-evident custody (chained SHA-256 or BLAKE3) | ✅ | — | — | — | — | — | — |
| Partial read over HTTP Range (S3, R2, CDN) | ✅ | — | — | ✅ | ✅ | — | — |
| Every valid JSON document is valid input as is | ✅ | ✅ | — | — | — | — | — |

## Permissions inside the format

```mermaid
sequenceDiagram
    autonumber
    participant App as Application
    participant S as Server (wjsw / wjsw-cgi / SDK)
    participant F as .jsw file
    App->>S: request + signed credential (HMAC-SHA256)
    S->>S: constant-time check, expiry, nonce and sequence
    S->>F: opens only the credential's tenant blocks
    F-->>S: that tenant's rows
    S->>S: hides +pessoal / +escopo(x) columns without the scope
    S-->>App: only what this session may see
```

- **Column:** `+escopo(x)` shows only with scope `x`; `+pessoal` (personal data) only with scope `pessoal`. Hidden columns
  can't be used in filters either.
- **Row:** with an integer `tenant` or `tenant_id` column, only the credential's tenant rows are visible; other tenants'
  blocks are never opened.
- **Cell:** both together. Hidden data never leaves the server.
- **Encryption at rest:** the writer calls `jsonw_cifrar` before the first row and stores one random data key per file,
  wrapped with XChaCha20-Poly1305 by the tenant key (the key comes from `WJSW_CHAVE_ARQ` or the `wjsw-chave` credential and
  never crosses the ABI). Without the key, not even custody opens.

## SDKs

One SDK per language on the same stable interface, all checked by the same byte-for-byte test (`cd sdk && bash prova.sh`):
**Node.js/TypeScript, Python 3, Go, Rust, Java 22+, Kotlin, Swift, PHP 8, Ruby, Dart, Objective-C, C, C++17, COBOL**, plus
WebAssembly for the browser.

```python
import jsonw
with jsonw.Escritor("sales.jsw", "id:i64,product:texto,price:dinheiro") as w:   # Escritor = writer
    w.gravar({"id": 1, "product": "Coffee", "price": "12.50 USD"})            # gravar = write
with jsonw.Leitor("sales.jsw") as r:                                          # Leitor = reader
    r.indexar("product")                                                      # key index, built once
    print(r.campo(0, "price"))                                                # direct field access
    r.conferir()                                                              # verify custody
```

## Databases and the cloud

`wcon` moves data from your database into a `.jsw` and back, **round trip with no loss**, in one transaction. `wremoto`
reads a `.jsw` stored on R2, S3 or any HTTP server, downloading only the blocks a query needs.

| Database | Database → jsonW | jsonW → database |
|---|---|---|
| **PostgreSQL** | `wcon pg "<sql>" out.jsw` | `wcon pg-gravar file.jsw schema.table` |
| **MySQL · MariaDB** | `wcon mysql host:port/db "<sql>" out.jsw` | `wcon mysql-gravar file.jsw host:port/db table` |
| **SQLite** | `wcon sqlite file.db "<sql>" out.jsw` | `wcon sqlite-gravar file.jsw file.db table` |
| **Redis · Valkey** | `wcon redis host:port "pattern*" out.jsw` | `wcon redis-gravar file.jsw host:port` |
| **MongoDB** | `wcon mongo host:port/db collection '{"filter":1}' out.jsw` | `wcon mongo-gravar file.jsw host:port/db collection` |
| **JSON · JSONL** | `wjsw de-json in.jsonl out.jsw` (schema inferred) | `wjsw para-texto file.jsw --json` |
| **R2 · S3 · HTTP** | `wremoto info\|ver\|filtrar <url>` | read-only, by Range |

The schema comes from the database itself: `numeric` → exact `decimal`, `bigint` → `i64`, `timestamptz` → `tempo`,
pgvector `vector`/`halfvec` → `vf32[n]`/`vf16[n]`. Values always travel as data, never spliced into a command, and passwords
come from a file, never from the command line. Tested cell by cell against PostgreSQL 14, 16 and 18, MariaDB 11.8, SQLite,
Redis 7 and MongoDB 7.

```bash
export WJSW_R2_CRED=~/.cred/r2                         # file with key:secret (never on the command line)
wremoto filtrar r2://my-bucket/sales.jsw "preco > 100" # header, footer and only the blocks that can match
```

`wjsw-cgi` serves `.jsw` on **Apache, nginx, LiteSpeed, Caddy and IIS**, and every request goes through it, so the permission
view is always enforced. Ready-made configs in [`servidores-web/`](servidores-web/).

## Post-quantum ready

The jsonW wire runs over QUIC with TLS 1.3 and the hybrid **X25519MLKEM768** key exchange (NIST ML-KEM, FIPS 203): many
streams on one connection, with no head-of-line blocking. `wremoto` uses HTTPS over TLS 1.3 with the same hybrid key
exchange whenever the server offers it. Custody and credentials use only 256-bit hashes and HMAC, which remain secure
against quantum computers.

## Platforms and versions

macOS arm64 · Linux x86_64 and ARM64 (glibc 2.34+) · Windows x86_64 · WebAssembly. `wcon` and `wremoto` ship for macOS and
Linux (on Windows, run them under WSL). Every reader since 1.3 reads every earlier `.jsw`. A file written with per-column
custody (`WJSW_VERSAO=11`) needs a 2.1 reader; older readers refuse it with `versao do jsonW desconhecida` instead of reading
it wrong. Upgrade readers together with writers.

**What's new:** 2.1 brought per-column custody (a query checks only the columns it reads). 2.0 brought exact-value block
skipping, `vqx` vectors, maximum compression (`--max3`), encryption at rest and typed row access in the SDKs.

## FAQ

**What is jsonW?**
A data format and its toolkit. The same data lives as text (every JSON is valid jsonW-text), as a binary row for streaming
and as a columnar `.jsw` file, with no loss between them. Types, search, permissions and custody are part of the format, not
extra systems around it.

**Is jsonW a replacement for JSON?**
For storage, analytics and AI workloads, yes. On the wire you can keep JSON: every valid JSON document is valid jsonW-text,
and `wjsw para-texto file.jsw --json` gives you strict JSON back.

**jsonW or Parquet?**
Choose jsonW when the data needs business types (money, units, exact codes), semantic search, per-customer permissions or
proof that no byte changed: Parquet carries none of that by itself. On the INPI data, jsonW counted the in-force records 1.7× faster than Parquet with 8 threads; Parquet was 1.4× smaller, because it turns dates and numbers into binary types while the `.jsw` kept every value as its original text.

**How do I store embeddings for RAG without a vector database?**
Declare a vector column and search it in place: `wjsw de-texto "id:i64,texto:texto,v:vf16[768]" chunks.jsonl chunks.jsw`,
then `wjsw avaliar chunks.jsw cosseno v "<query embedding>" 5`. `vf16` halves `float32`; `vq8`, `vq4` and `vqx` go further.

**Can I read `.jsw` in the browser or in React Native?**
Yes. `import { carregar } from "@wortictecnologia/jsonw/wasm"` opens a `.jsw` from bytes: rows, search, key lookup, scoring
and custody check, with no server. Writing stays on the server.

**Is jsonW safe for multi-tenant SaaS data?**
Mark personal and restricted columns in the schema (`+pessoal`, `+escopo(x)`) and add an integer `tenant` column. A reader
with a signed credential only opens that tenant's blocks and returns hidden columns as null.

**How does jsonW handle money and decimals?**
`decimal[2]` never touches floating point, and `dinheiro` keeps the ISO 4217 currency in every value, so a sum never mixes
currencies. `0.1 + 0.2` stays `0.3`.

**Why are the schema keywords in Portuguese?**
jsonW was born in Brazil. The vocabulary is small and fixed: `texto` (text), `dinheiro` (money), `medida` (measure), `codigo`
(exact code), `tempo` (time), `dic` (dictionary text), `qualquer` (any JSON). [`AGENTS.md`](AGENTS.md) has the full table.

**Is jsonW open source?**
No. jsonW is proprietary software by Wortic, **free to use** inside your own products under the
[Sustainable Use License 2.0](LICENSE.md). The documentation, the SDKs, the TypeScript types and the binaries are yours to
use; the implementation is closed. See [License](#license).

**Who makes jsonW?**
[Wortic](https://wortic.com.br), a Brazilian technology company. Wortic runs its AI models, agent index, company data API
and network edge on jsonW.

## Cite jsonW

```bibtex
@software{jsonw,
  title   = {jsonW: a data format for the AI era},
  author  = {{Wortic}},
  year    = {2026},
  version = {2.2.0},
  url     = {https://jsonw.org}
}
```

Technical paper: [jsonw.org/paper/en](https://jsonw.org/paper/en) (text 3.0, 2026-12-09). Machine-readable metadata:
[`CITATION.cff`](CITATION.cff).

## Binaries and security

The jsonW core is closed source (see the license), so it ships as binaries. Binaries are not kept in this repository's
source tree: they ship only in published releases, with `SHA256SUMS.txt` and a provenance attestation (Sigstore) that
each package and each binary came from this repository. `./baixar-binarios.sh` checks both before installing. To check by
hand:

```bash
sha256sum -c SHA256SUMS.txt
gh attestation verify jsonw-<version>-<platform>.tar.gz -R developer-wortic/jsonw
gh attestation verify bin/linux-x86_64/wjsw -R developer-wortic/jsonw
```

## License

**[jsonW Sustainable Use License 2.0](LICENSE.md)** ([Portuguese original](LICENCA.md), which prevails): proprietary
software by WORTIC LTDA, **free to use inside your own products, on as many servers as you like**. Your files are yours.
Without a commercial license you may not offer jsonW (or a competing format service) to third parties, reimplement the
format, reverse-engineer the binaries, or use jsonW to train AI models that reproduce it. Products that ship jsonW must carry
the notice "Uses jsonW, by Wortic (jsonw.org), under the jsonW Sustainable Use License." On first run per machine, `wjsw`
sends only its version and platform; no names, paths, data or IPs are kept. Opt out with `JSONW_SEM_PING=1`.
**The library and SDKs never touch the network.**

---

<p align="center">
  <a href="https://wortic.com.br"><img alt="Wortic" src="https://wortic.com.br/site-novo/v5/assets/wortic-logo.png" height="28"></a><br/>
  <sub>jsonW is created and maintained by <a href="https://wortic.com.br">Wortic</a>.</sub>
</p>
