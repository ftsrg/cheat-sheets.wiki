### ACM classification

ACM 1998 classification in a single file: <https://cran.r-project.org/web/classifications/ACM.html>

### Cleaner

There's a Python tool to drop comments, etc. from TeX files. See <https://github.com/google-research/arxiv-latex-cleaner>.

Alternative command to remove content of comments and lines containing only comments: (**CHECK** the result!)
```bash
for FILE in $(find -iname "*.tex") ; do sed -ri 's/%.*/%/g;/^\s*%/d' "$FILE" ; done
```

### URIs

By default, arXiv processes the sources with HyperTeX which turns all URIs to links. This is problematic when e.g. a `listing` environment contains URIs, which are turned into `\protect\vrule width0pt\protect\href{...}{...}` string that are rendered in the final PDF. For a workaround, [disable HyperTeX](https://arxiv.org/help/faq/mistakes#nohypertex).

### Using the `minted` package

Compiling with the `minted` package requires `-shell-escape` which is not supported on arXiv. However, there's a simple [workaround](https://tex.stackexchange.com/a/558082/71109).

### Using an outdated (PDF)LaTeX engine

As of now (2023-05-15) arXiv seems to be using LaTeX 2020 to compile the sources. This can produce weird compilation errors, such as not liking underscores (`_`) in file names. Change your compiler version on Overleaf or build your source with [this Docker image](https://github.com/ftsrg/document-converter-actions/tree/2020#local-usage) to find the errors.

### Stamping fails

* **Problem:** ArXiv's stamping (the side bar / watermark) fails with the following error message:

    ```console
    [verbose]: Removing (La)TeX AUX file called 'ms.aux' (1689009319 >= 1689009317)
    [verbose]: Removing (La)TeX AUX file called 'ms.out' (1689009319 >= 1689009317)
    [verbose]: now stamping pdf file 'ms.pdf' with stamp 'arXiv:submit/...'
    [verbose]: warning: an error occurred during stamp operation, reverted to original unstamped file
    ```

* **Solution:** There can be a [myriad reasons](https://info.arxiv.org/help/faq/whynostamp.html) behind this. A reason I ran into: several of the figures in the paper were created in yEd and were exported to PDF on Windows. When re-exporting them on MacOS, the problem went away and the stamping worked correctly.
