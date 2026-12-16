-- Resolve conflicting hire limits
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.hireterms (id TEXT PRIMARY KEY, topic TEXT, days BIGINT);

INSERT INTO unishop.hireterms VALUES ('A', 'violin', 5), ('B', 'violin', 8), ('C', 'cello', 7);

SELECT id, days
FROM unishop.hireterms
WHERE topic = 'violin'
ORDER BY id;

SELECT COUNT(DISTINCT days) AS versions
FROM unishop.hireterms
WHERE topic = 'violin';
