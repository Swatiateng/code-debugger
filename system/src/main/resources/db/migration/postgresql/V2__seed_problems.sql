INSERT INTO problems (slug, title, description, constraints_text, difficulty) VALUES
('sum-two-numbers', 'Sum of Two Numbers', 'Read two integers and print their sum.', 'Two signed integers.', 'EASY'),
('reverse-string', 'Reverse a String', 'Read one line of text and print it in reverse.', 'One line of text.', 'EASY'),
('bubble-sort', 'Bubble Sort', 'Sort integers in ascending order using bubble sort.', 'An integer n followed by n integers.', 'EASY'),
('selection-sort', 'Selection Sort', 'Sort integers in ascending order using selection sort.', 'An integer n followed by n integers.', 'EASY'),
('insertion-sort', 'Insertion Sort', 'Sort integers in ascending order using insertion sort.', 'An integer n followed by n integers.', 'EASY'),
('merge-sort', 'Merge Sort', 'Sort integers in ascending order using merge sort.', 'An integer n followed by n integers.', 'MEDIUM'),
('quick-sort', 'Quick Sort', 'Sort integers in ascending order using quick sort.', 'An integer n followed by n integers.', 'MEDIUM'),
('binary-search', 'Binary Search', 'Find a target in a sorted array; print its zero-based index or -1.', 'n, n sorted integers, then target.', 'EASY'),
('first-occurrence', 'First Occurrence in a Sorted Array', 'Find the first zero-based index of a target, or print -1.', 'n, n sorted integers, then target.', 'MEDIUM'),
('search-insert-position', 'Search Insert Position', 'Find the target index or its sorted insertion position.', 'n, n sorted integers, then target.', 'EASY');

INSERT INTO problem_examples (problem_id, example_number, input_text, output_text, explanation)
SELECT p.id, 1, '5 5 1 4 2 8', '1 2 4 5 8', 'Print the values in ascending order.'
FROM problems p WHERE p.slug IN ('bubble-sort', 'selection-sort', 'insertion-sort', 'merge-sort', 'quick-sort')
AND NOT EXISTS (SELECT 1 FROM problem_examples e WHERE e.problem_id = p.id AND e.example_number = 1);
INSERT INTO problem_examples (problem_id, example_number, input_text, output_text, explanation)
SELECT p.id, 1, '2 3', '5', 'Add the two input integers.' FROM problems p WHERE p.slug = 'sum-two-numbers';
INSERT INTO problem_examples (problem_id, example_number, input_text, output_text, explanation)
SELECT p.id, 1, 'hello', 'olleh', 'Print the characters in reverse order.' FROM problems p WHERE p.slug = 'reverse-string';
INSERT INTO problem_examples (problem_id, example_number, input_text, output_text, explanation)
SELECT p.id, 1, '6 1 3 5 7 9 11 7', '3', 'The target 7 is at zero-based index 3.' FROM problems p WHERE p.slug = 'binary-search';
INSERT INTO problem_examples (problem_id, example_number, input_text, output_text, explanation)
SELECT p.id, 1, '7 1 2 2 2 4 7 9 2', '1', 'The first occurrence of 2 is at index 1.' FROM problems p WHERE p.slug = 'first-occurrence';
INSERT INTO problem_examples (problem_id, example_number, input_text, output_text, explanation)
SELECT p.id, 1, '4 1 3 5 6 2', '1', 'The value 2 belongs at index 1.' FROM problems p WHERE p.slug = 'search-insert-position';

INSERT INTO problem_test_cases (problem_id, input_text, expected_output, is_hidden)
SELECT p.id, c.input_text, c.expected_output, TRUE
FROM problems p JOIN (VALUES
 ('sum-two-numbers','2 3','5'), ('sum-two-numbers','-4 7','3'),
 ('reverse-string','hello','olleh'), ('reverse-string','two words','sdrow owt'),
 ('bubble-sort','5 5 1 4 2 8','1 2 4 5 8'), ('bubble-sort','6 3 -1 0 3 2 -5','-5 -1 0 2 3 3'),
 ('selection-sort','5 5 1 4 2 8','1 2 4 5 8'), ('insertion-sort','5 5 1 4 2 8','1 2 4 5 8'),
 ('merge-sort','5 5 1 4 2 8','1 2 4 5 8'), ('quick-sort','5 5 1 4 2 8','1 2 4 5 8'),
 ('binary-search','6 1 3 5 7 9 11 7','3'), ('binary-search','5 -8 -2 0 4 10 6','-1'),
 ('first-occurrence','7 1 2 2 2 4 7 9 2','1'), ('first-occurrence','4 1 3 5 7 2','-1'),
 ('search-insert-position','4 1 3 5 6 2','1'), ('search-insert-position','4 1 3 5 6 7','4')
) AS c(slug, input_text, expected_output) ON c.slug = p.slug;
