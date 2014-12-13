[Markdown](http://en.wikipedia.org/wiki/Markdown) is a text formatting syntax used in a wide scale of applications, such as [GitHub](https://github.com/) and [Stack Overflow](http://stackoverflow.com/).

![Markdown logo](figures/Markdown/markdown-logo.png)

Markdown comes in many flavors, including [Pandoc Markdown](http://johnmacfarlane.net/pandoc/demo/example9/pandocs-markdown.html), [Multimarkdown](http://fletcherpenney.net/multimarkdown/), [PHP Markdown Extra](https://michelf.ca/projects/php-markdown/extra/). GitHub and Stack Overflow also have their own flavors.

### Presentations

Using [Madoko](https://www.madoko.net/), you can create presentations in Markdown and export them to HTML or PDF. Check out the [demo presentation](http://research.microsoft.com/en-us/um/people/daan/madoko/doc/slidedemo.html).

### Markdown for scientific documents

See the [[Markdown for Scientific Documents]] page.

### Markdown for e-mail (and more)

Use [Markdown Here](http://markdown-here.com/) to create e-mails and rich text easily in Markdown.

### Converting Markdown documents to Word

```bash
wget https://raw.githubusercontent.com/FTSRG/trainbenchmark-core/master/README.md
wget https://github.com/FTSRG/thesis-template-word/raw/master/thesis.docx
pandoc README.md --from=markdown_github --reference-docx=thesis.docx --output=README.docx
```

### GitHub specific tricks

* Add a references:
  * `[[this section|Markdown#github-specific-tricks]]` -> [[this section|Markdown#github-specific-tricks]]
  * `[[resource in wiki|figures/Word/heading-looks.png]]` -> [[resource in wiki|figures/Word/heading-looks.png]]
  * `[resource in repository](../../blob/master/PowerPoint/powerpoint2pdf.vb)` -> [resource in repository](../../blob/master/PowerPoint/powerpoint2pdf.vb)
    * Use `../` to navigate up with relative path
    * Make sure to remove `/` from the end of the link!
    * These links will work even if the repository name is changed or if someone clones or forks the repo.

