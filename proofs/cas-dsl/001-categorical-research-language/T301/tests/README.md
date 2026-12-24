# Tests of cas-dsl

This directory is written by the test role. The complete rules are in [The suite](../specs/001-categorical-research-language/architecture/tests.md) and in the [conventions for the test corpus](../specs/001-categorical-research-language/kernel-conventions.md#test-corpus).

## What a test is

A test is a mathematical statement in the surface language, in a `.cas` file, whose truth does not depend on a program. It names no engine and no leaf ([What a test is](../specs/001-categorical-research-language/architecture/tests.md#1-what-a-test-is)).

## Where a new file goes

A statement written by hand goes into `fixed/<category>/`, or into `fixed/<category>/refused/` when it must be refused. The directories `core/`, `core-transport/`, `slice/` and `session/` are for the kernel milestones, and a comment above each fixed statement gives its reason or its source ([Files](../specs/001-categorical-research-language/architecture/tests.md#2-files)).

The proof and the independent computation of its values go into `checked/<Category>.lean` and `checked/<Category>.py` ([Expected values](../specs/001-categorical-research-language/architecture/tests.md#5-expected-values)).

## How a file is sealed

At the root of the repository append the hash of the file to the seal:

```console
$ sha256sum FILE >> tests/sealed.sha256
```

Every file has a seal except the five registers, this file and the files in `checked/` ([Test corpus](../specs/001-categorical-research-language/kernel-conventions.md#test-corpus)).

## How its row is written

Append a line to `expected.tsv` with four fields between tabs: the path of the file, the outcome `pass`, `false` or `refused:CLASS`, the manifest of the leaves or `default`, and the file that is evaluated before it or `-` ([Test corpus](../specs/001-categorical-research-language/kernel-conventions.md#test-corpus)). The outcome comes from the mathematics and never from a run. The integration role copies the row to `green.txt` when it has held at a milestone.

## A file never changes

A sealed file and a line of a register are never edited or removed. A better or stronger statement is a new file ([Growth without change](../specs/001-categorical-research-language/architecture/tests.md#7-growth-without-change)).

## How a false statement is withdrawn

The false file stays. Prove the negation of its statement as a theorem in `checked/Withdrawn.lean`, seal a file that replaces it, and append a line to `withdrawn.tsv` with the file, the reason, the replacement and the name of the theorem ([Growth without change](../specs/001-categorical-research-language/architecture/tests.md#7-growth-without-change)).

`python3 scripts/check_corpus.py` checks the seal, the registers and that both only grow.
