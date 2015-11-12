[Madoko](https://github.com/FTSRG/cheat-sheets/wiki/Madoko) a Markdown engine with support for advanced features required in scholarly documents.

### Madoko

Use the following commands to install Madoko

```bash
sudo apt-get install -y npm nodejs-legacy imagemagick
sudo npm install -g madoko
# you may specify the version, e.g. madoko@0.9.2-beta
```
To generate a PDF, issue:

```bash
madoko --pdf <filename>
```

If you don't have Imagemagick, you may get the following error:

```
  error: failure while typesetting math: 
  /bin/sh: 1: convert: not found
```  

To install it, simply issue:

```bash
sudo apt-get install -y imagemagick
```