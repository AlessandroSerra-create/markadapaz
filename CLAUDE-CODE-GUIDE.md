# 🖥️ MKP Site — Guida Terminale Completa

Guida operativa per **modificare e deployare** il sito `markadapaz-site` dal tuo terminale.

---

## 📦 1. Setup iniziale (prima volta)

### Scarica ed estrai il progetto

```bash
# Vai in una cartella dove vuoi il progetto (es. Desktop)
cd ~/Desktop

# Estrai lo zip che ti ho fornito
unzip markadapaz-site.zip
cd markadapaz-site

# Verifica contenuto
ls -la
```

Dovresti vedere:
```
index.html
vercel.json
README.md
CLAUDE-CODE-GUIDE.md
assets/
```

---

## 🚀 2. Aprire il sito in locale

### Opzione A — Apertura diretta (veloce)

```bash
# macOS
open index.html

# Linux
xdg-open index.html

# Windows
start index.html
```

### Opzione B — Server locale (consigliato)

Alcuni browser bloccano feature su `file://`. Con un server vedi il sito come sarà in produzione.

```bash
# Python 3 (preinstallato su macOS/Linux)
python3 -m http.server 8080

# Apri: http://localhost:8080
```

Premi `Ctrl+C` per fermare il server.

### Opzione C — Live server con reload automatico

```bash
# Installa live-server (una volta sola)
npm install -g live-server

# Avvia (reload automatico ad ogni modifica)
live-server --port=8080

# Apre il browser automaticamente
```

---

## ✏️ 3. Modifiche rapide via terminale

Il sito è **un singolo file HTML** (`index.html`) con CSS e JS embedded. Questo è voluto — permette modifiche veloci senza build step.

### 3.1. Trovare una sezione da modificare

```bash
# Cerca una frase/parola nel file
grep -n "Vista uma missão" index.html

# Cerca l'inizio di una sezione
grep -n "<!-- HERO" index.html
grep -n "<!-- CALCULATOR" index.html
grep -n "<!-- MAPA" index.html
```

Output esempio:
```
452:<!-- HERO -->
720:<!-- MAPA TERRITORI -->
```

### 3.2. Modifica rapida con sed (tecniche veloci)

```bash
# Sostituire un testo (macOS — nota il .bak)
sed -i '' 's/VECCHIO TESTO/NUOVO TESTO/g' index.html

# Linux
sed -i 's/VECCHIO TESTO/NUOVO TESTO/g' index.html

# Esempio reale — cambia il numero di lojas da "+36" a "+40"
sed -i '' 's/+36 lojas no mundo/+40 lojas no mundo/g' index.html
```

### 3.3. Apri nel tuo editor preferito

```bash
# VS Code
code index.html

# Sublime
subl index.html

# Vim / Nano
vim index.html
nano index.html
```

---

## 🎨 4. Modifiche più comuni (cheat sheet)

### Cambiare un numero MKP (Sezione Números)

Cerca: `data-target="36"` o `>+36<`
Cambia il valore nel DOM nella sezione `<!-- NUMEROS MKP -->`.

### Cambiare colori del sito

Cerca nel CSS `:root` (inizio file):
```css
--gold: #D4A017;     /* colore dorato principale */
--bg:   #0A0A0A;     /* nero background */
--ink:  #FAF7F0;     /* bianco caldo testi */
```

### Sostituire il video YouTube

Cerca: `playVideo(el)` in JS.
Sostituisci `dQw4w9WgXcQ` con l'ID video YouTube ufficiale MKP.

```javascript
// Esempio: se il video è https://www.youtube.com/watch?v=ABC123XYZ
// sostituisci dQw4w9WgXcQ con ABC123XYZ
```

### Connettere il form candidatura (Formspree)

1. Vai su https://formspree.io → crea account gratuito
2. Crea nuovo form → copia l'ID (es. `xrgjpqkv`)
3. Cerca nel file: `<form class="form-card"`
4. Sostituisci:

```html
<!-- PRIMA -->
<form class="form-card" onsubmit="event.preventDefault(); alert(...)">

<!-- DOPO -->
<form class="form-card" action="https://formspree.io/f/xrgjpqkv" method="POST">
```

### Sostituire foto con quelle tue

Metti le foto in `assets/images/` e riferiscile:

```html
<!-- PRIMA (CDN Shopify) -->
<img src="https://cdn.shopify.com/s/files/1/0927/8249/4067/files/mkp_11.jpg" alt="...">

<!-- DOPO (foto tua locale) -->
<img src="assets/images/pastor-itamar.jpg" alt="...">
```

### Cambiare numero territori disponibili (urgency banner)

Cerca: `3 territórios`
Sostituisci con il numero reale.

### Cambiare testemunhos

Cerca: `[Nome Franqueado]` e `[CIDADE — UF]`
Sostituisci con nomi reali.

---

## 🧪 5. Testare prima del deploy

```bash
# 5.1. Apri in locale
python3 -m http.server 8080
# Vai su http://localhost:8080 e testa tutte le sezioni

# 5.2. Controlla la console del browser (Cmd+Opt+J su Chrome)
# Non devono esserci errori 404 o rossi

# 5.3. Test mobile (Chrome DevTools → Cmd+Shift+M)
# Verifica responsive a 375px e 768px

# 5.4. Lighthouse audit (Chrome DevTools → Lighthouse tab)
# Target: tutti i punteggi > 90
```

---

## 🚢 6. Deploy su Vercel

### Opzione A — Vercel CLI (più veloce)

```bash
# 6A.1. Installa Vercel CLI (una volta sola)
npm install -g vercel

# 6A.2. Login (apre browser per autenticazione)
vercel login

# 6A.3. Deploy preview (staging)
cd markadapaz-site
vercel

# Rispondi alle domande:
# Set up and deploy? → Y
# Which scope? → seleziona il tuo account
# Link to existing project? → N
# What's your project's name? → markadapaz-franquias
# In which directory is your code? → ./ (Invio)

# → Ti dà un URL tipo: https://markadapaz-franquias-abc123.vercel.app

# 6A.4. Deploy produzione
vercel --prod

# → URL produzione: https://markadapaz-franquias.vercel.app
```

### Opzione B — GitHub + Vercel Dashboard

```bash
# 6B.1. Crea repo GitHub (dal web) poi:
cd markadapaz-site
git init
git add .
git commit -m "initial commit: MKP franquias site"
git branch -M main
git remote add origin https://github.com/TUO-USERNAME/markadapaz-site.git
git push -u origin main

# 6B.2. Vai su https://vercel.com/new
# 6B.3. Import repo GitHub → Deploy (zero config)
# 6B.4. Ogni push su main = deploy automatico
```

### Aggiungere dominio custom

Dopo il deploy:

1. Vai su Vercel Dashboard → Project → Settings → Domains
2. Aggiungi `franquias.markadapazoficial.com.br` (o dominio scelto)
3. Configura DNS nel tuo provider (Registro.br o altro):
   ```
   Tipo: CNAME
   Nome: franquias
   Valore: cname.vercel-dns.com
   ```
4. Aspetta propagazione DNS (5-60 min)
5. Vercel attiva HTTPS automatico (Let's Encrypt)

---

## 🔄 7. Workflow modifiche in produzione

```bash
# 7.1. Modifica index.html
code index.html  # o il tuo editor

# 7.2. Testa in locale
python3 -m http.server 8080

# 7.3. Commit e push
git add .
git commit -m "update: [descrizione modifica]"
git push

# → Vercel deploya automaticamente in 30 secondi
```

---

## 🔍 8. Troubleshooting

### Il logo non appare

```bash
# Verifica che i file esistano
ls -la assets/logo/
# Devono esserci: mkp-logo-premium.png, favicon.png, mkp-logo-dark.png, og-preview.png
```

### Le foto prodotti non si vedono

Le foto dei prodotti sono linkate dal CDN Shopify ufficiale MKP.
Se MKP cambia le URL, serve aggiornare `index.html`.
Cerca: `markadapazoficial.com.br/cdn/shop/files/`

### Il favicon non si aggiorna nel browser

Cache del browser. Fai hard reload: `Cmd+Shift+R` (Mac) / `Ctrl+Shift+R` (Win/Linux).

### Iconify non carica le icone

Verifica connessione internet. Iconify carica da CDN:
`https://code.iconify.design/3/3.1.1/iconify.min.js`

Se vuoi hostarlo localmente:
```bash
curl -o assets/iconify.min.js https://code.iconify.design/3/3.1.1/iconify.min.js
# Poi in index.html:
# <script src="assets/iconify.min.js"></script>
```

### Errore CORS aprendo `file://`

Normale. Usa sempre `python3 -m http.server` o Vercel per testare.

---

## 📞 9. Comandi essenziali pronti

```bash
# Apri progetto
cd ~/Desktop/markadapaz-site

# Avvia server locale
python3 -m http.server 8080

# Modifica sito
code index.html

# Deploy veloce Vercel
vercel --prod

# Check file size index.html
ls -lh index.html

# Count sezioni nel sito
grep -c "<!-- " index.html

# Verifica nessun base64 nel sito production
grep -c "data:image/png;base64" index.html
# deve stampare: 0
```

---

## 🎯 10. Prossimi step consigliati (priorità)

1. **Connetti form a Formspree** → form candidatura funzionante
2. **Sostituisci video placeholder** → YouTube ufficiale MKP
3. **Aggiungi Google Analytics 4** → tracking conversioni
4. **Aggiungi Meta Pixel** → retargeting ads Facebook/Instagram
5. **Deploy Vercel** → sito live online
6. **Configura dominio custom** → `franquias.markadapazoficial.com.br`
7. **Test Lighthouse** → target 95+ tutte le metriche
8. **Sostituisci testemunhos placeholder** → nomi reali franqueados
9. **Verifica territori mappa** → pins con dati reali dal team MKP

---

**Buon lavoro! 🦅✨**

Per domande o nuove iterazioni sul sito, torna in chat Claude e riprendiamo da dove abbiamo lasciato.
