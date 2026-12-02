-- 2.4 Query Demonstrations 
-- ●	At least 6 queries with JOINs
-- 1.
SELECT a.first_name, a.last_name, c.club_name
FROM Athletes a
JOIN Athlete_Clubs ac ON a.athlete_id = ac.athlete_id
JOIN Clubs c ON ac.club_id = c.club_id;
-- This query connects athletes with their clubs using a bridge table, showing which athletes belong to which clubs.
 
-- 2.
SELECT a.first_name, a.last_name, e.event_name
FROM Athletes a
JOIN Registrations r ON a.athlete_id = r.athlete_id
JOIN Events e ON r.event_id = e.event_id;
-- This query shows which athletes are registered for which events.
 
-- 3.
SELECT a.first_name, a.last_name,
       (res.swim_time_sec + res.t1_time_sec + res.bike_time_sec + res.t2_time_sec + res.run_time_sec) AS total_time
FROM Athletes a
JOIN Registrations r ON a.athlete_id = r.athlete_id
JOIN Results res ON r.registration_id = res.registration_id;
-- This query calculates the total race time for each athlete by summing all race segments.
 
-- 4.
SELECT e.event_name, v.venue_name, v.water_type
FROM Events e
JOIN Venues v ON e.venue_id = v.venue_id;
-- This query displays events along with their locations and water type.
 
-- 5.
SELECT e.event_name, s.company_name, es.contribution_amount
FROM Events e
JOIN Event_Sponsors es ON e.event_id = es.event_id
JOIN Sponsors s ON es.sponsor_id = s.sponsor_id;
-- This query shows which sponsors support each event and how much they contribute.
 
-- 6.
SELECT a.first_name, a.last_name,
       SUM(p.penalty_time) AS total_penalty
FROM Athletes a
JOIN Registrations r ON a.athlete_id = r.athlete_id
LEFT JOIN Penalties p ON r.registration_id = p.registration_id
GROUP BY a.first_name, a.last_name;
-- This query calculates the total penalty time for each athlete. A LEFT JOIN is used to include athletes who did not receive any penalties.
 
-- 7.
SELECT s.company_name, e.event_name
FROM Sponsors s
RIGHT JOIN Event_Sponsors es ON s.sponsor_id = es.sponsor_id
RIGHT JOIN Events e ON es.event_id = e.event_id;
-- This query displays all events and their sponsors using RIGHT JOIN. It ensures that all events are included, even if they do not have sponsors.
 
-- 8.
SELECT a.first_name, a.last_name, e.event_name
FROM Athletes a
JOIN Registrations r ON a.athlete_id = r.athlete_id
JOIN Events e ON r.event_id = e.event_id
WHERE a.country LIKE 'Kazakhstan';
-- This query shows athletes from Kazakhstan and the events they participate in.
 
-- ●	At least 8 queries using aggregation functions (COUNT, AVG, SUM, MIN, MAX)
-- 1. 
SELECT status, COUNT(*) AS total_count
FROM Registrations
GROUP BY status;
-- This query provides an overview of the competition's progress by counting the number of athletes in each stage (Registered, Finished and so on).
 
-- 2.
SELECT country, COUNT(athlete_id) AS athlete_count
FROM Athletes
GROUP BY country
ORDER BY athlete_count DESC;
-- This query shows the distribution of athletes across different countries, sorted to display the most represented nations.
 
--3.
SELECT category_id,
       COUNT(*) AS total_athletes
FROM Registrations
GROUP BY category_id;
-- This query counts the number of athletes in each category based on their registrations.
 
-- 4.
SELECT specialization, 
       AVG(experience_years) AS avg_experience,
       MAX(experience_years) AS max_experience
FROM Coaches
GROUP BY specialization;
-- This query calculates the average and maximum years of experience for coaches within each specialization, helping to identify which coaching areas have the most senior experts.
 
-- 5.
SELECT water_type, 
       COUNT(venue_id) AS total_venues
FROM Venues
GROUP BY water_type;
-- This query provides locations that are broken down based on their water type (Lake, Ocean, Pool).
 
--6.
SELECT total_distance_type, 
       COUNT(event_id) AS event_count
FROM Events
GROUP BY total_distance_type;
-- This query counts the number of competitions for each distance type.
 
-- 7.
SELECT gender, COUNT(athlete_id) AS participant_count
FROM Athletes
GROUP BY gender;
-- This query calculates the gender distribution among all athletes in the database
 
-- 8.
SELECT MIN(swim_time_sec) AS fastest_swim, 
       MAX(swim_time_sec) AS slowest_swim, 
       AVG(swim_time_sec) AS average_swim_time
FROM Results;
-- This query provides a statistical summary of the swimming segment, showing the best, worst, and average times recorded across all results.
 
-- 9.
SELECT 
    AVG(swim_time_sec + t1_time_sec + bike_time_sec + t2_time_sec + run_time_sec) AS avg_total_time,
    MIN(swim_time_sec + t1_time_sec + bike_time_sec + t2_time_sec + run_time_sec) AS best_total_time,
    MAX(swim_time_sec + t1_time_sec + bike_time_sec + t2_time_sec + run_time_sec) AS worst_total_time
FROM Results;
-- This query calculates the average, fastest, and slowest total race times across all participants.
 
-- 10.
SELECT event_id, COUNT(*) AS total_participants
FROM Registrations
GROUP BY event_id
HAVING COUNT(*) > 5;
-- This query counts the number of participants in each event and filters the results to show only those events that have more than 5 participants.
 

-- ●	At least 4 queries with subqueries (must include at least 1 correlated subquery)
-- 1.
SELECT first_name, last_name, country
FROM Athletes
WHERE coach_id = (SELECT coach_id FROM Coaches ORDER BY experience_years DESC LIMIT 1);
-- This query identifies all athletes who are trained by the most experienced coach. The inner query finds the coach with the maximum years of experience, while the outer query retrieves information about athletes assigned to that coach.
 
-- 2.
SELECT e.event_name
FROM Events e
WHERE EXISTS (
    SELECT 1
    FROM Event_Sponsors es
    WHERE es.event_id = e.event_id
);
-- This query retrieves all events that have at least one sponsor.
 
--3.
SELECT e.event_name, 
	(SELECT COUNT(*)
	FROM Registrations r
	WHERE r.event_id = e.event_id AND r.status = 'Finished') AS finishers
FROM Events e;
-- This query counts the total number of participants who successfully finished the race and provides a clear view of completion rates for every competition in the database.
 
--4.
SELECT event_id, SUM(contribution_amount) AS funding
FROM Event_Sponsors
GROUP BY event_id
HAVING SUM(contribution_amount) > (SELECT AVG(contribution_amount) FROM Event_Sponsors);
-- This query identifies events that attracted more funding than the average sponsor contribution. It uses a subquery in the HAVING clause to compare the total amount per event against the average.
 
--5.
SELECT a.first_name, a.last_name, a.country
FROM Athletes a
WHERE NOT EXISTS (
	SELECT 1
	FROM Results res
	JOIN Registrations r ON res.registration_id = r.registration_id
	WHERE r.athlete_id = a.athlete_id
);
-- This correlated subquery identifies athletes who haven’t yet recorded any official race results. It filters for participants who are registered in the system but don’t have any result in Results table.
--6.
SELECT c.first_name, c.last_name
FROM Coaches c
WHERE (SELECT COUNT(*) FROM Athletes a WHERE a.coach_id = c.coach_id) = 0;
-- This correlated subquery identifies coaches who currently have no athletes assigned to them. In our database the result is empty since there is no such a coach.
-- 7.
SELECT a.first_name, a.last_name, (res.swim_time_sec + res.t1_time_sec + res.bike_time_sec + res.t2_time_sec + res.run_time_sec) AS total_time
FROM Athletes a
JOIN Registrations r ON a.athlete_id = r.athlete_id
JOIN Results res ON res.registration_id = r.registration_id
WHERE (res.swim_time_sec + res.t1_time_sec + res.bike_time_sec + res.t2_time_sec + res.run_time_sec) = (
	SELECT MIN (swim_time_sec + t1_time_sec + bike_time_sec + t2_time_sec + run_time_sec) 
	FROM Results);
-- This query uses subquery to identify the athlete who achieved fastest overall finish time across all competitions. The inner query finds the minimum sum of all five race segments and the outer query joins related tables to retrieve the winner’s name and total time.
 
-- 8.
SELECT c.first_name, c.last_name
FROM Coaches c
WHERE (
	SELECT AVG(res.run_time_sec)
	FROM Results res
	JOIN Registrations r ON res.registration_id = r.registration_id
     JOIN Athletes a ON r.athlete_id = a.athlete_id
	WHERE a.coach_id = c.coach_id) < (SELECT AVG(run_time_sec) FROM Results);
-- The correlated subquery finds coaches whose students run faster than the overall average. The inner query calculates the average run time for each specific coach’s team and compares it to the average time of all participants.
 
-- ●	At least 2 queries with both JOIN and aggregation combined
-- Finisher numbers per each event
SELECT e.event_name,
       COUNT(*) AS finishers
FROM Registrations reg
JOIN Events e ON reg.event_id = e.event_id
WHERE reg.status = 'Finished'
GROUP BY e.event_id
ORDER BY finishers DESC;
 
-- Total sponsor's amount + number of them
SELECT e.event_name,
       COUNT(es.sponsor_id) AS sponsors_count,
       SUM(es.contribution_amount) AS total_sponsorship
FROM Events e
JOIN Event_Sponsors es ON e.event_id = es.event_id
GROUP BY e.event_id
ORDER BY total_sponsorship DESC;
 
-- Athletes with penalty and penalty's time
SELECT a.first_name || ' ' || a.last_name AS athlete,
       COUNT(p.penalty_id) AS penalties,
       SUM(p.penalty_time) AS total_penalty_sec
FROM Penalties p
JOIN Registrations reg ON p.registration_id = reg.registration_id
JOIN Athletes a ON reg.athlete_id = a.athlete_id
GROUP BY a.athlete_id
ORDER BY total_penalty_sec DESC;
 
--clubs with a total number of athletes and registrations
SELECT cl.club_name,
       cl.city,
       COUNT(DISTINCT ac.athlete_id) AS members,
       COUNT(reg.registration_id) AS total_registrations
FROM Clubs cl
JOIN Athlete_Clubs ac ON cl.club_id = ac.club_id
JOIN Athletes a ON ac.athlete_id = a.athlete_id
LEFT JOIN Registrations reg ON a.athlete_id = reg.athlete_id
GROUP BY cl.club_id
ORDER BY total_registrations DESC;
 
--AVG time of coach's athletes
SELECT c.first_name || ' ' || c.last_name AS coach,
       ROUND(AVG(r.bike_time_sec) / 60.0, 1) AS avg_bike_min,
       COUNT(*) AS athlete_results
FROM Results r
JOIN Registrations reg ON r.registration_id = reg.registration_id
JOIN Athletes a ON reg.athlete_id = a.athlete_id
JOIN Coaches c ON a.coach_id = c.coach_id
GROUP BY c.coach_id
ORDER BY avg_bike_min;
 
--top 3 athletes by time on Kona
SELECT a.first_name || ' ' || a.last_name AS athlete,
       SUM(r.swim_time_sec + r.t1_time_sec +
           r.bike_time_sec + r.t2_time_sec +
           r.run_time_sec) AS total_sec
FROM Results r
JOIN Registrations reg ON r.registration_id = reg.registration_id
JOIN Athletes a ON reg.athlete_id = a.athlete_id
JOIN Events e ON reg.event_id = e.event_id
WHERE e.event_name = 'Ironman World Championship Kona'
  AND reg.status = 'Finished'
GROUP BY a.athlete_id
ORDER BY total_sec
LIMIT 3;
 
--DQ and DNF rate by each event
SELECT e.event_name,
       COUNT(*) AS total,
       SUM(CASE WHEN reg.status = 'DNF' THEN 1 ELSE 0 END) AS dnf,
       SUM(CASE WHEN reg.status = 'DQ'  THEN 1 ELSE 0 END) AS dq,
       ROUND(
         100.0 * SUM(CASE WHEN reg.status IN ('DNF','DQ')
                         THEN 1 ELSE 0 END) / COUNT(*), 1
       ) AS dropout_pct
FROM Registrations reg
JOIN Events e ON reg.event_id = e.event_id
GROUP BY e.event_id
ORDER BY dropout_pct DESC;
 
--MAX MIN AVG result by gender
SELECT a.gender,
       MIN(r.swim_time_sec) AS best_swim,
       MAX(r.swim_time_sec) AS worst_swim,
       ROUND(AVG(r.swim_time_sec), 0) AS avg_swim
FROM Results r
JOIN Registrations reg ON r.registration_id = reg.registration_id
JOIN Athletes a ON reg.athlete_id = a.athlete_id
WHERE reg.status = 'Finished'
GROUP BY a.gender;
 
--most experienced coaches and number of their athletes
SELECT c.first_name || ' ' || c.last_name AS coach,
       c.experience_years,
       COUNT(a.athlete_id) AS athletes_count,
       (SELECT ROUND(AVG(experience_years), 1)
        FROM Coaches) AS avg_exp_all_coaches
FROM Coaches c
LEFT JOIN Athletes a ON c.coach_id = a.coach_id
GROUP BY c.coach_id
HAVING experience_years > avg_exp_all_coaches
ORDER BY athletes_count DESC;