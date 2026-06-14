/*Which bowler took the most wickets in the 2018 season*/
SELECT Player, Team, Wkts
FROM `priyasingh09.ipl_analysis.2018_bowlers`
ORDER BY Wkts DESC
LIMIT 1;

/*Which batsmen scored the most runs in the 2018 season while maintaining an average strike rate of at least 130*/
select Player,Team,Runs,SR
from `priyasingh09.ipl_analysis.2018_batsmen_new`
where SR >= 130
order by Runs desc
limit 1 ;

/* Which batsmen scored the most runs across both 2018 and 2019 seasons*/
SELECT Player, SUM(Runs) AS TotalRuns
FROM 
  (SELECT Player, Runs from `priyasingh09.ipl_analysis.2018_batsmen_new`
  UNION ALL
  SELECT Player, Runs FROM `priyasingh09.ipl_analysis.2019_batsmen`)

GROUP BY Player
ORDER BY TotalRuns DESC
LIMIT 5;

/* Which bowlers took the most wickets in the 2018 season while maintaining an economy rate of less than 7 runs per over*/
SELECT Player,Runs,Team,wkts,ER
from `priyasingh09.ipl_analysis.2018_bowlers`
where ER < 7
ORDER BY Wkts DESC

/*Which batsmen has hit the maximum number of boundaries in 2018, combining 4s and 6s*/
SELECT  Player, Team, `4s`, `6s`,
(`4s` + `6s`) AS TotalBoundaries
FROM `priyasingh09.ipl_analysis.2018_batsmen_new`
ORDER BY TotalBoundaries DESC
LIMIT 1;
/* Name the bowlers who have got 4 wickets haul in 2019.*/
select Player,Team,`4w`
from `priyasingh09.ipl_analysis.2019_bowlers_new`
where `4w` > 0
order by `4w` desc

/* Name 5 such bowlers who bowled the least number of overs in 2018*/
SELECT Player,Team,Overs
FROM `priyasingh09.ipl_analysis.2018_bowlers`
order by Overs asc
limit 5 ;

/*Which team scored the maximum number of runs in 2019*/
select Team,sum(Runs) as TotalRuns
from `priyasingh09.ipl_analysis.2019_batsmen`
group by Team
order by TotalRuns DESC
LIMIT 5 ;

/*Name the Batsmen who has hit maximum half centuries, both the years combined*/
SELECT Player, SUM(`50s`) AS TotalFifties
FROM (SELECT Player, `50s` FROM `priyasingh09.ipl_analysis.2018_batsmen_new`
UNION ALL
SELECT Player, `50s` FROM `priyasingh09.ipl_analysis.2019_batsmen`)
GROUP BY Player
ORDER BY TotalFifties DESC
LIMIT 1;

