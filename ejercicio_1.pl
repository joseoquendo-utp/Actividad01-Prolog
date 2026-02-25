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


hombre(abraham).
hombre(homero).
hombre(herbert).
hombre(bart).
hombre(clancy).

mujer(mona).
mujer(marge).
mujer(lisa).
mujer(maggie).
mujer(patty).
mujer(selma).
mujer(jacqueline).
mujer(ling).



es_hijo_de(X, Y) :-
    hombre(X),
    es_padre_de(Y, X).

es_hijo_de(X, Y) :-
    hombre(X),
    es_madre_de(Y, X).

es_hija_de(X, Y) :-
    mujer(X),
    es_padre_de(Y, X).

es_hija_de(X, Y) :-
    mujer(X),
    es_madre_de(Y, X).



es_abuelo_de(X, Y) :-
    hombre(X),
    es_padre_de(X, P),
    es_padre_de(P, Y).

es_abuelo_de(X, Y) :-
    hombre(X),
    es_padre_de(X, P),
    es_madre_de(P, Y).

es_abuela_de(X, Y) :-
    mujer(X),
    es_madre_de(X, M),
    es_padre_de(M, Y).

es_abuela_de(X, Y) :-
    mujer(X),
    es_madre_de(X, M),
    es_madre_de(M, Y).



es_nieto_de(X, Y) :-
    hombre(X),
    es_abuelo_de(Y, X).

es_nieto_de(X, Y) :-
    hombre(X),
    es_abuela_de(Y, X).

es_nieta_de(X, Y) :-
    mujer(X),
    es_abuelo_de(Y, X).

es_nieta_de(X, Y) :-
    mujer(X),
    es_abuela_de(Y, X).


son_padres_de(Hijo, Padre, Madre) :-
    es_padre_de(Padre, Hijo),
    es_madre_de(Madre, Hijo).


son_hermanos(X, Y) :-
    hombre(X),
    hombre(Y),
    es_padre_de(P, X),
    es_padre_de(P, Y),
    X \= Y.

son_hermanas(X, Y) :-
    mujer(X),
    mujer(Y),
    es_padre_de(P, X),
    es_padre_de(P, Y),
    X \= Y.


es_tio_de(X, Y) :-
    hombre(X),
    es_padre_de(P, Y),
    son_hermanos(X, P).

es_tio_de(X, Y) :-
    hombre(X),
    es_madre_de(P, Y),
    son_hermanos(X, P).

es_tia_de(X, Y) :-
    mujer(X),
    es_padre_de(P, Y),
    son_hermanas(X, P).

es_tia_de(X, Y) :-
    mujer(X),
    es_madre_de(P, Y),
    son_hermanas(X, P).