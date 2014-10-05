The screenshots in this page were taken with the Hungarian version of Microsoft Word 2013.

### Inserting typewriter apostrophe and quotation mark characters
Instead of the curly versions (`“`, `”`, `‘`, `’`) of the apostrophe and quotation mark characters, you may wish to use the typewriter versions (`"`, `'`). To do so, insert the character (Word automatically formats it) and press `Ctrl`+`Z` (this reverts the automatic formatting action).

### Modify the numbering scheme for headings
Hungarian typography rules require each heading number to have a dot after the latest number as well (e.g. "1.1 Heading" translates as "1.1. Címsor".

1. Set the styles appropriately (Heading 1, Heading 2, etc.)
1. Set the numbering:

  ![](figures/Word/heading-settings.png)

1. Redefine the numbering scheme:

  ![](figures/Word/heading-number-format-1.png)

1. Add the missing dot to the end of the numbering scheme, e.g. `1.1.1.` (you have to do this manually for each level):

  ![](figures/Word/heading-number-format-2.png)

1. The heading will look like this:

  ![](figures/Word/heading-looks.png)

### Referencing figures
Properly referencing figures is tricky. This is a working solutions, but there may be alternatives better suited to your document:

1. Add a caption to the figure from the context menu. Depending on the language, this will produces something like "Figure 1" or "1. ábra". Higlight the number in the caption and add a bookmark to it:

  ![](figures/Word/figure-adding-bookmark.png)

1. If you want to reference the figure, add a cross reference pointing to the bookmark:

  ![](figures/Word/figure-adding-reference.png)

1. If you're interested in the implementation details, press `Alt`+`F9`. This will reveal the generated field codes.

  ![](figures/Word/figure-reference-code.png)

### Fix inconsistent numbering in documents edited in multiple locales

1. The field codes used in the figures contain a counter (e.g `figure` in `{SEQ figure \* ARABIC}`), which is named according to the language of Word (not the language set for the document).
1. If different editors use different language, than different counters are used.
1. Use `Alt`+`F9` to reveal the field codes, then copy-paste the correct field entry to each figure/table/etc.
1. To refresh numbering manually, select the whole document (`Ctrl`+`A`) and refresh fields (`F9`).

### Creating a bibliography

1. Create a simple ordered list and change the numbering scheme from `1.` to `[1]`:

  ![](figures/Word/bibliography-numbering-scheme.png)

1. If you want to reference this bibliography item, add a cross reference pointing to "paragraph number" of this line.

  ![](figures/Word/bibliography-adding-reference.png)

1. The result looks like this:

  ![](figures/Word/bibliography-looks.png)

### Convert references to text

If you use the **Print preview** operation on a document with broken references, the references get updated and become **Error!** messages. You may workaround this by selecting all text (`Ctrl`+`A`) and converting the references to text (**Unlink fields**, `Ctrl`+`F9`).
