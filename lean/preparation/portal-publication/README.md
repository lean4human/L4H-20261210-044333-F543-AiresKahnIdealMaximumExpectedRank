# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Aires–Kahn Conjecture 2.11 on the maximum expected rank in an ideal

## Original statement

    Prove that for every finite poset \(P\) and every nonempty ideal \(A\) of \(P\),
    \[
    \max_{x\in A} h_P(x)\ge |A|-|\max(A)|+1.
    \]

## Source or original work

    Max Aires and Jeff Kahn, Balancing Extensions in Posets of Large Width, arXiv:2509.11549v1, 15 September 2025. DOI 10.48550/arXiv.2509.11549. §2, Conjecture 2.11, equation (14), printed and PDF p. 7. See §1, pp. 1 and 5, for linear extensions, ideals, maximal elements and average height.

## Definitions and assumptions

    Let \(P\) be a finite partially ordered set with \(n=|P|\). A subset \(A\subseteq P\) is an ideal if \(y\in A\) and \(x\le_P y\) imply \(x\in A\). Let \(\max(A)\) be the set of elements maximal within \(A\). Choose an order-preserving bijection \(f:P\to\{1,\ldots,n\}\) uniformly from all linear extensions of \(P\), and define \(h_P(x)=\mathbb{E}[f(x)]\).
