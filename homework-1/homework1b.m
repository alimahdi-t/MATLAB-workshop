% sample input -> [10 20 14;12 18 5; 17 10 12; 6 3 9]

grades = input('Enter grades matrix: ');
[number_of_student, m] = size(grades);

%--------------------------------------------------

% 1: Number of Students
fprintf('\nStudent Count: %d\n', number_of_student);
fprintf('-------------------------------\n');

%--------------------------------------------------

% 2: Weighted average of each student

credits = [3 3 2];
totalCredits = sum(credits);


weightedGrades = zeros(number_of_student, 3);

for i = 1:number_of_student
    weightedGrades(i,1) = grades(i,1) * credits(1);
    weightedGrades(i,2) = grades(i,2) * credits(2);
    weightedGrades(i,3) = grades(i,3) * credits(3);
end


weightedSum = sum(weightedGrades, 2);

% GPA for each student
studentGPA = weightedSum / totalCredits;


for i = 1:number_of_student
    fprintf('Student %d GPA: %.2f\n', i, studentGPA(i));
end
fprintf('-------------------------------\n');

%--------------------------------------------------

% 3: Average of each course grades
avgCourse1 = mean(grades(:,1));
fprintf('Average of course 1: %.2f\n', avgCourse1);

avgCourse2 = mean(grades(:,2));
fprintf('Average of course 2: %.2f\n', avgCourse2);

avgCourse3 = mean(grades(:,3));
fprintf('Average of course 3: %.2f\n', avgCourse3);
fprintf('-------------------------------\n');

%--------------------------------------------------

% 4: Find class average
classAverage = mean(studentGPA);
fprintf('Class Average GPA: %.4f\n', classAverage);
fprintf('-------------------------------\n');

%--------------------------------------------------

% 5: average of grades below 10 for each course
below10_course1 = grades(grades(:,1) < 10, 1);
if isempty(below10_course1)
    avgBelow10_course1 = NaN;
else
    avgBelow10_course1 = mean(below10_course1);
end
fprintf('Average of course 1 - grade less than 10: %.2f\n', avgBelow10_course1);

% Average of course 2 for students with grade < 10
below10_course2 = grades(grades(:,2) < 10, 2);
if isempty(below10_course2)
    avgBelow10_course2 = NaN;
else
    avgBelow10_course2 = mean(below10_course2);
end
fprintf('Average of course 2 - grade less than 10: %.2f\n', avgBelow10_course2);

% Average of course 3 for students with grade < 10
below10_course3 = grades(grades(:,3) < 10, 3);
if isempty(below10_course3)
    avgBelow10_course3 = NaN;
else
    avgBelow10_course3 = mean(below10_course3);
end
fprintf('Average of course 3 - grade less than 10: %.2f\n', avgBelow10_course3);




