STYLE BY FRANCESCO — VERSIONE 0.2 (SUPABASE COLLEGATO)

COSA CONTIENE
- index.html: applicazione web già configurata con Project URL e Publishable key Supabase.
- manifest.webmanifest + sw.js + icon.svg: installazione come PWA.
- supabase_setup.sql: schema database e policy RLS/storage già eseguiti nel progetto.

PUBBLICAZIONE GRATUITA
1. Apri https://github.com/ e crea un account gratuito, se non ne hai già uno.
2. Crea un repository pubblico chiamato style-by-francesco.
3. Carica nella cartella principale questi quattro file: index.html, manifest.webmanifest, sw.js, icon.svg.
4. Apri Settings > Pages. In Build and deployment scegli Deploy from a branch, branch main e cartella /(root), poi Save.
5. Attendi che GitHub Pages pubblichi il sito. L'indirizzo sarà simile a https://TUONOME.github.io/style-by-francesco/ .
6. In Supabase apri Authentication > URL Configuration. Imposta Site URL sull'indirizzo pubblicato e aggiungi lo stesso indirizzo a Redirect URLs.
7. Apri il sito in Safari su iPhone/iPad, premi Condividi > Aggiungi alla schermata Home.

AUTENTICAZIONE
La registrazione usa email e password tramite Supabase Auth. Se la conferma email è attiva, dopo la registrazione apri il messaggio ricevuto e conferma l'indirizzo prima di accedere. Per i test puoi controllare Authentication > Providers > Email nel pannello Supabase.

SICUREZZA E LIMITI
- Nel sito è inserita soltanto la Publishable key, progettata per essere usata nel client. Non inserire mai una secret/service_role key.
- Le tabelle hanno Row Level Security e policy per isolare i dati per utente.
- Il bucket wardrobe è pubblico nella prima versione: chi conosce l'URL di una foto potrebbe vederla. Evita immagini sensibili.
- Il generatore outfit attuale usa regole locali basate su categoria, colore e stile; non è ancora una chat AI generativa.
- I piani gratuiti hanno limiti e condizioni che possono cambiare.
