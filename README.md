![fish-cdutils logo](./assets/logo.png)

# fish-cdutils

## Installation

Install with [fisher](https://github.com/jorgebucaran/fisher):

```fish
fisher install givensuman/fish-cdutils
```

## Usage

### `cdup`

Go up one directory, or the given number of levels.

```fish
pwd    # /home/user/foo/bar
cdup   # /home/user/foo
cdup 2 # /
```

### `mkcd`

Create a directory, including any missing parents, and change into it.

```fish
mkcd foo/bar
```

### `recd`

Re-enter the current directory. This is useful for triggering hooks again, or when a symlink or directory has been replaced.

```fish
recd
```

### `uncd`

Go back to the previous directory, and remove the one you left from the forward history.

```fish
cd /home/user/foo
cd bar # /home/user/foo/bar
uncd   # /home/user/foo
```

### `back` and `next`

Aliases for `prevd` and `nextd`.

```fish
cd /home/user/foo
cd bar
back # /home/user/foo
next # /home/user/foo/bar
```

## License

[MIT](./LICENSE)
