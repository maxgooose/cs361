% 02_royal_family.pl
% Slides 21, 22, 27 and 28: logic program with variables
% (the British royal family).
% Tests: tests/test_02_royal_family.pl

% Slide 21: 6 rules. The first 5 have an empty body, they are facts.
%   p(X, Y): X is a parent of Y
%   g(X, Y): X is a grandparent of Y, there is a Z such that
%            X is the parent of Z and Z the parent of Y
% The slide writes them with <- (for example p(edward7, george5) <-).
p(edward7, george5).
p(victoria, edward7).
p(alexandra, george5).
p(george6, elizabeth2).
p(george5, george6).
g(X,Y) :- p(X,Z), p(Z,Y).

% Slides 22 and 27: the goal g(victoria, george5).
% It is reduced to p(victoria, edward7), p(edward7, george5).
% Slide 28: the goal g(victoria, X), all the grandchildren of Victoria.
