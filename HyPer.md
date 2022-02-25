# HyPer/Hyper

Tricks for using the [HyPer](https://hyper-db.de/) / [Hyper](https://www.tableau.com/products/new-features/hyper) database [[:notes:](https://www.youtube.com/watch?v=7Twnmhe948A)].

## Troubleshooting:

* Error message:

    ```console
    could not run in background
    ```

* Solution:

    Make sure you freed up the directory used in the launch command's `--listen-connection` part. For example, for

    ```console
    --listen-connection tab.tcp://localhost:7484,tab.domain:///tmp/LD/domain/.s.PGSQL.7484 \
    ```

    delete `/tmp/LD`:

    ```bash
    rm -rf /tmp/LD
    ```
