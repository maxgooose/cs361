% 01_logic_programs.pl
% Slides 7, 10, 12, 20 and 26: the logic programs of the first part.
% These slides write the clauses as formulas and with arrows
% (q <- p1,...,pn). Here they are in Prolog syntax: <- becomes :-
% and a fact is written without the arrow.
% Tests: tests/test_01_logic_programs.pl

% Slides 7 and 10: Aristotle syllogism.
%   man(x) -> mortal(x)
%   man(socrates)
%   goal to prove: mortal(socrates)
mortal(X) :- man(X).
man(socrates).

% Slide 12: resolution, example with variables.
%   p(john, jim)
%   not p(x,y) or not p(y,z) or g(x,z)
%   conclusion on the slide: not p(bob,z) or g(john,z)
% The second line is the rule g(x,z) <- p(x,y), p(y,z).
% With x = john and y = jim, what is left to prove is p(jim, z)
% (the slide writes bob there).
p(john, jim).
g(X, Z) :- p(X, Y), p(Y, Z).

% Slide 20: propositional logic program of 5 rules.
% The first 3 rules have an empty body, they are facts.
%   e <-
%   f <-
%   b <-
%   c <- a, b
%   a <- e, f
% Slide 26 proves c with it: <- c, then <- a, b, then <- e, f, b.
e.
f.
b.
c :- a, b.
a :- e, f.
