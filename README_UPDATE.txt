SEMPLIFICAZIONE DIDATTICA E PRODOTTO — 16 dicembre 2026

SITO
Copiare il contenuto nella radice del repository del sito mantenendo le cartelle,
poi commit e push. Gli otto articoli offrono un unico notebook come download
principale. Le istruzioni ora usano celle e parametri del notebook, senza percorsi
verso vecchi script. Le quattro modifiche al primo post sono applicate; le figure
sono rigenerate dai notebook stessi. I contatori e la loro diagnostica sono
conservati; questo aggiornamento non certifica risolto il problema remoto.

La pagina products.html contiene la prima versione installabile locale di FFT
Phase Lab e i download della wheel e del sorgente. La voce Products compare nella
navigazione delle pagine consegnate. Per aggiungerla anche ad altre pagine del sito
non comprese nel pacchetto, aggiungere al loro menu lo stesso link products.html.
Non sono state modificate pagine generali non incluse (Home, Documents, etc.).

REPOSITORY DIDATTICO
Il download downloads/fft-based-algorithms.zip contiene soltanto README.md,
USAGE.md e otto notebook nella cartella notebooks/gerchberg-saxton.
Sono gli stessi file scaricabili dagli articoli: nessuna seconda implementazione.
Per sostituire la vecchia struttura, seguire la sezione di migrazione nel README:
la sovrascrittura di uno ZIP non elimina vecchie cartelle. Conservare un backup
fuori dal repository prima di sostituirne il contenuto visibile.
La distribuzione completa v0.1.5 rimane nell'archivio della consegna precedente.

PRODOTTO
Download sorgente: downloads/FFT_Phase_Lab_0_1_0_source.zip
Download wheel: downloads/fluidgravity_phase_lab-0.1.0-py3-none-any.whl
Dopo il download della wheel:
python -m pip install fluidgravity_phase_lab-0.1.0-py3-none-any.whl
phase-lab demo --backend numpy
phase-lab compare --backends all

Il prodotto e separato dai notebook e non e necessario per eseguirli.
La prima versione implementa il modello Fourier. Le opzioni PyCUDA e CUDA/Thrust
sono incluse come percorsi opzionali da validare su GPU. NumPy e verificato.
Il pacchetto non e pubblicato su PyPI e non viene assegnata una nuova licenza.
