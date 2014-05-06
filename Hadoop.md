### Tutorials

* http://www.michael-noll.com/tutorials/running-hadoop-on-ubuntu-linux-single-node-cluster/
* http://www.michael-noll.com/tutorials/running-hadoop-on-ubuntu-linux-multi-node-cluster/

### Troubleshooting

#### "Could only be replicated to 0 nodes" exception ===

A common exception is the following:

```
could only be replicated to 0 nodes, instead of ...
```

The documentation, http://wiki.apache.org/hadoop/CouldOnlyBeReplicatedTo says:

    This is not a problem in Hadoop, it is a problem in your cluster that you are going to have to fix on your own. Sorry.

To fix the problem:
1. Run the `bin/start-all.sh` Hadoop script. This takes some time, so wait for a couple of seconds, e.g. `sleep 20`.
1. Delete the content of HDFS directory (e.g. {{{/app/hadoop/tmp}}}) on all nodes.

It's possible that the logs generated at the initialization contain this exception, but Hadoop/HDFS will work fine. To try this, do the following:

```bash
/usr/local/hadoop/bin/stop-all.sh
4s-ssh-all "rm -rf $hadoop_dir/tmp/*"
/usr/local/hadoop/bin/hadoop namenode -format -force
/usr/local/hadoop/bin/start-all.sh
```

wait,

```bash
/usr/local/hadoop/bin/hadoop dfs -copyFromLocal local-filename hdfs-filename
/usr/local/hadoop/bin/hadoop dfs -ls
```