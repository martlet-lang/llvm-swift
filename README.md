# Swift Bindings for LLVM

Swift bindings for [LLVM](https://llvm.org)'s C API. They support only the subset of LLVM that Martlet requires.

## Installation

This package uses a pkg-config file named `llvm` to link LLVM.

On macOS, [Homebrew](https://brew.sh) installs LLVM without a pkg-config file, but you can use [llvm-swift-installer](https://github.com/martlet-lang/llvm-swift-installer) to write one.
