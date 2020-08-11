[BibBase](https://bibbase.org/) is a free service that can embed automatically generated publication lists from a given `.bib` file.
The list is dynamic with various grouping options, drop-down abstracts, etc.
It can also be extended with various custom links (e.g., links to pdf, slides, etc.).

As an example see the [publication list of the Theta framework](https://ftsrg.mit.bme.hu/theta/publications/).

## Setting up

In a basic setup, BibBase requires two components:
- A `.bib` file containing the publication data (e.g. [publications.bib for Theta](https://github.com/ftsrg/theta/blob/gh-pages/publications/publications.bib)).
- A webpage including the JS embedding code (e.g. [index.html for Theta](https://github.com/ftsrg/theta/blob/gh-pages/publications/index.html)).

### Bib file

TODO

### Embed code

The publication list can be embedded by providing the url to the bib file in the following snippet:

`<script src="https://bibbase.org/show?bib=<URL OF BIB FILE>&jsonp=1&theme=side"></script>`