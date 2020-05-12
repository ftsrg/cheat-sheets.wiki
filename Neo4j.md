### APOC CSV loader

* **Error:**

   ```console
   Failed to invoke procedure `apoc.import.csv`:
     Caused by: java.lang.IllegalStateException: No match found 
   org.neo4j.graphdb.QueryExecutionException: Failed to invoke procedure `apoc.import.csv`:
     Caused by: java.lang.IllegalStateException: No match found
   ```

* **Solution:** double-check the header of the CSV file and the provided delimiter.

### Graph Data Science library

* **Error:**

  ```console
  Caused by: java.lang.NullPointerException: Configured default provider: `native-btree-1.0` not found. Available index providers: [].
  ```

* **Solution:** the problem is mixed versions such as using GDS 1.2 with Neo4j 3.5 (instead of 4.0).
