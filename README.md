<div align="center">
  <img alt="fish-cdutils" src="./assets/logo.png" height="200" />
</div>

# fish-cdutils

Some fish plugins for the `cd` command.

### Installation

Install with [fisher](https://github.com/jorgebucaran/fisher):

```shell
fisher install givensuman/fish-cdutils
```

### Usage

#### `cdup`

Change to the parent directory, or a specified number of levels up

```shell
$ pwd
/home/user/foo/bar
$ cdup # /home/user/foo
$ cdup 2 # /home
```

#### `mkcd`

Create a new directory and change into it

```shell
$ pwd
/home/user
$ mkcd foo/bar
$ pwd
/home/user/foo/bar
```

#### `recd`

Re-enter the current directory

```shell
$ pwd
/home/user
$ recd
/home/user
```

Why? Triggering hooks, dealing with symlinks... you'd be surprised

#### uncd

Change to the previous directory and remove history entry

```shell
cd /home/user/foo
cd bar # /home/user/foo/bar
uncd # /home/user/foo
```

#### next + back

Just aliases for `prevd` and `nextd`

```shell
cd /home/user/foo
cd bar
back # /home/user/foo
next # /home/user/foo/bar
```

### License

[MIT](./LICENSE)
