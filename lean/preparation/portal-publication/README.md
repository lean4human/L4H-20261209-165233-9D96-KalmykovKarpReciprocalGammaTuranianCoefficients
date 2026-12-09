# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kalmykov–Karp Conjecture 1 on positive reciprocal gamma Turánian coefficients

## Original statement

    For a sequence $(g_n)_{n\ge0}$ satisfying the hypotheses below, define the formal series
    $$
    g(\mu,x)=\sum_{n=0}^\infty g_n R(n+\mu)x^n,
    \qquad R(t)=\frac{1}{\Gamma(t)}.
    $$
    The reciprocal Gamma function $R$ takes the value zero at each nonpositive integer. Form the Turánian
    $$
    \Delta_{\mu,\alpha,\beta}(x)
     = g(\mu+\alpha,x)g(\mu+\beta,x)-g(\mu,x)g(\mu+\alpha+\beta,x).
    $$
    The coefficient in degree $m$ is given by the Cauchy product.
    $$
    [x^m]\Delta_{\mu,\alpha,\beta}(x)
    =\sum_{k=0}^{m} g_k g_{m-k}
    \left(R(k+\mu+\alpha)R(m-k+\mu+\beta)
          -R(k+\mu)R(m-k+\mu+\alpha+\beta)\right).
    $$
    For every such sequence and every admissible triple of real parameters, is this coefficient strictly positive for every integer $m\ge0$?

## Source or original work

    S. I. Kalmykov and D. B. Karp, Log-concavity for series in reciprocal gamma functions and applications, arXiv:1206.4814v1 (21 June 2012). §3, p. 9, Conjecture 1, the sentence beginning “Moreover”. Equation (20) and Theorem 2 on p. 8 give the series and its hypotheses. Theorem 2 treats the coefficient assertion when one shift equals one. The unweighted sum after Conjecture 1 is the coefficient for the constant unit sequence.

## Definitions and assumptions

    The sequence $(g_n)$ is real, nonnegative, and has at least one nonzero term. It satisfies $g_{n-1}g_{n+1}\le g_n^2$ for every integer $n\ge1$. The zero condition in §1 says that if $g_i=0$ then $g_j=0$ for every integer $j\ge i$.
    
    The parameters $\mu,\alpha,\beta$ are real and satisfy $\alpha,\beta>0$, $\mu\ge-1$, $\mu+\alpha\ge0$, $\mu+\beta\ge0$.
