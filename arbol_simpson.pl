es_padre_de(abraham, homero).
es_padre_de(abraham, herbert).
es_padre_de(homero, bart).
es_padre_de(homero, lisa).
es_padre_de(homero, maggie).
es_padre_de(clancy, marge).
es_padre_de(clancy, patty).
es_padre_de(clancy, selma).

es_madre_de(mona, homero).
es_madre_de(mona, herbert).
es_madre_de(jacqueline, marge).
es_madre_de(jacqueline, patty).
es_madre_de(jacqueline, selma).
es_madre_de(marge, bart).
es_madre_de(marge, lisa).
es_madre_de(marge, maggie).
es_madre_de(selma, ling).

es_hijo_de(X, Y) :- es_padre_de(Y, X).
es_hijo_de(X, Y) :- es_madre_de(Y, X).
es_hija_de(X, Y) :- es_padre_de(Y, X).
es_hija_de(X, Y) :- es_madre_de(Y, X).

es_abuelo_de(X, Y) :-
    es_padre_de(X, P),
    es_padre_de(P, Y).
es_abuelo_de(X, Y) :-
    es_padre_de(X, P),
    es_madre_de(P, Y).
es_abuela_de(X, Y) :-
    es_madre_de(X, M),
    es_madre_de(M, Y).
es_abuela_de(X, Y) :-
    es_madre_de(X, M),
    es_padre_de(M, Y).

es_nieto(X, Y) :-
    es_abuelo_de(Y, X).
es_nieto(X, Y) :-
    es_abuela_de(Y, X).
es_nieta(X, Y) :-
    es_abuelo_de(Y, X).
es_nieta(X, Y) :-
    es_abuela_de(Y, X).

son_padres_de(X, Y, Z) :- 
    es_padre_de(Y, X), 
    es_madre_de(Z, X).
son_hermanos(X, Y) :- 
    es_hijo_de(X, P),
    es_hijo_de(Y, P).
son_hermanas(X, Y) :- 
    es_hija_de(X, P),
    es_hija_de(Y, P).

es_tio_de(X, Y) :- 
    es_hijo_de(Y, P),
    son_hermanos(P, X).
es_tia_de(X, Y) :- 
    es_hijo_de(Y, P),
    son_hermanos(P, X).