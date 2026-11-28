#!/usr/bin/env bash
set -euo pipefail

preview=true
preview_size=1800
require_one_page=true

usage() {
  cat >&2 <<'USAGE'
Usage: render-resume.sh [options] path/to/resume.tex

Options:
  --no-preview          Skip macOS Quick Look preview generation.
  --preview-size N      Preview width in pixels. Default: 1800.
  --allow-multipage     Do not fail when the compiler log reports multiple pages.
  -h, --help            Show this help text.
USAGE
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --no-preview)
      preview=false
      shift
      ;;
    --preview-size)
      preview_size="${2:-}"
      if [[ -z "$preview_size" ]]; then
        echo "--preview-size requires a value." >&2
        exit 2
      fi
      shift 2
      ;;
    --allow-multipage)
      require_one_page=false
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    --)
      shift
      break
      ;;
    -*)
      echo "Unknown option: $1" >&2
      usage
      exit 2
      ;;
    *)
      break
      ;;
  esac
done

if [[ $# -ne 1 ]]; then
  usage
  exit 2
fi

tex_path="$1"
if [[ ! -f "$tex_path" ]]; then
  echo "Resume source not found: $tex_path" >&2
  exit 2
fi

tex_dir="$(cd "$(dirname "$tex_path")" && pwd)"
tex_file="$(basename "$tex_path")"
base_name="${tex_file%.tex}"
pdf_path="$tex_dir/$base_name.pdf"
log_path="$tex_dir/$base_name.log"
preview_dir="$tex_dir/preview"

cd "$tex_dir"

if command -v tectonic >/dev/null 2>&1; then
  tectonic --keep-logs "$tex_file"
elif command -v latexmk >/dev/null 2>&1; then
  latexmk -pdf -interaction=nonstopmode "$tex_file"
elif command -v pdflatex >/dev/null 2>&1; then
  pdflatex -interaction=nonstopmode "$tex_file"
else
  echo "No LaTeX compiler found. Install one of: tectonic, latexmk, pdflatex." >&2
  echo "On macOS with Homebrew, the lightweight default is: brew install tectonic" >&2
  exit 1
fi

if [[ ! -f "$pdf_path" ]]; then
  echo "Expected PDF was not created: $pdf_path" >&2
  exit 1
fi

if [[ -f "$log_path" ]]; then
  page_count="$(perl -0ne 'print $1 if /Output written on .*?\((\d+) pages?[,)]/s' "$log_path")"
  if [[ -n "$page_count" ]]; then
    echo "Page count: $page_count"
    if [[ "$require_one_page" == true && -n "$page_count" && "$page_count" != "1" ]]; then
      echo "Document is $page_count pages; expected 1 page. Trim content or pass --allow-multipage." >&2
      exit 3
    fi
  fi
fi

if [[ "$preview" == true ]] && command -v qlmanage >/dev/null 2>&1; then
  mkdir -p "$preview_dir"
  qlmanage -t -s "$preview_size" -o "$preview_dir" "$pdf_path" >/dev/null 2>&1 || true
  echo "Preview directory: $preview_dir"
fi

echo "PDF: $pdf_path"
