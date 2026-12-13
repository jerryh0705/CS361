% Pages 39-40. Load separately if experimenting with built-in names.
member(X,[X|_]).
member(X,[_|Y]) :- member(X,Y).
% Slide prints append([],X,X). and append1 for recursive clause.
% Corrected version uses append1 consistently.
append1([],X,X).
append1([H|T],Y,[H|Z]) :- append1(T,Y,Z).
