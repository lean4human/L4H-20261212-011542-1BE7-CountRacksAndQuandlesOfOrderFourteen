# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Counting racks and quandles of order fourteen up to isomorphism

## Original statement

    Determine $r(14)$ and $q(14)$, the numbers of isomorphism classes of all racks and of all quandles, respectively, on sets of exactly fourteen elements. Give both exact integer values and justify the two counts.

## Source or original work

    Petr Vojtěchovský and Seung Yeop Yang, Enumeration of racks and quandles up to isomorphism, November 2019 preprint, Section Six, Problem Six point One, printed page fourteen.

## Definitions and assumptions

    A rack on a set $X$ is a binary operation $\ast\colon X\times X\to X$ such that for every $x\in X$ the left translation $L_x\colon y\mapsto x\ast y$ is bijective, and such that $x\ast(y\ast z)=(x\ast y)\ast(x\ast z)$ for every $x,y,z\in X$. A quandle is a rack satisfying $x\ast x=x$ for every $x\in X$. Two operations $\ast$ on $X$ and $\circ$ on $Y$ are isomorphic if and only if there is a bijection $f\colon X\to Y$ such that $f(x\ast y)=f(x)\circ f(y)$ for every $x,y\in X$.

## Source attribution

Authors: Petr Vojtěchovský, Seung Yeop Yang

Location: Section Six, Problem Six point One, printed page fourteen of the first preprint version.

The paper credits Přemysl Jedlička with the counts through order fourteen for the two-reductive racks and quandles. Tables One and Two record these partial counts, and the discussion preceding the problem reduces the remaining enumeration to the classes outside those two subclasses.

Previous manuscript commit: `aca90ede2793796da07bfeef8deefa23dfd03f05`

## 中文题面

求恰有十四个元素的所有 rack 的同构类总数 $r(14)$，以及所有 quandle 的同构类总数 $q(14)$。请给出两个确切整数，并论证各自的计数。

## 中文假设

集合 $X$ 上的 rack 是满足以下条件的二元运算 $\ast\colon X\times X\to X$。对任意 $x\in X$，左平移 $L_x\colon y\mapsto x\ast y$ 是双射。对任意 $x,y,z\in X$，有 $x\ast(y\ast z)=(x\ast y)\ast(x\ast z)$。若一个 rack 对任意 $x\in X$ 还满足 $x\ast x=x$，则称为 quandle。集合 $X$ 上的运算 $\ast$ 与集合 $Y$ 上的运算 $\circ$ 同构，当且仅当存在双射 $f\colon X\to Y$，对任意 $x,y\in X$ 都有 $f(x\ast y)=f(x)\circ f(y)$。
