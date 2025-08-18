## Typeable DOS Quine

The typeable DOS quine (`TYPQUINE`) is a DOS COM executable that consists entirely of ASCII printable characters and outputs its own contents when run. The techniques for creating machine code consisting of printable ASCII characters are inspired by the EICAR test file. Further discussion is available on my [blog](https://objectboxpc.name/blog/2025/01/typeable-dos-quine/).

## Requirements

* GNU Binutils for Intel x86 or x86-64
* GCC (optional, for more convenient building)

## Building

With GNU Binutils:

```
as -o typquine.o typquine.s
objcopy -O binary typquine.o typquine.com
```

(The `objcopy` command is needed because the assembler cannot produce raw binary executables directly.)

With GCC:

```
gcc -nostdlib -e 0x100 -Wl,--oformat=binary -o typquine.com typquine.s
```

## Alternative Version with Newlines

Certain facilities like `ECHO` and `EDIT` add a newline sequence (`0x0D 0x0A`) to every line of text. However, the output of `TYPQUINE` does not include a newline, so the output will not match exactly with a program created using such a facility.

`TYPQUINL` is an alternative that includes newlines in the output so that it will match with a program created using facilities that add newlines.

## License

The contents of this repository are dedicated to the public domain under Creative Commons CC0 1.0 Universal (a copy is available in `LICENSE.txt`).