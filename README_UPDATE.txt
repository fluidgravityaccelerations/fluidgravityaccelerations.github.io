AGGIORNAMENTO POST, NOTEBOOK E CONTATORI — 15 dicembre 2026

SITO
Copiare il contenuto dell'archivio nella radice del repository del sito,
mantenendo le cartelle e sostituendo i file omonimi; poi commit e push.
Il pacchetto contiene gli otto post, Articles e indice FFT aggiornati, i nuovi
notebook CUDA e benchmark, notebook multi-plane, figure e download del codice.
Il sito esistente fornisce styles.css, fft-series.css, logo e pagine generali.

MODIFICHE
- Fresnel: attribuzione a Misell e riferimento del 1973; frasi richieste eliminate.
- PyCUDA: GPU arrays and projection kernels, with direct cuFFT calls through ctypes (no scikit-cuda dependency).
- CUDA: spiegazione RAII e notebook autonomo scaricabile con sorgenti incorporati.
- Benchmark: notebook autonomo CPU e confronto facoltativo di output GPU.
- Ottimizzazione: nuovo titolo e analisi concreta di temporanei/accessi in memoria.
- Multi-plane: introduzione, teoria e implementazione riscritte passo per passo.
- software-use.html e USAGE.md: avviso educativo, distinto dalla licenza.
- PRODUCT_PLAN.md nel codice: proposta per un futuro prodotto installabile.

CONTATORI — VERIFICA REALE ANCORA NECESSARIA
Registrazione visite e visualizzazione del numero sono ora indipendenti.
La registrazione usa lo script standard GoatCounter. Il numero e letto dal
JSON pubblico; un badge SVG ufficiale resta disponibile come alternativa.
Non viene mai inventato uno zero in caso di errore.
I nuovi nomi post-visits-v3.js/css evitano di riutilizzare i vecchi file in cache.
Tutti gli otto post includono un solo tracker e un percorso esplicito.
La modifica del renderer non cambia i percorsi o i conteggi gia raccolti.

Aprire dopo la pubblicazione:
visit-counter-check.html?path=%2Fgerchberg-saxton-phase-retrieval.html
La pagina mostra risposta/errore, percorso esatto e link diretti al contatore.
Il servizio puo mantenere i numeri in cache fino a quattro ore.
Il problema reale non e ancora diagnosticato: da qui l'accesso al sito live era
bloccato. I test locali non dimostrano che l'endpoint remoto funzioni.

CODICE
Il download contiene il repository completo v0.1.5. I codici didattici restano
indipendenti. Il prodotto proposto non e stato pubblicato su PyPI e non viene
aggiunta una pagina Products vuota. Nessuna licenza e assegnata con questo avviso.
Se si sovrascrive una copia precedente alla v0.1.4, eliminare anche il vecchio
examples/inverse-problems/gerchberg-saxton/02-fresnel/gs_fresnel.m.

VERIFICHE
20 controlli numerici e 6 test JS simulati superati. Notebook benchmark eseguito.
Notebook CUDA: preparazione verificata, compilazione ed esecuzione GPU saltate
esplicitamente per assenza del dispositivo/compilatore. Non si dichiara risolto
il guasto remoto del contatore prima della verifica sul sito pubblicato.
