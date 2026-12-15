% Slide 41: the version of f with the cut exactly as it is written.
% SWI-Prolog gives a syntax error for the second line: a body is
% expected after :- and there is none.
f(0,1) :- !.
f(X,5) :-.
