To flip the direction of an edge in Cypher, do a regex search and replace.

Search string:
```
(\(.*?\))<-(\[.*?:.*?\])-(\(.*?\))
```

Replace string:
```
$3-$2->$1
```

## Export

[https://neo4j-contrib.github.io/neo4j-apoc-procedures/#_export_to_csv](https://neo4j-contrib.github.io/neo4j-apoc-procedures/)

### Generate export command for nodes

```
MATCH (n)
WITH n, labels(n) AS labels, keys(n) AS propertyKeys
UNWIND labels AS label
WITH DISTINCT
  label,
  REDUCE(
    acc = '',
    propertyKey IN propertyKeys |
    acc + ', n.' + propertyKey + ' AS `' + propertyKey + ':' +
      CASE n[propertyKey] = true OR n[propertyKey] = false WHEN true THEN 'BOOLEAN' ELSE
      CASE toInt(n[propertyKey]) = n[propertyKey]          WHEN true THEN 'INT'     ELSE
      CASE toFloat(n[propertyKey]) = n[propertyKey]        WHEN true THEN 'FLOAT'   ELSE
      'STRING' END END END
  + "`") AS property
WITH label, COLLECT(property) AS properties
WITH label + '.csv' AS filename,
  'MATCH (n:' + label + ') ' +
  REDUCE(
    acc = 'RETURN ID(n) AS `:ID`',
    property IN properties
    | acc + property
  ) AS query
ORDER BY label
CALL apoc.export.csv.query(query, filename, {})
```

### Generate export command for relationships

Note: properties are not handled, but the approach used for nodes should work here as well.

```
MATCH (v)
OPTIONAL MATCH (v)-[r]-(w)
WITH DISTINCT type(r) AS type
RETURN
  'MATCH (n)-[:' + type + ']->(m) ' +
  'RETURN ID(n) AS `:START_ID`, ID(m) AS `:END_ID`' AS query
ORDER BY type
CALL apoc.export.csv.query(query, filename, {})
```