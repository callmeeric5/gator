-- name: CreateFeed :one

INSERT INTO feeds (id, name, url, user_id, created_at, updated_at)
VALUES (
    $1,
    $2,
    $3,
    $4,
    $5,
    $6
)
RETURNING *;


-- name: ListFeeds :many

SELECT f.id, f.name, f.url, u.name as user_name from feeds f
JOIN users u
ON f.user_id = u.id;


-- name: GetFeed :one

SELECT * FROM feeds WHERE url = $1;