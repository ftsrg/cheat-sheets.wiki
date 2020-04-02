### APOC CSV loader

* **Error:**

   ```console
   Failed to invoke procedure `apoc.import.csv`:
     Caused by: java.lang.IllegalStateException: No match found 
   org.neo4j.graphdb.QueryExecutionException: Failed to invoke procedure `apoc.import.csv`:
     Caused by: java.lang.IllegalStateException: No match found
   ```

* **Solution:** double-check the header of the CSV file and the provided delimiter.
