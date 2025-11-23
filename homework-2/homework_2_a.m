grades = input('Enter grades (vector): ');

adjustedGrades = grades;

m1 = grades < 5;
m2 = grades >= 5  & grades <= 8;
m3 = grades > 8   & grades <= 11;
m4 = grades > 11  & grades < 15;
m5 = grades >= 15 & grades <= 20;


adjustedGrades(m1) = 9;
adjustedGrades(m2) = 9.5;
adjustedGrades(m3) = 11;
adjustedGrades(m4) = grades(m4) + 1;
adjustedGrades(m5) = grades(m5) + 1.5;

% These two line make the grades 20 if higher
over = adjustedGrades > 20;
adjustedGrades(over) = 20;


disp(adjustedGrades)
