CREATE TABLE nodes (point1 CHAR(1), point2 CHAR(1), cost INT, PRIMARY KEY (point1, point2));
INSERT INTO nodes (point1, point2, cost)
VALUES ('a', 'b', 10), 
('b', 'a', 10), 
('a', 'c', 15), 
('c', 'a', 15), 
('a', 'd', 20), 
('d', 'a', 20),
('d', 'b', 25), 
('b', 'd', 25),
('c', 'd', 30), 
('d', 'c', 30), 
('c', 'b', 35), 
('b', 'c', 35);

WITH RECURSIVE travel_ways AS (
  SELECT point2, cost AS total_cost, concat(point1, ',',point2) AS tour, 1 AS step FROM nodes WHERE point1 = 'a'
  UNION ALL
  SELECT n.point2, prev.total_cost + n.cost, concat(prev.tour, ',', n.point2), prev.step + 1 FROM travel_ways prev
  JOIN nodes n ON n.point1 = prev.point2
  WHERE prev.tour NOT LIKE '%' || n.point2 || '%' AND prev.step < 3
), return_trip AS (SELECT travel_ways.total_cost + nodes.cost AS total_cost, concat('{', travel_ways.tour, ',', nodes.point2 ,'}') AS tour
 FROM travel_ways JOIN nodes ON nodes.point1 = travel_ways.point2 AND nodes.point2 = 'a'
 WHERE travel_ways.step = 3)
SELECT total_cost, tour FROM return_trip
WHERE total_cost = (SELECT MIN(total_cost) FROM return_trip)
ORDER BY total_cost, tour;