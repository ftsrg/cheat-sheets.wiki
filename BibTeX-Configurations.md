This page is intended to collect useful settings for BibTeX.

### Avoid duplicate DOI and URL fields



### Configure BibTeX to replace a long list of authors with et al.
It is possible to configure BibTeX to automatically insert et al. instead of a long list of authors in the References section. This guide describes a way to achieve this for entries with 3 or more authors.

First of all, when you are compiling with **BibLaTeX**, [this comment](https://tex.stackexchange.com/questions/5662/bibtex-automatic-replacement-of-4-authors-with-et-al#comment1027838_5689) suggests using something like
```
\usepackage[backend=biber,style=ieee,maxnames=2]{biblatex}
```
However, when using **BibTeX** and the `natbib` package, it is a bit more difficult to achieve. Based on the answers provided [here](https://tex.stackexchange.com/questions/26575/bibtex-how-can-i-automatically-reduce-long-author-lists-to-xxx-et-al) and [here](https://tex.stackexchange.com/questions/349475/fix-a-bst-file-to-display-author-et-al-year-if-a-bib-entry-contains-more#349489), a possible solution is to replace the `format.names` function in the `.bst` file with the following:
```
FUNCTION { format.names }
{
  's :=
  s num.names$ 'numnames :=
  s #1 "{ff }{vv }{ll}{ jj}" format.name$
  numnames #1 >
    { s #2 "{ff }{vv }{ll}{ jj}" format.name$ 't :=
      numnames #2 >
      t "others" =
      or
        { " et~al." * }
        { " and " * t * }
      if$
    }
    'skip$
  if$
}
```
After cleaning and compiling the document again, the entries with at least 3 authors will change to *First Author et al. [...]*. This has been tested with the ACM LaTeX template (`ACM-Reference-Format.bst`).