This page collects the most often used BibTeX skeletons, following the guidelines summarized in [BibTeX guidelines](BibTeX-Guidelines). They help not to forget filling any important field.

### Journal article
    @article{ ,
       author      = {},
       title       = {},
       journal     = {},
       volume      = {},  
       number      = {},
       year        = {},
       issn        = {},
       pages       = {},  
       doi         = {}, 
       publisher   = {},
    }
- Use preferably the following format for the author: `{Family, First and Family, Second}`
- The publisher is typically not shown for journal articles.
- The `doi` should be in the following format: `10.1234/123456`

### Paper in proceedings
    @incollection{ ,
       author      = {},
       title       = {},
       editor      = {},
       booktitle   = {},
       OPTseries   = {},
       OPTvolume   = {},
       year        = {},
       publisher   = {},
       pages       = {},
       doi         = {},
    }
- Please use the next one for papers published in LNCS books.
- If there are no page numbers in the proceedings (often in IEEE proceedings), DO NOT put `pages = {1-10}` for a 10-pages-long paper, instead omit the `pages` line from the entry.
- Do not put conference names here! `TACAS'99` is not a series.
- The `doi` should be in the following format: `10.1234/123456`

### Paper in LNCS (!)
    @incollection{ ,
       author      = {},
       title       = {},
       editor      = {},
       booktitle   = {},
       series      = {Lecture Notes in Computer Science},
       volume      = {},
       year        = {},
       publisher   = {Springer},
       pages       = {},
       doi         = {},
    }
- The `booktitle` should be something like _Computer Aided Verification_ or _Tools and Algorithms for the Construction and Analysis of Systems_. See the following examples:
    * DO USE: _Integrated Formal Methods_ 
    * DO USE (in LNCS papers): _iFM 2016_ (see [Springer author's guidelines](ftp://ftp.springer.de/pub/tex/latex/llncs/latex2e/instruct/authors/authors.pdf) (Sect. 2.8))
    * DO NOT USE: _iFM_
    * DO NOT USE: _Proc. of iFM_
    * DO NOT USE: _Integrated Formal Methods - 12th International Conference, IFM 2016, Reykjavik, Iceland, June 1-5, 2016, Proceedings_
- Try to use the publisher in an consistent way (_Springer_ vs. _Springer-Verlag_ vs. _Springer Berlin Heidelberg_)
- The `doi` should be in the following format: `10.1234/123456`


### PhD Thesis
    @phdthesis{ ,
       author      = {},
       title       = {},
       school      = {},
       year        = {},
       OPTisbn     = {},
       url         = {},
    }
- As PhD theses are not that easily accessible, it is preferred to include the `url`.

### MSc Thesis
    @mastersthesis{ ,
        author      = {},
        title       = {},
        school      = {},
        year        = {},
        OPTtype     = {M.Sc. Thesis},
        url         = {},
    }
- In some styles by default `@mastersthesis` entries are shown as _MA Thesis_, use `type` to fix this.

### Book
    @book{ ,
       author      = {},
       title       = {},
       publisher   = {},
       address     = {},
       year        = {},
       isbn        = {},
    }