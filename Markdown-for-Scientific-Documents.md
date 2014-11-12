This is a short summary for using Markdown for scientific documents. We try to summarize the "state of the art" as of November 2013.

Note that we do not particularly recommend Markdown for complex scientific documents with many citations, and cross-references. For reference, see [[comparison of Pandoc and MultiMarkdown]].

### Markdown engines and wikis

#### Pandoc

Pandoc is the most feature-complete Markdown engine. It supports math mode, citations, cross-reference.

#### GitHub Pages

GitHub pages support various Markdown parsers. The list on https://pages.github.com/versions/ contains the following:

* `kramdown`
* `redcarpet`
* `redcloth`
* `rdiscount`
* `maruku`

The `kramdown` engine is able to support GitHub-flavored Markdown  (GFM), see http://jekyllrb.com/docs/configuration/#kramdown for reference.

```yaml
kramdown:
  input: GFM
```

In theory, GFM does not support math mode but kramdown leaves the math expressions unaltered.

#### Dokuwiki