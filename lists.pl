traverse_list([]).

traverse_list([H|T]) :-
    write(H),
    nl,
    traverse_list(T).

list_length([],0).

list_length([_|T],Length) :-
    list_length(T,L),
    Length is L+1.

my_member(X,[X|_]).
my_member(X,[_|T]):-my_member(X,T).

add_first(X,List,[X|List]).

add_last(X,[],[X]).
add_last(X,[H|T],[H|R]):-
    add_last(X,T,R).

delete(X,[X|T],T).
delete(X,[H|T],[H|R]):-
    delete(X,T,R).

reverse_list([],[]).
reverse_list([H|T],R):-
    reverse_list(T,RT),
    add_last(H,RT,R).

list_sum([],0).
list_sum([H|T],Sum):-
    list_sum(T,S),
    Sum is H+S.

list_average(List,Average):-
  list_sum(List,Sum),
  list_length(List,Length),
  Average is Sum/Length.

list_max([H|T],Max):-
    max_acc(T,H,Max).

max_acc([],Max,Max).

max_acc([H|T],Current,Max):-
    NewMax is max(H,Current),
    max_acc(T,NewMax,Max).
