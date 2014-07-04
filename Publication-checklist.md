Some reminders on what to check before you submit your publication. Most of these are the result of basic errors or the lack of typographical knowledge. As such, they can be checked with a simple search or just skimming through the document.

### General
* Make sure that figure and table caption punctuations are consistent. A possible punctuation is that they all have a dot at the end of the caption.
* Check number formattings. In English texts, the decimal separator should be a `.` character. You may add a *non-breaking* space between every three digit, e.g. `123 456`.
* Make sure that you use [headline capitalization](http://www.grammarunderground.com/capitalization-of-headlines.html) consistently throughout the document. To check this, seach for `section{` which will give you all `\section{...}`, `\subsection{...}` and `\subsection{...}` lines. If you use paragraphs, also search for `\paragraph{`.
* Check your quotations. Use the [International variations](http://en.wikipedia.org/wiki/International_variation_in_quotation_marks) table and the [Quotation mark glyphs](http://en.wikipedia.org/wiki/International_variation_in_quotation_marks) table.

### LaTeX
* Broken references: search for `[?]`, `[?,`, `,?,` and `,?]` in the PDF document.
* Broken citations: search for `??` in the PDF document. Citations should be punctuated like this one [1].
* Most templates do not use the `\frenchspacing` option, which makes the space character wider after each dot character. Typically, you should search for occurences of `e.g. ` and `i.e. ` to change them to `e.g.\ ` and `i.e.\ `, respectively.
 * You can define commands to never forget about this:

    ```latex
    \usepackage{xspace}
    \newcommand{\ie}{\emph{i.e.,}\xspace}
    \newcommand{\eg}{\emph{e.g.,}\xspace}
    \newcommand{\etal}{\emph{et al.}\xspace}
    \newcommand{\etc}{etc.\xspace}
    ```

 * Using italics (`\emph`) is optional. If you are wondering about the commas, read [this](http://english.stackexchange.com/questions/6894/should-there-be-a-comma-after-i-e).
 * Check the **References** section of your paper. BibTeX tends to decapitalize titles, e.g. "EMF-IncQuery: An Eclipse-based Incremental Graph Query Engine" often becomes "Emf-incquery: an eclipse-based incremental graph query engine". To work around this, add double curly braces in the BibTex entry: `title = {{EMF-IncQuery: An Eclipse-based Incremental Graph Query Engine}}`.

### Word
* Broken references and citations: search for the string `Error!`. This will give you the error messages, including **Error! Reference Source Not Found.** and **Error! Bookmark Not Defined.**.

### Content
* The Introduction provides the first impression about the paper. A good structure recommended by [Stanford InfoLab](http://infolab.stanford.edu/~widom/paper-writing.html):

 * What is the problem?
 * Why is it interesting and important?
 * Why is it hard? (E.g., why do naive approaches fail?)
 * Why hasn't it been solved before? (Or, what's wrong with previous proposed solutions? How does mine differ?)
 * What are the key components of my approach and results? Also include any specific limitations.
 * Summary of contributions in bullet form, doubling as outline for the paper

### Formatting
* Have you used the correct font for the intended publishing?
 * See a good comparison of TeX fonts in this document: [Stephen G. Hartke: A Survey of Free Math Fonts for TEX and LATEX](https://tug.org/pracjourn/2006-1/hartke/hartke.pdf)


