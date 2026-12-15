% 02_royal_family.pl
% Slides 21, 22, 27, 28

% Slide 21: royal family, p is parent and g is grandparent
p(edward7, george5).
p(victoria, edward7).
p(alexandra, george5).
p(george6, elizabeth2).
p(george5, george6).
g(X,Y) :- p(X,Z), p(Z,Y).
