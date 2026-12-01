#!/bin/sh
# Uso: sh _strumenti/scadi.sh slug [slug...]
# Sostituisce la bozza con un rinvio alla pagina /bozza-scaduta/ (testi e foto eliminati).
for s in "$@"; do
  [ -d "$s" ] || { echo "manca $s"; continue; }
  rm -rf "$s"; mkdir "$s"
  printf '<!DOCTYPE html><html lang="it"><head><meta charset="utf-8"><meta name="robots" content="noindex, nofollow"><title>Bozza eliminata</title><meta http-equiv="refresh" content="0;url=/bozza-scaduta/?s=%s"><link rel="canonical" href="https://neoverso.it/bozza-scaduta/"></head><body><a href="/bozza-scaduta/?s=%s">Questa bozza è stata eliminata</a></body></html>\n' "$s" "$s" > "$s/index.html"
  echo "eliminata $s"
done
