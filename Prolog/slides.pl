% Pages 7, 10: Aristotle syllogism (translated from logic notation).
man(socrates).
mortal(X) :- man(X).

% Pages 20, 26: propositional logic program.
e.
f.
b.
c :- a,b.
a :- e,f.

% Pages 21, 27-28: royal family.
p(edward7,george5).
p(victoria,edward7).
p(alexandra,george5).
p(george6,elizabeth2).
p(george5,george6).
g(X,Y) :- p(X,Z),p(Z,Y).

% Pages 29-30: likes.
likes(john,mary).
likes(mary,sue).
likes(mary,tom).

% Page 33: explicit definitions.
f(0,1).
f(X,5) :- X>0.
g_double(X,Y) :- Y is 2*X.

% Page 34: languages and recursive definitions.
speaks(allen,russian).
speaks(bob,english).
speaks(mary,russian).
speaks(mary,english).
talkswith(Person1,Person2) :- speaks(Person1,L), speaks(Person2,L), Person1 \= Person2.

factorial(0,1).
factorial(N,Result) :- N>0, M is N-1,
    factorial(M,SubResult), Result is N*SubResult.

fib(0,1).
fib(1,1).
fib(N,R) :- N>1, N1 is N-1, N2 is N-2, fib(N1,R1),
    fib(N2,R2), R is R1+R2.

% Page 39: renamed to avoid shadowing the built-in member/2.
member1(X,[X|_]).
member1(X,[_|Y]) :- member1(X,Y).

% Page 40: original base clause is append([],X,X).
% The recursive clause uses append1; make both clauses consistent.
append1([],X,X).
append1([H|T],Y,[H|Z]) :- append1(T,Y,Z).

% Page 41: alternate f/2 with cut, renamed to keep it separate.
f_cut(0,1) :- !.
f_cut(_,5).

% Page 42: bubble sort, using built-in append/3 as on the slide.
bsort(L,S) :- append(U,[A,B|V],L), B<A, !,
    append(U,[B,A|V],M), bsort(M,S).
bsort(L,L).
