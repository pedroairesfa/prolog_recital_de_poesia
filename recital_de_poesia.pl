/*Racha cuca: Recital de Poesia
Link: https://rachacuca.com.br/logica/problemas/recital-de-poesia
Aluno: Pedro Aires Ferreira da Silva Arantes
Matrícula: 12221ECP002*/

racha(Sol) :-
    Sol = recital(_,_,_,_,_),

/*Quem gosta de suco de Maracujá está em uma das pontas*/
    suco(A,maracuja),
    uma_das_pontas(A,Sol),

/*A menina do vestido Amarelo está em algum lugar à esquerda da menina que gosta de Pássaros.*/
    vestido(B,amarelo),
    algum_esquerda(B,B2,Sol),
    animal(B2,passaro),

/*A garota mais nova está exatamente à esquerda de quem vai recitar um poema do Drummond.*/
    idade(C,8),
    exatamente_esquerda(C,C2,Sol),
    poeta(C2,drummond),

/*Na primeira posição está a menina que recitará um poema do Guimarães Rosa.*/
    primeira_pos(D,Sol),
    poeta(D,guimaraes),

/*A menina do vestido Verde tem 9 anos.*/
    pessoa(E,Sol),
    vestido(E,verde),
    idade(E,9),

/*A menina que gosta de suco de Laranja está exatamente à esquerda de quem recitará um poema do Drummond.*/
    suco(F,laranja),
    exatamente_esquerda(F,F2,Sol),
    poeta(F2,drummond),

/*Márcia está em algum lugar à direita da garota do vestido Branco.*/
    nome(G,marcia),
    algum_direita(G,G2,Sol),
    vestido(G2,branco),

/*A garota que gosta de Gatos está na quarta posição.*/
    animal(H,gato),
    quarta_pos(H,Sol),

/*A menina de Amarelo está em algum lugar entre a que gosta de Cavalos e a Giovanna, nessa ordem.*/
    vestido(I,amarelo),
    algum_entre(I2,I,I3,Sol),
    animal(I2,cavalo),
    nome(I3,giovana),

/*A menina que gosta de suco de Uva está exatamente à esquerda da menina do vestido Azul.*/
    suco(J,uva),
    exatamente_esquerda(J,J2,Sol),
    vestido(J2,azul),

/*A menina do vestido Verde está em algum lugar à esquerda da Simone.*/
    vestido(K,verde),
    algum_esquerda(K,K2,Sol),
    nome(K2,simone),

/*A menina de Amarelo está ao lado da menina que gosta de Tartarugas.*/
    vestido(L,amarelo),
    ao_lado(L,L2,Sol),
    animal(L2,tartaruga),

/*Na segunda posição está a garota que gosta de suco de Limão.*/
    segunda_pos(M,Sol),
    suco(M,limao),

/*A garota do vestido Amarelo está em algum lugar à esquerda da que gosta de suco de Uva.*/
    vestido(N,amarelo),
    algum_esquerda(N,N2,Sol),
    suco(N2,uva),

/*A menina mais velha está em uma das pontas.*/
    idade(O,12),
    uma_das_pontas(O,Sol),

/*As meninas que gostam de suco de Limão e Manga estão lado a lado*/
    suco(P,limao),
    suco(P2,manga),
    ao_lado(P,P2,Sol),

/*A garota de 11 anos está exatamente à direita da menina de Verde.*/
    idade(Q,11),
    exatamente_direita(Q,Q2,Sol),
    vestido(Q2,verde),

/*A menina do vestido Vermelho está em algum lugar à esquerda de quem vai recitar um poema do Vinícius de Moraes.*/
    vestido(R,vermelho),
    algum_esquerda(R,R2,Sol),
    poeta(R2,moraes),

/*A menina que gosta de Gatos está ao lado da menina de 8 anos.*/
    animal(S,gato),
    ao_lado(S,S2,Sol),
    idade(S2,8),

/*A garota que recitará um poema do Olavo Bilac está em algum lugar à direita da menina de Amarelo.*/
    poeta(T,bilac),
    algum_direita(T,T2,Sol),
    vestido(T2,amarelo),

/*Giovanna está em algum lugar entre quem recitará um poema de Guimarães Rosa e a Janaina, nessa ordem.*/
    nome(U,giovana),
    algum_entre(U2,U,U3,Sol),
    poeta(U2,guimaraes),
    nome(U3,janaina),

/*A garota de 9 anos está em algum lugar entre a garota de 10 anos e a de 11 anos, nessa ordem*/
    idade(V,9),
    algum_entre(V2,V,V3,Sol),
    idade(V2,10),
    idade(V3,11),

/*Restrições de fechamento: faltou nome luana, animal cachorros, poeta mario de andrade*/
    pessoa(W,Sol),
    nome(W,luana),

    pessoa(X,Sol),
    animal(X,cachorro),

    pessoa(Y,Sol),
    poeta(Y,andrade).

/*Predicados*/
pessoa(X,recital(X,_,_,_,_)).
pessoa(X,recital(_,X,_,_,_)).
pessoa(X,recital(_,_,X,_,_)).
pessoa(X,recital(_,_,_,X,_)).
pessoa(X,recital(_,_,_,_,X)).

vestido(pessoa(X,_,_,_,_,_),X).
nome(pessoa(_,X,_,_,_,_),X).
poeta(pessoa(_,_,X,_,_,_),X).
idade(pessoa(_,_,_,X,_,_),X).
animal(pessoa(_,_,_,_,X,_),X).
suco(pessoa(_,_,_,_,_,X),X).

uma_das_pontas(X,recital(X,_,_,_,_)).
uma_das_pontas(X,recital(_,_,_,_,X)).

algum_direita(Y,X,recital(X,Y,_,_,_)).
algum_direita(Y,X,recital(X,_,Y,_,_)).
algum_direita(Y,X,recital(X,_,_,Y,_)).
algum_direita(Y,X,recital(X,_,_,_,Y)).
algum_direita(Y,X,recital(_,X,Y,_,_)).
algum_direita(Y,X,recital(_,X,_,Y,_)).
algum_direita(Y,X,recital(_,X,_,_,Y)).
algum_direita(Y,X,recital(_,_,X,Y,_)).
algum_direita(Y,X,recital(_,_,X,_,Y)).
algum_direita(Y,X,recital(_,_,_,X,Y)).

algum_esquerda(X,Y,Sol) :- algum_direita(Y,X,Sol).

exatamente_esquerda(X,Y,recital(X,Y,_,_,_)).
exatamente_esquerda(X,Y,recital(_,X,Y,_,_)).
exatamente_esquerda(X,Y,recital(_,_,X,Y,_)).
exatamente_esquerda(X,Y,recital(_,_,_,X,Y)).

exatamente_direita(Y,X,Sol) :- exatamente_esquerda(X,Y,Sol).

primeira_pos(X,recital(X,_,_,_,_)).
segunda_pos(X,recital(_,X,_,_,_)).
quarta_pos(X,recital(_,_,_,X,_)).

algum_entre(X,Y,Z,recital(X,Y,Z,_,_)).
algum_entre(X,Y,Z,recital(X,Y,_,Z,_)).
algum_entre(X,Y,Z,recital(X,Y,_,_,Z)).
algum_entre(X,Y,Z,recital(X,_,Y,Z,_)).
algum_entre(X,Y,Z,recital(X,_,Y,_,Z)).
algum_entre(X,Y,Z,recital(X,_,_,Y,Z)).
algum_entre(X,Y,Z,recital(_,X,Y,Z,_)).
algum_entre(X,Y,Z,recital(_,X,Y,_,Z)).
algum_entre(X,Y,Z,recital(_,X,_,Y,Z)).
algum_entre(X,Y,Z,recital(_,_,X,Y,Z)).

ao_lado(X,Y,recital(X,Y,_,_,_)).
ao_lado(X,Y,recital(Y,X,_,_,_)).
ao_lado(X,Y,recital(_,X,Y,_,_)).
ao_lado(X,Y,recital(_,Y,X,_,_)).
ao_lado(X,Y,recital(_,_,X,Y,_)).
ao_lado(X,Y,recital(_,_,Y,X,_)).
ao_lado(X,Y,recital(_,_,_,X,Y)).
ao_lado(X,Y,recital(_,_,_,Y,X)).

/*Solução:
Sol = 
recital(
pessoa(branco,luana,guimaraes,12,cavalo,manga),
pessoa(amarelo,marcia,andrade,10,cachorro,limao),
pessoa(vermelho,giovana,bilac,8,tartaruga,laranja),
pessoa(verde,janaina,drummond,9,gato,uva),
pessoa(azul,simone,moraes,11,passaro,maracuja)
)*/