#!/bin/bash
# MKP Site — Helper Script
# Uso: ./mkp.sh [comando]

set -e

COMMAND="${1:-help}"

case "$COMMAND" in
  dev|start|serve)
    echo "🚀 Avvio server locale su http://localhost:8080"
    python3 -m http.server 8080
    ;;
    
  open)
    echo "📖 Apro sito nel browser"
    if [[ "$OSTYPE" == "darwin"* ]]; then
      open index.html
    elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
      xdg-open index.html
    else
      start index.html
    fi
    ;;
    
  check)
    echo "🔍 Verifica struttura progetto..."
    echo ""
    echo "File principali:"
    ls -lh index.html vercel.json README.md 2>/dev/null | awk '{print "  " $NF " (" $5 ")"}'
    echo ""
    echo "Asset logo:"
    ls -lh assets/logo/ 2>/dev/null | tail -n +2 | awk '{print "  " $NF " (" $5 ")"}'
    echo ""
    echo "Sezioni nel sito:"
    grep -c "<!-- " index.html | awk '{print "  " $1 " commenti HTML trovati"}'
    echo ""
    echo "Base64 residui (dovrebbe essere 0):"
    grep -c "data:image/png;base64" index.html 2>/dev/null || echo "  0"
    echo ""
    echo "✅ Check completato"
    ;;
    
  deploy)
    echo "🚢 Deploy su Vercel..."
    if ! command -v vercel &> /dev/null; then
      echo "⚠️  Vercel CLI non installato."
      echo "Installalo con: npm install -g vercel"
      exit 1
    fi
    vercel --prod
    ;;
    
  git-init)
    echo "📦 Inizializzazione Git..."
    git init
    git add .
    git commit -m "initial commit: MKP franquias site"
    git branch -M main
    echo ""
    echo "✅ Git inizializzato"
    echo "Ora aggiungi il remote: git remote add origin https://github.com/USERNAME/markadapaz-site.git"
    echo "E pusha: git push -u origin main"
    ;;
    
  find)
    if [ -z "$2" ]; then
      echo "Uso: ./mkp.sh find 'testo da cercare'"
      exit 1
    fi
    echo "🔍 Cerco '$2' in index.html:"
    grep -n "$2" index.html || echo "  (nessun risultato)"
    ;;
    
  replace)
    if [ -z "$2" ] || [ -z "$3" ]; then
      echo "Uso: ./mkp.sh replace 'vecchio' 'nuovo'"
      exit 1
    fi
    echo "🔄 Sostituisco '$2' → '$3'"
    if [[ "$OSTYPE" == "darwin"* ]]; then
      sed -i '' "s|$2|$3|g" index.html
    else
      sed -i "s|$2|$3|g" index.html
    fi
    echo "✅ Fatto. Verifica il risultato."
    ;;
    
  help|*)
    cat << 'EOF'
🦅 MKP Site Helper

Comandi disponibili:
  ./mkp.sh dev              Avvia server locale (http://localhost:8080)
  ./mkp.sh open             Apri sito nel browser
  ./mkp.sh check            Verifica struttura e integrità progetto
  ./mkp.sh deploy           Deploy produzione su Vercel
  ./mkp.sh git-init         Inizializza repository Git
  ./mkp.sh find 'testo'     Cerca testo in index.html
  ./mkp.sh replace 'a' 'b'  Sostituisce testo
  ./mkp.sh help             Mostra questa guida

Esempi:
  ./mkp.sh dev                              # avvia dev server
  ./mkp.sh find "Vista uma missão"          # trova il titolo hero
  ./mkp.sh replace "+36 lojas" "+40 lojas"  # aggiorna numero lojas

EOF
    ;;
esac
