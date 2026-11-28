# A tiny image whose containers only sleep: for trying Maestro on machines
# others are using. It is a few MB, so copying it to a machine is quick, and
# a line takes the cores and memory it asks for without using them.
FROM docker.io/library/busybox:1.37@sha256:a7dbc319b1438115a207e11930dc4bb3e643dcb3ec0bdd694bb36cd8fad289ec

# Relative `outputs` are looked for here.
WORKDIR /work

# Each of maestro.toml's `lines` is the seconds to sleep. Then the line
# writes out.txt, so there is a file to keep.
ENTRYPOINT ["sh", "-c", "echo \"sleeping $0 s on $(hostname)\"; sleep \"$0\"; echo \"slept $0 s\" > out.txt"]

# Used when maestro.toml has no lines.
CMD ["10"]
