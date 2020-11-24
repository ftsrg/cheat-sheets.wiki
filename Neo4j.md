### APOC CSV loader

* **Error:**

   ```console
   Failed to invoke procedure `apoc.import.csv`:
     Caused by: java.lang.IllegalStateException: No match found 
   org.neo4j.graphdb.QueryExecutionException: Failed to invoke procedure `apoc.import.csv`:
     Caused by: java.lang.IllegalStateException: No match found
   ```

* **Solution:** Double-check the header of the CSV file and the provided delimiter.

### Graph Data Science library

* **Error:**

  ```console
  Caused by: java.lang.NullPointerException: Configured default provider: `native-btree-1.0` not found. Available index providers: [].
  ```

* **Solution:** The problem is mixed versions such as using GDS 1.2 with Neo4j 3.5 (instead of 4.0).

### Import tool erros with "directory does not exist"


* **Error:** The `neo4j-admin import` tool fails with:

  ```console
  Directory of /some/path/to/file.csv doesn't exist
  ```

* **Solution:** A likely cause of this problem is using Neo4j 3.x importer with the arguments intended for Neo4j 4.x.
