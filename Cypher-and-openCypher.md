To flip the direction of an edge in Cypher, do a regex search and replace:

Search string:
```
(\(.*?\))<-(\[.*?:.*?\])-(\(.*?\))
```

Replace string:
```
$3-$2->$1
```