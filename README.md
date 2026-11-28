# maestro-template, sleep

A branch whose lines only sleep, for trying Maestro, its page and its
records on machines other people are using. Each line asks for a core and
64 MB, sleeps as many seconds as the line says, and writes `out.txt`.

| File | What it is |
| --- | --- |
| `Dockerfile` | BusyBox, pinned by digest: a few MB to copy to each machine |
| `maestro.toml` | Two lines, of 30 and 60 seconds, a core and 64 MB each, `out.txt` kept |

```sh
maestro build maestro-template --ref sleep --watch
maestro run <build> -c one.toml     # other lines, without a build
```

A line still holds its core and memory on its machine while it sleeps, so
other users' lines may wait for that room. Keep `cpus` and `memory` small,
and the lines short.
