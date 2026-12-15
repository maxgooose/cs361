% 01_logic_programs.pl
% Slides 7, 10, 12, 20, 26

% Slides 7, 10 and 12 are formulas on the slides, I wrote them as Prolog clauses.
% Slides 7 and 10: Socrates
mortal(X) :- man(X).
man(socrates).

% Slide 12: resolution example
p(john, jim).
g(X, Z) :- p(X, Y), p(Y, Z).

% Slide 20: propositional program (the slide writes <- for :-)
e.
f.
b.
c :- a, b.
a :- e, f.
