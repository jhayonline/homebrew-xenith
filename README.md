# Homebrew tap for Xenith

[Xenith](https://github.com/jhayonline/xenith) is a strictly typed compiled
language for small command-line tools and data programs.

```sh
brew install jhayonline/xenith/xenith
xenith doctor
```

[ace](https://github.com/jhayonline/ace), the package manager, brings Xenith with it:

```sh
brew install jhayonline/xenith/ace
```

`brew install --HEAD jhayonline/xenith/xenith` builds the latest `main` instead
of the newest release.

Xenith links programs with the system C compiler, so the Xcode Command Line
Tools must be installed (`xcode-select --install`). `xenith doctor` checks the
whole toolchain.

The formula is maintained in the Xenith repository as
`packaging/homebrew/xenith.rb` and copied here for each release.
