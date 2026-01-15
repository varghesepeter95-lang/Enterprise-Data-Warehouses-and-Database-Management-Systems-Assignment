CREATE INDEX idx_lastname ON Students(LastName);



SELECT tablename, indexname, indexdef 
FROM pg_indexes 
WHERE tablename = 'students';