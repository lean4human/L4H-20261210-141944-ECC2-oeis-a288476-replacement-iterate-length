# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kimberling’s replacement-iterate length conjecture (OEIS A288476)

## Original statement

    Let $w_0=\texttt{00}$. To obtain $w_{n+1}$ from $w_n$, scan $w_n$ from left to right. When the next two symbols are $\texttt{00}$, consume both and emit $\texttt{0101}$. When the next symbol is $\texttt{1}$, consume it and emit $\texttt{011}$. Otherwise, copy the next $\texttt{0}$ and advance one position. Each pass reads only the symbols of $w_n$.
    
    Independently, let $(a_n)_{n\ge 0}$ be the integer sequence given by $a_0=2$, $a_1=4$, $a_2=8$, and
    
    $$a_{n+3}=a_{n+2}+4a_{n+1}-2a_n \qquad (n\ge 0).$$
    
    Kimberling conjectured that $|w_n|=a_n$ for every $n\ge 0$, where $|w_n|$ counts all symbols of $w_n$.

## Source or original work

    Clark Kimberling (2017), OEIS A288476, Comments and Formula. [OEIS A288476](https://oeis.org/A288476#:~:text=a%28n%29%20is%20the%20number%20of%20letters)

## Definitions and assumptions

    The words are finite binary words. The index $n$ ranges over the nonnegative integers, with $w_0$ the word before the first pass. The recurrence is taken over $\mathbb{Z}$.
