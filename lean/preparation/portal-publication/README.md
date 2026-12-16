# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The Square-Root Sum Problem with an Integer Threshold

## Original statement

    Given positive integers $a_1,\ldots,a_k$ and an integer $L$, does a deterministic Turing machine decide whether
    $$
    \sum_{i=1}^k \sqrt{a_i} \le L
    $$
    in time polynomial in the total binary input length? The same machine and a fixed polynomial must work for all inputs.

## Source or original work

    Garey, Graham and Johnson, Some NP-Complete Geometric Problems, STOC 1976, printed pages 10 and 11, discuss exact comparison of a Euclidean spanning-tree length with an integer threshold. For the stand-alone arithmetic question, see the single-sum formulation in the cited Formal Conjectures entry.

## Definitions and assumptions

    Take $k\ge 1$ and $a_i\in\mathbb{Z}_{>0}$ for every $1\le i\le k$, and let $L\in\mathbb{Z}$. Each square root is the nonnegative real square root. Equality with $L$ counts as a yes answer.
    
    The integers are given in binary with a sign for the threshold. In the Lean encoding, a binary natural-number payload is delimited by writing a $1$ before each payload bit and a final $0$. The first two blocks encode $\max(L,0)$ and $\max(-L,0)$, followed by one block for each $a_i$. A bit string outside this input format is rejected. Running time is measured on a deterministic Turing machine by the total number of input bits, including the delimiters.

## Source attribution

Authors: M. R. Garey, R. L. Graham, D. S. Johnson

Location: Geometric motivation in the introduction, printed page 10 at the end of the right column and page 11 at the start of the left column. The stand-alone single-sum decision question is stated in the cited Formal Conjectures file, lines 50 to 67.

Garey, Graham and Johnson identified the exact comparison in Euclidean spanning-tree recognition. The Formal Conjectures Authors state the stand-alone natural-number version. The deterministic tape machine definitions come from the registered Lean4Human P versus NP target.

Previous manuscript commit: `74a44843056954812acfc0a5d288a72eb54ab2d3`

## 中文题名

平方根和问题的整数阈值版本

## 中文题面

给定正整数 $a_1,\ldots,a_k$ 和整数 $L$，是否存在一台确定型图灵机，能在总二进制输入位长的多项式时间内判定
$$
\sum_{i=1}^k \sqrt{a_i} \le L
$$
是否成立？同一台机器和同一个固定多项式须适用于所有输入。

## 中文假设

取 $k\ge 1$，对每个 $1\le i\le k$ 有 $a_i\in\mathbb{Z}_{>0}$，并取 $L\in\mathbb{Z}$。平方根取非负实根。平方根和等于 $L$ 时答案为是。

整数用二进制表示，阈值带符号。Lean 编码在自然数二进制表示的每位前加 $1$，并用末尾的 $0$ 分隔。前两块分别编码 $\max(L,0)$ 和 $\max(-L,0)$，随后每个 $a_i$ 各占一块。格式之外的位串予以拒绝。时间复杂度按确定型图灵机的步数计，以包含分隔符的总输入位长为规模。

## 中文来源说明

Garey、Graham 和 Johnson 的《若干 NP 完全的几何问题》（STOC 1976，印刷第 10、11 页）讨论了欧氏生成树长度与整数阈值的精确比较。独立算术问题见引文所列 Formal Conjectures 条目的单和表述。
