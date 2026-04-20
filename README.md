# 🦅 Marka da Paz — Site Franquias

Sito ufficiale rifatto per la **vendita di franquias MKP** — landing page focalizzata sulla conversione di aspiranti franqueados.

**Stack:** HTML5 · CSS3 · Vanilla JS · No framework · No build step
**Deploy target:** Vercel (static hosting)
**Performance target:** Lighthouse 95+ in tutte le metriche

---

## 📁 Struttura progetto

```
markadapaz-site/
├── index.html                    ← entry point principale (96 KB)
├── vercel.json                   ← config Vercel (redirects, headers, cache)
├── README.md                     ← questo file
├── CLAUDE-CODE-GUIDE.md          ← istruzioni per modifiche rapide
└── assets/
    ├── logo/
    │   ├── mkp-logo-premium.png  ← logo ufficiale aquila dorata (900×900)
    │   ├── mkp-logo-dark.png     ← variante nera per sfondi light
    │   ├── favicon.png           ← favicon 512×512
    │   └── og-preview.png        ← Open Graph share image 1200×630
    ├── images/                    ← foto custom (vuoto — caricare se serve)
    ├── video/                     ← video scroll animation (Step 3 skippato)
    └── frames/                    ← frame estratti dal video (se scroll anim)
```

---

## 🚀 Quick Start

### Sviluppo locale

```bash
# Avvia server locale (da dentro la cartella del progetto)
python3 -m http.server 8080

# Apri nel browser
open http://localhost:8080
```

### Deploy Vercel (via CLI)

```bash
# Install Vercel CLI (una volta sola)
npm install -g vercel

# Login
vercel login

# Deploy
vercel --prod
```

### Deploy Vercel (via GitHub)

```bash
# 1. Crea repo GitHub
git init
git add .
git commit -m "first commit"
git branch -M main
git remote add origin https://github.com/USERNAME/markadapaz-site.git
git push -u origin main

# 2. Vai su https://vercel.com/new
# 3. Import repo → Deploy (zero config needed)
```

---

## 🎨 Design System

### Palette colori (CSS variables)

```css
--bg:      #0A0A0A   /* nero profondo base */
--bg-alt:  #141414   /* nero elevato card */
--gold:    #D4A017   /* dorato heritage */
--gold-soft: #E8C063 /* dorato chiaro hover */
--ink:     #FAF7F0   /* bianco caldo testi */
--mission: #C0392B   /* rosso urgency (raro) */
```

### Typography

- **Display:** Fraunces (serif italic — sacralità editoriale)
- **Body:** Inter (sans-serif clean)
- Load via Google Fonts CDN

### Sistema Icone

- **Set:** Solar Icons (linear variant)
- **Load:** Iconify CDN `https://code.iconify.design/3/3.1.1/iconify.min.js`
- **Size:** 24-32px per sezioni · 36-42px per card

---

## 📊 Sezioni del sito (26 totali)

1. Loader (logo pulse + progress bar dorata)
2. Navbar sticky (scroll-to-pill transform)
3. Hero "Vista uma missão. Leve Jesus para sua cidade."
4. Scroll Animation placeholder (da riempire in Step 3 futuro)
5. Manifesto 1990 (foto reale Pastor Itamar)
6. Como nos tornamos (foto reale + 4 highlights)
7. Timeline 1990→2026 (6 tappe alternate)
8. Statement "Você sente o chamado?"
9. Numeros MKP (+36 · 34 anos · +200k · 149k)
10. Modelos franquia (Loja · Contêiner · Online)
11. Jornada 5 etapas (Candidatura → Inauguração)
12. Economics (R$60k · R$15k · 25-29% · 12-18 meses)
13. **Calculator ROI interattivo**
14. Diferenciais (Zero Royalties · Território · Suporte · Produto)
15. Mercado statement (185 milhões de cristãos)
16. Testimonianze 3 card
17. Press (Instagram · YouTube · Band Goiás · Gospel+ · Jovem Pan)
18. Projetos Sociais (+1,5M pessoas)
19. **Video embed YouTube**
20. Coleções (4 card con foto prodotti reali)
21. Form Candidatura multi-field
22. FAQ accordion (6 domande)
23. Parcerias (4 card ecossistema)
24. CTA Finale (logo dorato pulsante)
25. Footer (logo + links + social)
26. **Sticky Urgency Banner** (appare dopo 1.5× viewport scroll)

---

## 🧮 Feature tecniche rilevanti

### Calculator ROI
Calcolo real-time: `lucro = faturamento × margem% × mesi`
ROI months basato su investimento modello stimato:
- Online: R$ 30.000
- Contêiner: R$ 80.000
- Loja Física: R$ 150.000

### Video Lazy Load
Il video è un placeholder statico fino al click → poi carica iframe YouTube.
Per sostituire il video: modificare in `index.html` la funzione `playVideo()`.

### Form Candidatura
Action: `onsubmit` → `event.preventDefault()` + alert success.
**Per connettere a un backend reale:**
- Formspree: `action="https://formspree.io/f/YOUR_ID"`
- HubSpot: integrare form HubSpot embed
- Webhook custom: POST a endpoint proprio

### Animazioni
- `IntersectionObserver` per fade up on scroll
- `requestAnimationFrame` per starscape canvas
- `@media (prefers-reduced-motion)` rispettato

---

## 🔗 Link esterni gestiti dal sito

- Shopify ecommerce: `https://markadapazoficial.com.br/`
- WhatsApp: `https://wa.link/0n5qa4`
- Instagram: `https://www.instagram.com/markadapaz/`
- Facebook: `https://www.facebook.com/markadapaz`
- YouTube: `https://www.youtube.com/MARKADAPAZ`
- TikTok: `https://www.tiktok.com/@markadapazoficial`
- Pinterest: `https://br.pinterest.com/markadapazoficial/`

---

## 📝 Cose da completare prima del deploy

- [ ] Sostituire `[Nome Franqueado]` + `[CIDADE — UF]` con testemunhos reali
- [ ] Connettere form candidatura a Formspree/HubSpot
- [ ] Sostituire URL YouTube placeholder (`dQw4w9WgXcQ`) con video ufficiale MKP
- [ ] Verificare disponibilità territori reali nella mappa (pin dorati/rossi)
- [ ] Aggiungere Google Analytics / Meta Pixel se necessario
- [ ] Test su Safari iOS + Chrome Android
- [ ] Lighthouse audit (target 95+)

---

## 📞 Contatti

**Marka da Paz**
- Email: markadapaz.sac@gmail.com
- WhatsApp Franquia: https://wa.link/0n5qa4
- Sede: Abadia de Goiás, GO — CNPJ: 53.141.987/0001-20

**Sviluppato con:** Claude 4.7 · Website Builder SOP workflow
