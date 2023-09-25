### Tutorials
* [The Python Tutorial](https://docs.python.org/3.4/tutorial/)
* [The Python Standard Library](https://docs.python.org/3/library/index.html)
* [Python Cookbook](http://chimera.labs.oreilly.com/books/1230000000393/index.html)
* [A non-magical introduction to Pip and Virtualenv for Python beginners](http://www.dabapps.com/blog/introduction-to-pip-and-virtualenv-python/)

### Style guides
* [PEP 8 - Style Guide for Python Code](https://www.python.org/dev/peps/pep-0008/)
* [Google Python Style Guide](http://google-styleguide.googlecode.com/svn/trunk/pyguide.html)

### Troubleshooting

**Problem:** Pip is broken: `pip` output `ImportError: No module named 'pip'`

**Solution:** http://askubuntu.com/questions/412178/how-to-install-pip-for-python-3-in-ubuntu-12-04-lts

```bash
sudo apt-get install python3-setuptools
sudo easy_install3 pip
```

### IPython/Jupyter notebooks pick up the wrong packages

```text
!pip install duckdb==0.8.1
import duckdb
print(duckdb.__version__)
```

Outputs:
```
Requirement already satisfied: duckdb==0.8.1 in /opt/homebrew/lib/python3.11/site-packages (0.8.1)
[...]
v0.6.2-dev2098
```

Use `%pip` instead of `!pip`:

```text
%pip install duckdb==0.8.1
```

Don't forget to restart the kernel to ensure the new package is picked up.
