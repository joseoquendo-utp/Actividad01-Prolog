es_un_arma(misil).
es_pais_hostil(corea_sur).
es_pais_hostil(rusia).

es_estadounidense(col_west).
es_estadounidense(gen_jhon).

es_vendido(misil, col_west, rusia).

es_un_crimen(X,Y):-
    es_vendido(Y,X,Z),
    es_estadounidense(X),
    es_un_arma(Y),
    es_pais_hostil(Z).

es_un_criminal(X):-es_un_crimen(X,Y), es_un_arma(Y).