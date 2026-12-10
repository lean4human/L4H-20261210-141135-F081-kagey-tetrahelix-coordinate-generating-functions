# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kagey’s conjectured coordinate generating functions for the Boerdijk–Coxeter tetrahelix

## Original statement

    Take the Boerdijk–Coxeter tetrahelix in the specified vertex order. For $i\in\{x,y,z\}$, let $F_i(t)=\sum_{n=0}^{\infty}s_n v_{n,i}t^n$ be the ordinary generating series of the scaled $i$-coordinate. Prove the three identities in $\mathbb{Q}[[t]]$.
    
    $$F_x(t)=\frac{54t^6-84t^5-66t^4+23t^3+9t^2+t-1}{(3t-1)^2(9t^2+4t+1)}.$$
    
    $$F_y(t)=\frac{-54t^6+84t^5-90t^4+15t^3+3t^2+3t-1}{(3t-1)^2(9t^2+4t+1)}.$$
    
    $$F_z(t)=\frac{18t^5+26t^4-24t^3-5t^2+1}{27t^3+3t^2-t-1}.$$

## Source or original work

    Peter Kagey, The On-Line Encyclopedia of Integer Sequences (2026). OEIS A400216, A400217 and A400218, FORMULA, conjectured ordinary generating functions for the x-, y- and z-coordinates. A400216, OFFSET and COMMENTS give the indexing and scaling. EXAMPLE specifies the vertex order.

## Definitions and assumptions

    The ordered initial vertices are
    
    $$v_0=(-1,-1,-1),\quad v_1=(-1,1,1),\quad v_2=(1,-1,1),\quad v_3=(1,1,-1).$$
    
    For every integer $n\ge 0$, obtain $v_{n+4}$ by reflecting $v_n$ across the face through $v_{n+1},v_{n+2},v_{n+3}$. For this chain of regular tetrahedra the recurrence is
    
    $$v_{n+4}=\frac{2}{3}(v_{n+1}+v_{n+2}+v_{n+3})-v_n.$$
    
    Write $v_{n,i}$ for the coordinate of $v_n$ along axis $i$. The scaling factors are
    
    $$s_n=\begin{cases}1 & n\le 3,\\ 3^{n-3} & n\ge 4.\end{cases}$$
    
    The three denominators have constant terms $1,1,-1$, respectively.
