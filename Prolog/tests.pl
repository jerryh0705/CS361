:- consult(slides).
:- begin_tests(slides).
test(mortal_true) :- mortal(socrates).
test(mortal_false, [fail]) :- mortal(plato).
test(proposition) :- c.
test(proposition_a) :- a.
test(proposition_facts) :- e,f,b.
test(parent) :- p(edward7,george5).
test(parent_reverse, [fail]) :- p(george5,edward7).
test(grandparent, [nondet]) :- g(victoria,george5).
test(grandparent_all, [true(X == [george5])]) :- findall(Y,g(victoria,Y),X).
test(grandparent_elizabeth, [true(X == [george5])]) :- findall(Y,g(Y,elizabeth2),X).
test(grandparent_false, [fail]) :- g(victoria,elizabeth2).
test(likes_all, [true(X == [sue,tom])]) :- findall(Y,likes(mary,Y),X).
test(likes_reverse, [true(X == [john])]) :- findall(Y,likes(Y,mary),X).
test(likes_false, [fail]) :- likes(tom,mary).
test(f_zero, [true(X == 1),nondet]) :- f(0,X).
test(f_positive, [true(X == 5)]) :- f(3,X).
test(f_negative, [fail]) :- f(-1,_).
test(double_zero) :- g_double(0,0).
test(double_positive) :- g_double(5,10).
test(double_negative) :- g_double(-3,-6).
test(double_float) :- g_double(2.5,5.0).
test(speaks_all, [true(X == [russian,english])]) :- findall(L,speaks(mary,L),X).
test(talks_yes, [nondet]) :- talkswith(mary,bob).
test(talks_no, [fail]) :- talkswith(bob,allen).
test(talks_self, [fail]) :- talkswith(mary,mary).
test(talks_variable, [true(X == [mary])]) :- findall(Y,talkswith(Y,allen),X).
test(talks_pairs, [true(X == [allen-mary,bob-mary,mary-allen,mary-bob])]) :- findall(A-B,talkswith(A,B),X).
test(factorial_zero, [nondet]) :- factorial(0,1).
test(factorial_four, [nondet]) :- factorial(4,24).
test(factorial_ten, [nondet]) :- factorial(10,3628800).
test(factorial_negative, [fail]) :- factorial(-1,_).
test(factorial_range, [true(X == [1,1,2,6,24,120,720])]) :- findall(R,(between(0,6,N),factorial(N,R)),X).
test(fib_zero, [nondet]) :- fib(0,1).
test(fib_one, [nondet]) :- fib(1,1).
test(fib_negative, [fail]) :- fib(-1,_).
test(fib_range, [true(X == [1,1,2,3,5,8,13,21,34,55,89])]) :- findall(R,(between(0,10,N),fib(N,R)),X).
test(member_head, [nondet]) :- member1(a,[a,b,c]).
test(member_tail, [nondet]) :- member1(c,[a,b,c]).
test(member_empty, [fail]) :- member1(a,[]).
test(member_missing, [fail]) :- member1(z,[a,b]).
test(member_duplicates, [true(X == [a,b,a])]) :- findall(Y,member1(Y,[a,b,a]),X).
test(append_example, [nondet]) :- append1([english,russian],[spanish],[english,russian,spanish]).
test(append_empty_left, [nondet]) :- append1([],[a],[a]).
test(append_empty_right, [nondet]) :- append1([a],[],[a]).
test(append_both_empty, [nondet]) :- append1([],[],[]).
test(append_splits, [true(X == [[]-[a,b],[a]-[b],[a,b]-[]])]) :- findall(A-B,append1(A,B,[a,b]),X).
test(append_wrong, [fail]) :- append1([a],[b],[b,a]).
test(cut_zero, [true(X == [1])]) :- findall(Y,f_cut(0,Y),X).
test(cut_positive) :- f_cut(2,5).
test(cut_negative) :- f_cut(-2,5).
test(sort_slide) :- bsort([5,2,3,1],[1,2,3,5]).
test(sort_empty) :- bsort([],[]).
test(sort_single) :- bsort([7],[7]).
test(sort_sorted) :- bsort([1,2,3],[1,2,3]).
test(sort_reverse) :- bsort([4,3,2,1],[1,2,3,4]).
test(sort_duplicates) :- bsort([3,1,3,1],[1,1,3,3]).
test(sort_negative) :- bsort([0,-3,2,-1],[-3,-1,0,2]).
test(sort_wrong, [fail]) :- bsort([3,1],[3,1]).
test(sort_exhaustive) :- forall((between(0,4,N),length(L,N),maplist(between(-2,2),L)), (msort(L,S),findall(R,bsort(L,R),[S]))).
test(unification) :- brotherof(john,X)=brotherof(Y,bill), X==bill,Y==john.
test(unification_fail, [fail]) :- brotherof(john,bill)=brotherof(john,mary).
test(identity) :- b=b.
test(arithmetic) :- X is 4+5, X==9, Y is sin(pi/2), abs(Y-1)<0.000001.
test(comparisons) :- 2=:=2.0, 2\==2.0, 2=\=3, 3>2, 2<3, 3>=3, 2=<2.
test(types) :- var(_X), nonvar(3), integer(3), float(2.5), number(5), atom(hello), string("Hello").
test(built_in_append, [nondet]) :- append([a],[b],[a,b]).
test(built_in_length) :- length([a,b],2).
test(built_in_reverse) :- reverse([a,b],[b,a]).
test(built_in_member, [nondet]) :- member(b,[a,b]).
test(built_in_sort) :- sort([3,1,3,2],[1,2,3]).
:- end_tests(slides).
