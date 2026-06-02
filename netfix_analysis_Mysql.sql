create database netflix;
use netflix;

create table dataset(
	show_id VARCHAR(20),
	`type` VARCHAR(20),
    title VARCHAR(255),
    director TEXT,
    cast_members TEXT,
    country VARCHAR(255),
    date_added DATE,
    release_year INT,
    rating VARCHAR(20),
    duration VARCHAR(50),
    listed_in TEXT,
    description TEXT,
	`year` int,
	`month` varchar(10)
);

SET Global local_infile=1;
SHOW VARIABLES LIKE 'local_infile';
DESCRIBE dataset;

LOAD DATA LOCAL INFILE 'C:/Users/Admin/Desktop/New_folder_(4)/data analytics/netflix_analysis/netfilx.csv'
INTO TABLE dataset
CHARACTER SET latin1
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
show_id,
`type`,
title,
director,
cast_members,
country,
@date_added,
release_year,
rating,
duration,
listed_in,
description,
year,
month
)
SET date_added = STR_TO_DATE(@date_added,'%m/%d/%Y');

select * from dataset;
-- ----------------------------------------------------------------------
-- Total_Content  
SELECT COUNT(*) AS Total_Content
FROM dataset;
-- ----------------------------------------------------------------------

-- Total_Movies
select count(*) as Total_Movies
from dataset 
where `type`= "Movie";
-- ------------------------------------------------------------------------

-- Total_TV_Show
select count(*) as Total_TV_Show
from dataset 
where `type`= "TV show"; 
-- ------------------------------------------------------------------------

-- Average_Release_Year
select round(avg(release_year),0) as Average_Release_Year
from dataset ; 
-- ------------------------------------------------------------------------

-- Total_Countries
select count(distinct country) as Total_Countries
from dataset ; 
-- ------------------------------------------------------------------------

-- Movies_VS_TV_Show
select `type`,count(*) as total_content
from dataset
group by `type`; 
-- ------------------------------------------------------------------------

-- Top_5_content_by_contry
select Country,count(*) as total_content
from dataset
group by Country
order by total_content desc
limit 5; 
-- ------------------------------------------------------------------------

-- content_Growth_by_Year
select release_year,count(*) as total_content
from dataset
group by release_year
order by release_year desc; 
-- ------------------------------------------------------------------------

-- Top_5_Director
select Director,count(*) as total_content
from dataset
group by Director
order by total_content Desc
limit 5;
-- ------------------------------------------------------------------------

-- Top_5_Genre_Analysis
select listed_in,count(*) as total_content
from dataset
group by listed_in
order by total_content Desc
limit 5;
-- ------------------------------------------------------------------------

-- Top_5_Genre_Duration
select listed_in,count(duration) as total_content
from dataset
group by listed_in
order by total_content Desc
limit 5;
-- ---------------------------------------------------------------------------