#!/usr/bin/env bash
set -euo pipefail

PROJ_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ECO_ROOT="$(cd "$PROJ_ROOT/.." && pwd)"
READER_SH="$ECO_ROOT/_0_INFRA/COMPONENTES_COMPARTILHADOS/markdown_reader/docs_launcher.sh"
[ -f "$READER_SH" ] || READER_SH="$ECO_ROOT/COMPONENTES_COMPARTILHADOS/markdown_reader/docs_launcher.sh"
PORT=8091
cd "$PROJ_ROOT"

open_docs() {
    local launcher="$READER_SH"
    [ -f "$launcher" ] && bash "$launcher" --root "$PROJ_ROOT" --ecosystem "$ECO_ROOT"
}

audit_site() {
    local rc=0
    for f in index.html contact.html privacy.html terms.html sitemap.xml pt/index.html; do
        if [ -f "$PROJ_ROOT/$f" ]; then echo "[OK] $f"; else echo "[ERRO] $f ausente"; rc=1; fi
    done
    local launcher="$READER_SH"
    [ -f "$launcher" ] && bash "$launcher" --root "$PROJ_ROOT" --check-links || true
    return $rc
}

case "${1:-}" in
    --help|-h)
        echo "Uso: ./EXECUTAR.sh [--start | --audit | --docs | --diag]"
        exit 0 ;;
    --start) exec python3 -m http.server "$PORT" --directory "$PROJ_ROOT" ;;
    --audit) audit_site; exit $? ;;
    --docs) open_docs; exit $? ;;
    --diag) python3 --version ;;
esac

while true; do
    echo "============================================================"
    echo "  ASM SUITE PLAYER SITE - CENTRAL (LINUX)"
    echo "============================================================"
    echo "  [1] Servidor :$PORT   [2] Auditar HTML/Docs   [3] Documentacao"
    echo "  [4] Diagnostico       [0] Sair"
    read -rp "Opcao: " op || exit 0
    case "$op" in
        0) exit 0 ;;
        1) python3 -m http.server "$PORT" --directory "$PROJ_ROOT" || true ;;
        2) audit_site || true ;;
        3) open_docs || true ;;
        4) python3 --version || true ;;
    esac
done
