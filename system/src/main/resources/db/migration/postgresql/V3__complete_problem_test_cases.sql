-- Keep the database catalog aligned with the problems currently offered by the frontend.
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
('search-insert-position', 'Search Insert Position', 'Find the target index or its sorted insertion position.', 'n, n sorted integers, then target.', 'EASY')
ON CONFLICT (slug) DO UPDATE SET slug = EXCLUDED.slug;

-- Add test cases only when the same input/expected-output pair is not already present.
INSERT INTO problem_test_cases (problem_id, input_text, expected_output, is_hidden)
SELECT problem.id, cases.input_text, cases.expected_output, TRUE
FROM problems problem
JOIN (
    SELECT 'sum-two-numbers' AS slug, '2 3' AS input_text, '5' AS expected_output UNION ALL
    SELECT 'sum-two-numbers', '-4 7', '3' UNION ALL
    SELECT 'sum-two-numbers', '0 0', '0' UNION ALL
    SELECT 'sum-two-numbers', '100000 250000', '350000' UNION ALL
    SELECT 'sum-two-numbers', '-12 -8', '-20' UNION ALL
    SELECT 'sum-two-numbers', '999999999 1', '1000000000' UNION ALL
    SELECT 'reverse-string', 'hello', 'olleh' UNION ALL
    SELECT 'reverse-string', 'a', 'a' UNION ALL
    SELECT 'reverse-string', 'two words', 'sdrow owt' UNION ALL
    SELECT 'reverse-string', '12345', '54321' UNION ALL
    SELECT 'reverse-string', 'racecar', 'racecar' UNION ALL
    SELECT 'bubble-sort', '5 5 1 4 2 8', '1 2 4 5 8' UNION ALL
    SELECT 'bubble-sort', '6 3 -1 0 3 2 -5', '-5 -1 0 2 3 3' UNION ALL
    SELECT 'bubble-sort', '1 42', '42' UNION ALL
    SELECT 'bubble-sort', '4 7 7 7 7', '7 7 7 7' UNION ALL
    SELECT 'selection-sort', '5 5 1 4 2 8', '1 2 4 5 8' UNION ALL
    SELECT 'selection-sort', '6 3 -1 0 3 2 -5', '-5 -1 0 2 3 3' UNION ALL
    SELECT 'selection-sort', '1 42', '42' UNION ALL
    SELECT 'selection-sort', '4 7 7 7 7', '7 7 7 7' UNION ALL
    SELECT 'insertion-sort', '5 5 1 4 2 8', '1 2 4 5 8' UNION ALL
    SELECT 'insertion-sort', '6 3 -1 0 3 2 -5', '-5 -1 0 2 3 3' UNION ALL
    SELECT 'insertion-sort', '1 42', '42' UNION ALL
    SELECT 'insertion-sort', '4 7 7 7 7', '7 7 7 7' UNION ALL
    SELECT 'merge-sort', '5 5 1 4 2 8', '1 2 4 5 8' UNION ALL
    SELECT 'merge-sort', '6 3 -1 0 3 2 -5', '-5 -1 0 2 3 3' UNION ALL
    SELECT 'merge-sort', '1 42', '42' UNION ALL
    SELECT 'merge-sort', '4 7 7 7 7', '7 7 7 7' UNION ALL
    SELECT 'quick-sort', '5 5 1 4 2 8', '1 2 4 5 8' UNION ALL
    SELECT 'quick-sort', '6 3 -1 0 3 2 -5', '-5 -1 0 2 3 3' UNION ALL
    SELECT 'quick-sort', '1 42', '42' UNION ALL
    SELECT 'quick-sort', '4 7 7 7 7', '7 7 7 7' UNION ALL
    SELECT 'binary-search', '6 1 3 5 7 9 11 7', '3' UNION ALL
    SELECT 'binary-search', '5 -8 -2 0 4 10 6', '-1' UNION ALL
    SELECT 'binary-search', '0 5', '-1' UNION ALL
    SELECT 'binary-search', '1 42 42', '0' UNION ALL
    SELECT 'first-occurrence', '7 1 2 2 2 4 7 9 2', '1' UNION ALL
    SELECT 'first-occurrence', '5 -3 0 4 8 12 8', '3' UNION ALL
    SELECT 'first-occurrence', '4 1 3 5 7 2', '-1' UNION ALL
    SELECT 'first-occurrence', '0 9', '-1' UNION ALL
    SELECT 'search-insert-position', '4 1 3 5 6 2', '1' UNION ALL
    SELECT 'search-insert-position', '4 1 3 5 6 5', '2' UNION ALL
    SELECT 'search-insert-position', '4 1 3 5 6 7', '4' UNION ALL
    SELECT 'search-insert-position', '4 1 3 5 6 0', '0' UNION ALL
    SELECT 'search-insert-position', '0 10', '0'
) cases ON cases.slug = problem.slug
LEFT JOIN problem_test_cases existing
  ON existing.problem_id = problem.id
 AND existing.input_text = cases.input_text
 AND existing.expected_output = cases.expected_output
WHERE existing.id IS NULL;
