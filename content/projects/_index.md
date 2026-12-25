+++
title = "Projects"
description = "extendr, miniextendr, miniR, and disease modelling."
template = "projects.html"
+++

## extendr

![extendr logo](/images/r_extendr_logo.png)
Write R packages in Rust. You put `#[extendr]` on a Rust function and call it
from R; the macros convert the types for you.

I'm a core maintainer. That covers the Rust crates, the
[rextendr](https://extendr.github.io/rextendr/) R package, the documentation,
and the CI that keeps it all building.

[Website](https://extendr.rs) · [Code](https://github.com/extendr/extendr) ·
[Paper in JOSS](https://doi.org/10.21105/joss.06394)

## miniextendr

My own framework for R packages with Rust inside, now hosted by A2-Ai. It writes
the R wrappers from your Rust docs, can expose a Rust type as an S3, S4, S7, R6,
or environment class, supports ALTREP, and vendors its crates so that a package
can go to CRAN.

[Documentation](https://a2-ai.github.io/miniextendr/) · [Code](https://github.com/a2-ai/miniextendr)

## miniR

An R interpreter written from scratch in Rust. All of its state lives in the
interpreter object, so you can run several in one process, which GNU R can't do.
It loads packages with compiled code, and I measure it against 260 real CRAN
packages. About half of them load so far.

Where R's behaviour is absurd, miniR does something else and
[writes down what](https://cgmossa.github.io/miniR/manual/divergences/).

[Documentation](https://cgmossa.github.io/miniR/) · [Code](https://github.com/cgmossa/miniR)

## Disease modelling

The research I did at the University of Copenhagen: how African swine fever moves
between wild boar and domestic pigs, how PRRS moves between Danish pig herds, and
how much the way you cut up a landscape changes the answer. The papers are on
[my CV](@/cv/_index.md) and on [ORCID](https://orcid.org/0009-0007-9297-1523).
