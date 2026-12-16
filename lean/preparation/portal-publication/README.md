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

    Garey, Graham and Johnson, Some NP-Complete Geometric Problems, STOC 1976, printed pp. 10–11, especially the opening paragraph on p. 11.

## Definitions and assumptions

    Take $k\ge 1$ and $a_i\in\mathbb{Z}_{>0}$ for every $1\le i\le k$, and let $L\in\mathbb{Z}$. Each square root is the nonnegative real square root. Equality with $L$ counts as a yes answer.
    
    The integers are given in binary with a sign for the threshold. In the Lean encoding, a binary natural-number payload is delimited by writing a $1$ before each payload bit and a final $0$. The first two blocks encode $\max(L,0)$ and $\max(-L,0)$, followed by one block for each $a_i$. A bit string outside this input format is rejected. Running time is measured on a deterministic Turing machine by the total number of input bits, including the delimiters.
