-- SectorFlow Distributed
-- Analytics queries for an individual shard

-- 1. Sales statistics by sector

SELECT
    s.id AS sector_id,
    s.capacity,
    s.remaining,
    s.capacity - s.remaining AS tickets_sold,
    COALESCE(SUM(o.total), 0) AS revenue
FROM sectors s
LEFT JOIN orders o
    ON s.id = o.sector
    AND o.status = 'sold'
GROUP BY s.id, s.capacity, s.remaining
ORDER BY revenue DESC;


-- 2. Sector occupancy percentage

SELECT
    id AS sector_id,
    capacity,
    remaining,
    ROUND(
        (capacity - remaining) * 100.0 / capacity,
        2
    ) AS occupancy_percentage
FROM sectors
ORDER BY occupancy_percentage DESC;


-- 3. Order statistics by status

SELECT
    status,
    COUNT(*) AS total_orders,
    SUM(qty) AS total_tickets,
    SUM(total) AS total_amount
FROM orders
GROUP BY status;


-- 4. Pending and published events

SELECT
    CASE
        WHEN sent = 1 THEN 'Published'
        ELSE 'Pending'
    END AS event_status,
    COUNT(*) AS event_count
FROM outbox
GROUP BY sent;


-- 5. Inventory consistency verification

SELECT
    s.id AS sector_id,
    s.capacity,
    s.remaining,
    COALESCE(SUM(o.qty), 0) AS active_tickets,
    CASE
        WHEN s.remaining + COALESCE(SUM(o.qty), 0)
             = s.capacity
        THEN 'CONSISTENT'
        ELSE 'INCONSISTENT'
    END AS consistency_status
FROM sectors s
LEFT JOIN orders o
    ON s.id = o.sector
    AND o.status = 'sold'
GROUP BY s.id, s.capacity, s.remaining
ORDER BY s.id;