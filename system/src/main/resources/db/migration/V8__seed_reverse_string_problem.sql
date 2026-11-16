INSERT INTO problems (slug, title, description, constraints_text, difficulty)
SELECT 'reverse-string',
       'Reverse a String',
       'Read a line of text and print it in reverse.',
       'Input contains one line of text.',
       'EASY'
WHERE NOT EXISTS (
    SELECT 1 FROM problems WHERE slug = 'reverse-string'
);

INSERT INTO problem_examples (problem_id, example_number, input_text, output_text, explanation)
SELECT problem.id, 1, 'hello', 'olleh', 'Print the characters in reverse order.'
FROM problems problem
WHERE problem.slug = 'reverse-string'
  AND NOT EXISTS (
      SELECT 1
      FROM problem_examples example
      WHERE example.problem_id = problem.id
        AND example.example_number = 1
  );

INSERT INTO problem_test_cases (problem_id, input_text, expected_output, is_hidden)
SELECT problem.id, cases.input_text, cases.expected_output, TRUE
FROM problems problem
JOIN (
    SELECT 'hello' AS input_text, 'olleh' AS expected_output UNION ALL
    SELECT 'a', 'a' UNION ALL
    SELECT 'two words', 'sdrow owt' UNION ALL
    SELECT '12345', '54321' UNION ALL
    SELECT 'racecar', 'racecar'
) cases
LEFT JOIN problem_test_cases existing
  ON existing.problem_id = problem.id
 AND existing.input_text = cases.input_text
 AND existing.expected_output = cases.expected_output
WHERE problem.slug = 'reverse-string'
  AND existing.id IS NULL;
