% Bil-395 Assignment 2 – Part 2: Family Relationship System (Prolog)
% Melih Türker

% FACTS

% 1. Nesilden 2. Nesile
parent(hasan, ahmet).
parent(hatice, ahmet).
parent(hasan, zeynep).
parent(hatice, zeynep).
parent(hasan, mustafa).
parent(hatice, mustafa).

% 2. Nesilden 3. Nesile
parent(ahmet, mehmet).
parent(ayse, mehmet).
parent(ahmet, burak).
parent(ayse, burak).
parent(zeynep, can).
parent(kemal, can).
parent(zeynep, derya).
parent(kemal, derya).
parent(mustafa, emre).
parent(elif, emre).

% 3. Nesilden 4. Nesile
parent(mehmet, ali).
parent(fatma, ali).
parent(mehmet, veli).
parent(fatma, veli).

% Cinsiyetler
male(hasan).
male(ahmet).
male(mustafa).
male(kemal).
male(mehmet).
male(burak).
male(can).
male(emre).
male(ali).
male(veli).

female(hatice).
female(ayse).
female(zeynep).
female(elif).
female(derya).
female(fatma).

% Rules

% mother(X, Y) 
mother(X, Y) :- parent(X, Y), female(X).

% father(X, Y) 
father(X, Y) :- parent(X, Y), male(X).

% sibling(X, Y)
sibling(X, Y) :- parent(P, X), parent(P, Y), X \= Y.

% grandparent(X, Y)
grandparent(X, Y) :- parent(X, Z), parent(Z, Y).

% ancestor(X, Y)
ancestor(X, Y) :- parent(X, Y).
ancestor(X, Y) :- parent(X, Z), ancestor(Z, Y).

% cousin(X, Y)
cousin(X, Y) :- parent(A, X), parent(B, Y), sibling(A, B), X \= Y.

% grandchild(X, Y)
grandchild(X, Y) :- grandparent(Y, X).

% all_cousins(X, List)
all_cousins(X, List) :- setof(Y, cousin(Y, X), List), !.
all_cousins(_, []). % kuzen yoksa boş liste döner
