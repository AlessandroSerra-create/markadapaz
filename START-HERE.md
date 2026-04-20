# 🦅 START HERE — Marka da Paz Site Franquias

Benvenuto! Questo è il tuo sito MKP Franquias pronto per deploy.

---

## ⚡ Quick start (30 secondi)

```bash
# 1. Entra nella cartella del progetto
cd markadapaz-site

# 2. Rendi eseguibile lo script helper
chmod +x mkp.sh

# 3. Avvia il sito in locale
./mkp.sh dev
```

Poi apri http://localhost:8080 → vedi il sito funzionante.

---

## 📚 Documenti importanti

| File | Cosa contiene |
|---|---|
| **`index.html`** | Il sito completo (96 KB, 26 sezioni, CSS+JS embedded) |
| **`vercel.json`** | Config deploy Vercel (redirects, headers, cache) |
| **`README.md`** | Documentazione tecnica completa |
| **`CLAUDE-CODE-GUIDE.md`** | Guida dettagliata per tutte le modifiche |
| **`mkp.sh`** | Script helper con comandi frequenti |
| **`assets/logo/`** | Logo MKP premium + favicon + OG image |

---

## 🎯 Cosa fare adesso (in ordine)

### Step 1 — Testa il sito in locale

```bash
./mkp.sh dev
```

Apri http://localhost:8080 e verifica:
- Scroll dall'alto al basso → tutto funziona?
- Calcolatore ROI → muovi i slider, i numeri cambiano?
- Form candidatura → submit mostra alert?
- FAQ → click espande l'accordion?
- Mobile → ridimensiona finestra, responsive OK?

### Step 2 — Piccole modifiche iniziali

I placeholder da sostituire prima del deploy:

```bash
# Cerca i placeholder
./mkp.sh find "[Nome Franqueado]"
./mkp.sh find "[CIDADE"
./mkp.sh find "dQw4w9WgXcQ"
```

Poi apri `index.html` nel tuo editor e sostituiscili:

```bash
code index.html  # VS Code
# o
vim index.html
# o
nano index.html
```

**Placeholder principali:**
- `[Nome Franqueado]` × 3 → nomi reali
- `[CIDADE — UF]` × 3 → città reali
- `dQw4w9WgXcQ` → YouTube ID del video MKP ufficiale
- Form `onsubmit="..."` → URL Formspree/HubSpot per ricevere le candidature

### Step 3 — Deploy

```bash
# Metodo 1: Vercel CLI (più veloce)
npm install -g vercel    # una volta sola
vercel login             # autenticazione
./mkp.sh deploy          # deploy produzione

# Metodo 2: GitHub + Vercel Dashboard
./mkp.sh git-init
# Poi crea repo GitHub e pusha
# Poi vai su vercel.com/new → import repo
```

Il sito sarà live su `https://markadapaz-franquias.vercel.app` (o simile).

### Step 4 — Dominio custom

Dopo il deploy, aggiungi su Vercel:
`franquias.markadapazoficial.com.br`

(Vedi `CLAUDE-CODE-GUIDE.md` sezione "Aggiungere dominio custom" per dettagli DNS.)

---

## 🛠️ Comandi rapidi

```bash
./mkp.sh dev            # Avvia server locale
./mkp.sh check          # Verifica integrità progetto
./mkp.sh deploy         # Deploy Vercel
./mkp.sh find "testo"   # Cerca testo nel sito
./mkp.sh replace "a" "b" # Sostituisci testo
./mkp.sh help           # Lista tutti i comandi
```

---

## 📞 Se qualcosa non funziona

Leggi `CLAUDE-CODE-GUIDE.md` sezione **"🔍 Troubleshooting"**.

Problemi comuni:
- Logo non appare → controlla che `assets/logo/` contenga i 4 PNG
- Foto Shopify non caricano → serve connessione internet (caricano dal CDN MKP)
- Favicon non aggiornato → hard reload (Cmd+Shift+R / Ctrl+Shift+R)

---

## 🎉 Happy deploying!

**Marka da Paz** — Vestindo o Brasil com a palavra de Deus desde 1990. 🦅✨
