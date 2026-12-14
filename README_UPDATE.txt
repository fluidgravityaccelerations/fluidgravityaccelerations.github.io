AGGIORNAMENTO ARTICOLI — 14 dicembre 2026

SITO
Copiare il contenuto di questo archivio nella radice del repository del sito,
mantenendo le cartelle e sostituendo i file omonimi; poi commit e push con
GitHub Desktop. Questo pacchetto non pubblica direttamente.

Contiene:
- primo post GS: nuovo colore per riferimenti, citazioni e navigazione finale;
- post Fresnel: piani z1/z2 espliciti, padding chiarito, false soluzioni,
  citazioni ordinate e tutte richiamate, fonte storica MATLAB citata;
- cinque note di programmazione concise: PyCUDA, cuFFT/Thrust, benchmark,
  ottimizzazione e FFTSHIFT; senza bibliografie, con contatore visite;
- assets/article-navigation.css: stile condiviso azzurro per riferimenti e
  riquadro del prossimo articolo;
- contatore GoatCounter condiviso e figure gia presenti, senza cambiare gli URL
  dei post o i percorsi usati per il conteggio;
- notebook Fresnel e download del repository completo aggiornati.

Il sito gia esistente fornisce styles.css, fft-series.css, immagini del logo,
pagine di navigazione e gli altri post. Il post multi-plane mantiene il suo
contenuto teorico e non e riscritto come nota di programmazione.

CODICE
Il file downloads/fft-based-algorithms.zip contiene l'intero repository v0.1.4.
Il caso Fresnel mantiene solo Python. Se si sovrascrivono i file in una copia
locale preesistente del repository del codice, eliminare anche il vecchio file:
examples/inverse-problems/gerchberg-saxton/02-fresnel/gs_fresnel.m
La sovrascrittura da ZIP non elimina automaticamente i file non piu presenti.
La fonte storica e documentata in PROVENANCE.md; nessun originale MATLAB e
ridistribuito. Per il sito non occorre eliminare alcun file.

VERIFICHE
20 controlli numerici superati. Controllati riferimenti, collegamenti, file
locali e markup dei contatori. Codice Python e celle computazionali del notebook
invariati rispetto alla versione eseguita. Verifica visiva nel browser e
funzionamento del servizio GoatCounter dal sito pubblicato non eseguiti qui.
