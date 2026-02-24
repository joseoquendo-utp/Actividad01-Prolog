americano(west).

enemigo(corea_sur, estados_unidos).
hostil(X) :- enemigo(X, estados_unidos).

misil(m1).

posee(corea_sur, m1).

arma(X) :- misil(X).

vende(west, m1, corea_sur).

criminal(X) :-
    americano(X),
    vende(X, Arma, Pais),
    arma(Arma),
    hostil(Pais).
