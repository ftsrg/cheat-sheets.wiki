### Invalid service name

**Error:**

```
4store[3012]: backend-setup.c:186 erased files for KB trainbenchmark_cluster
4store[3012]: backend-setup.c:337 created RDF metadata for KB trainbenchmark_cluster
4store[3017]: 4s-mdns.c:310 while adding mDNS service for KB kb=trainbenchmark_cluster: Invalid service name
4store[3017]: 4s-mdns.c:316 while commiting mDNS group for KB kb=trainbenchmark_cluster: Is empty
4store[3017]: 4s-mdns.c:391 couldn't establish mDNS service for KB trainbenchmark_cluster: Is empty
```

**Solution:** shorten the cluster name, e.g. `tb_cluster` works fine.
