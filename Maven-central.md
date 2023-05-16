### Namespace verification

Maven central requires namespace verification so that publishers of artifacts have access to the domain identified with the groupID (e.g. publishing `hu.bme.mit.theta.<artifactID>` necessitates control of `theta.mit.bme.hu`). This is done by creating a TXT DNS record with a given key. 

Because CNAME and TXT records cannot coexist, either use an A record for aliasing another website (e.g., `ftsrg.github.io`), or just set the CNAME record and create an issue like [OSSRH-91574](https://issues.sonatype.org/browse/OSSRH-91574). By creating a `/validation` endpoint with the given key, we were successfully validated. **This requires human interaction from their side, so it took around a week**.