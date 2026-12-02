/*

NAME:       MyFC_Questions.sql
PURPOSE:    Answer business questions for the MyFC community dataset.



Ver     Date         Author                    Description
-----   ----------   ----------------------    -----------------------------------------
1.0     12/02/2026   Beni-sege T. Boubote      This is the script of the first community 

RUNTIME:
Xm Xs

NOTES:
This script contains answers to business questions related to the MyFC
community dataset. Questions created by other students are credited to
their original authors.
****************************************************************************************
*/

-- Q1: Which three teams have the highest total player salary expenditures?
-- Author: Collin Simbarashe Horomba

-- A1: The original question asked which three product categories generated
-- the most sales revenue. In the MyFC dataset, this query identifies the
-- three teams with the highest total player salary expenses.
SELECT TOP 3
      t_id,
       COUNT(*) AS PlayerCount
FROM dbo.tblPlayerDim
GROUP BY t_id
ORDER BY PlayerCount DESC;

---- Q2: How many players are registered in the club?
-- Author: Beni-sege T. Boubote

-- A2: This query returns the total number of players
-- stored in the player dimension table.

SELECT COUNT(*) AS TotalPlayers
FROM dbo.tblPlayerDim;

--Q3: What are the jersey numbers assigned to players?
--Author: Beni-sege T. Boubote

-- A3: This query lists player names and their
-- corresponding jersey numbers.

SELECT
       pl_name,
       pl_num
FROM dbo.tblPlayerDim
ORDER BY pl_num;

-- Q4: How many players belong to each team?
-- Author: Beni-sege T. Boubote

-- A4: This query groups players by team and
-- counts the number of players on each team.

SELECT
       t_id,
       COUNT(*) AS NumberOfPlayers
FROM dbo.tblPlayerDim
GROUP BY t_id
ORDER BY NumberOfPlayers DESC;

