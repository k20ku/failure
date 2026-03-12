# gofail

`etcd`'s [gofail](https://github.com/etcd-io/gofail) sample project.

This project inspired by a Japanease famous proverb: "Even a monkey falls from the tree (猿も木から落ちる)".

## How to Run

**Happy Path**:

```bash
go run .
```

**Output**:

```
Monkey gets some fruits
```

---

**Negative Path**:
```bash
./fail.sh
```

```
Monkey falls from the tree!
```
