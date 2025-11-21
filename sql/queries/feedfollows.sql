-- name: CreateFeedFollow :one

WITH temp AS (
    INSERT INTO feedfollows (id, user_id, feed_id, created_at, updated_at )
    VALUES (
        $1,
        $2,
        $3,
        $4,
        $5
    )
    RETURNING *
)
SELECT temp.*, f.name AS feed_name, u.name AS user_name FROM temp
JOIN feeds f
ON temp.feed_id = f.id
JOIN users u
ON temp.user_id = u.id;

-- name: GetFeedFollowsForUser :many

SELECT f.name AS feed_name, u.name AS user_name FROM feedfollows ff
JOIN feeds f
ON f.id = ff.feed_id
JOIN users u
ON ff.user_id = u.id
WHERE u.name = $1;

-- name: DeleteFeedFollow :one

DELETE FROM feedfollows
WHERE user_id = $1 
AND feed_id = $2
RETURNING *;