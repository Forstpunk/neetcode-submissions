-- Write your query below
SELECT
    LEAST(from_id, to_id) AS person1,
    GREATEST(from_id, to_id) AS person2,
    count(*) as call_count,
    sum(duration) as total_duration
FROM calls
GROUP BY
    LEAST(from_id, to_id),
    GREATEST(from_id, to_id)

