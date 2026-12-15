#!/usr/bin/env bash
# Baixa os binários do jsonW da versão publicada no GitHub para bin/<plataforma>/, confere o SHA256 de cada pacote
# e, se o gh estiver instalado, o atestado de procedência (Sigstore) de que o pacote saiu deste repositório.
# Uso: ./baixar-binarios.sh [plataforma ...]    (padrão: a desta máquina; "todas" baixa as quatro)
# Plataformas: linux-x86_64 linux-arm64 macos-arm64 windows-x86_64. Versão: arquivo VERSAO (ou JSONW_VERSAO).
set -euo pipefail
RAIZ=$(cd "$(dirname "$0")" && pwd)
REPO=developer-wortic/jsonw
V=${JSONW_VERSAO:-$(tr -d ' \r\n' < "$RAIZ/VERSAO")}
BASE="https://github.com/$REPO/releases/download/v$V"

daqui() {
  case "$(uname -sm)" in
    "Darwin arm64") echo macos-arm64 ;;
    "Linux x86_64") echo linux-x86_64 ;;
    "Linux aarch64"|"Linux arm64") echo linux-arm64 ;;
    MINGW*|MSYS*|CYGWIN*) echo windows-x86_64 ;;
    *) echo "plataforma sem binário: $(uname -sm)" >&2; exit 1 ;;
  esac
}
PLATS=("$@"); [ ${#PLATS[@]} -eq 0 ] && PLATS=("$(daqui)")
[ "${PLATS[0]}" = todas ] && PLATS=(linux-x86_64 linux-arm64 macos-arm64 windows-x86_64)

TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
baixar() { curl -fsSL --retry 5 --retry-delay 3 -o "$TMP/$1" "$BASE/$1"; }
baixar SHA256SUMS.txt
if command -v sha256sum >/dev/null; then SHA="sha256sum"; else SHA="shasum -a 256"; fi

for P in "${PLATS[@]}"; do
  A="jsonw-$V-$P.tar.gz"
  baixar "$A"
  ESP=$(awk -v a="$A" '$2==a{print $1}' "$TMP/SHA256SUMS.txt")
  [ -n "$ESP" ] || { echo "$A não está no SHA256SUMS.txt" >&2; exit 1; }
  TEM=$($SHA "$TMP/$A" | awk '{print $1}')
  [ "$ESP" = "$TEM" ] || { echo "SHA256 não confere em $A (esperado $ESP, veio $TEM)" >&2; exit 1; }
  if command -v gh >/dev/null && [ "${JSONW_SEM_ATESTADO:-}" != 1 ]; then
    gh attestation verify "$TMP/$A" -R "$REPO" >/dev/null || { echo "atestado não confere em $A" >&2; exit 1; }
    echo "$A: SHA256 e atestado conferidos"
  else
    echo "$A: SHA256 conferido (instale o gh para conferir também o atestado)"
  fi
  mkdir -p "$RAIZ/bin"; rm -rf "$RAIZ/bin/$P"
  tar xzf "$TMP/$A" -C "$RAIZ/bin"
done
