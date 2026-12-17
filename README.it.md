# quarto-hyndman-cv

[English](README.md) | **Italiano**

Un template Quarto che porta in **Typst** l'aspetto del [CV di Rob J Hyndman](https://github.com/robjhyndman/CV): non servono LaTeX né R.

![Le prime pagine del CV completo](images/preview-it.png)

## Funzioni

- **Riquadro in testa**, titoli senza grazie, date in una colonna a sinistra
- **Pubblicazioni numerate**, con i link ai DOI
- Il **colore** dei titoli è un'opzione
- Voci in file **YAML**, pubblicazioni in **BibTeX**: il CV si aggiorna quando cambiano i dati
- Versione **completa** e versione **breve** dallo stesso sorgente
- Gli stessi dati in **più lingue**, con un file di traduzioni
- Caratteri inclusi

## Installazione

Per creare un nuovo CV dal template:

```bash
quarto use template domenicovistocco/quarto-hyndman-cv
```

oppure, per aggiungere il formato a un progetto esistente:

```bash
quarto add domenicovistocco/quarto-hyndman-cv
```

Serve Quarto 1.9 o successivo.

## Uso

Sostituisci i dati di Ada Linwood, che non esiste, con i tuoi: i file in `data/`, `publications.bib` e l'intestazione del file `.qmd`. Poi:

```bash
quarto render template-it.qmd                                     # versione completa
quarto render template-it.qmd -M cv-version:short -o cv-breve.pdf   # versione breve
```

`template.qmd` (inglese) e `template-it.qmd` (italiano) sono esempi completi che usano gli stessi dati. Se ti serve solo l'italiano, scrivi i dati direttamente in italiano e togli la riga `cv-translations` dall'intestazione.

| | Completo | Breve |
|---|---|---|
| Italiano | [cv-completo.pdf](examples/cv-completo.pdf) | [cv-breve.pdf](examples/cv-breve.pdf) |
| Inglese | [cv-full.pdf](examples/cv-full.pdf) | [cv-short.pdf](examples/cv-short.pdf) |

## Documentazione

[GUIDA.md](GUIDA.md) spiega i file dei dati, le sezioni, le pubblicazioni, le lingue e tutte le opzioni.

## Vedi anche

[quarto-tufte-cv](https://github.com/domenicovistocco/quarto-tufte-cv) legge gli stessi file in stile Tufte, con le linee del tempo.

## Crediti

- Il disegno è di [Rob J Hyndman](https://robjhyndman.com), il cui [CV](https://github.com/robjhyndman/CV) è di pubblico dominio (CC0). Questa è una riscrittura indipendente in Typst. Per la versione LaTeX c'è [quarto-vitae/hyndman](https://github.com/quarto-vitae/hyndman).
- I nomi dei campi (`what`, `when`, `with`, `where`) vengono da [vitae](https://pkg.mitchelloharawild.com/vitae/).
- Caratteri: [Fira Sans](https://github.com/mozilla/Fira) (OFL); le licenze sono nella cartella `fonts` dell'estensione.

Scritto da Domenico Vistocco con Claude (Anthropic). Licenza MIT: vedi [LICENSE](LICENSE).
