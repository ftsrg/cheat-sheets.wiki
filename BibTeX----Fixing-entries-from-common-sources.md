No one likes to write BibTeX entries from scratch. But even the entries from ACM, IEEE Xplore and SpringerLink are not perfect. Here are some good practices to make them consistent with the [BibTeX guidelines](BibTeX-Guidelines).

## ACM

```diff
- @article{Shatz:1996:APN:245565.245603,
+ @article{Shatz:1996,
     author = {Shatz, Sol M. and Tu, Shengru and Murata, Tadao and Duri, Sastry},
-    title = {An Application of Petri Net Reduction for Ada Tasking Deadlock Analysis},
+    title = {An Application of {P}etri Net Reduction for {A}da Tasking Deadlock Analysis},
-    journal = {IEEE Trans. Parallel Distrib. Syst.},
+    journal = {IEEE Transactions on Parallel Distributed Systems},
-    issue_date = {December 1996},
     volume = {7},
     number = {12},
-    month = dec,
     year = {1996},
     issn = {1045-9219},
-    pages = {1307--1322},
+    pages = {1307-1322},
-    numpages = {16},
-    url = {http://dx.doi.org/10.1109/71.553301},
     doi = {10.1109/71.553301},
-    acmid = {245603},
-    publisher = {IEEE Press},
+    publisher = {IEEE},
-    address = {Piscataway, NJ, USA},
-    keywords = {Ada tasking, deadlock analysis, Petri nets, net reduction, reachability analysis, concurrent software.},
} 
```

**Main modifications:**
- Unnecessary fields were removed: `issue_date`, `month`, `numpages`, `url` (as it is redundant with ˙doi˙ in this case), `acmid`, `keywords` (typically not needed except for `@book`), `keywords`
- The key of the entry was simplified
- The abbreviations in the `journal` title were removed (just make it consistent with the rest of BibTeX entries)
- The `publisher` field was made consistent (typically IEEE uses IEEE only as publisher) 
