SELECT * FROM audience;

#1 MAU
SELECT 
MONTH(date) AS activity_date,
COUNT(DISTINCT user_id) AS mau
FROM audience
GROUP BY activity_date
ORDER BY activity_date;

#2 DAU
SELECT 
    AVG(dau) AS avg_dau
FROM (
    SELECT 
        DATE(date) AS activity_date,
        COUNT(DISTINCT user_id) AS dau
    FROM audience
    GROUP BY DATE(date)
) t;

#3 Retention 
SELECT 
    COUNT(DISTINCT d2.user_id) * 100.0 / COUNT(DISTINCT d1.user_id) AS retention_day1
FROM 
    (SELECT DISTINCT user_id FROM audience WHERE DATE(date) = '2023-11-01') d1
LEFT JOIN 
    (SELECT DISTINCT user_id FROM audience WHERE DATE(date) = '2023-11-02') d2
	ON d1.user_id = d2.user_id;
      
#4 Конверсия за ноябрь
SELECT 
    COUNT(DISTINCT user_id) AS total_users,
    COUNT(DISTINCT CASE WHEN view_adverts > 0 THEN user_id END) AS users_with_adverts,
    COUNT(DISTINCT CASE WHEN view_adverts > 0 THEN user_id END) * 100.0 
        / COUNT(DISTINCT user_id) AS conversion_pct
FROM audience;

#6 Среднее количество просмотренных объявлений
SELECT
	AVG(sum_view_adverts) as avg_view_adverts
FROM
	(
    SELECT 
		user_id, 
		SUM(view_adverts) as sum_view_adverts
	FROM audience
	GROUP BY user_id
) t;

CREATE TABLE ab_tests
	(experiment_num int, experiment_group varchar (50), user_id varchar(50), revenue int);
# ARPU
SELECT
    experiment_num,
    AVG(CASE WHEN experiment_group = 'control' THEN revenue END) AS arpu_control,
    AVG(CASE WHEN experiment_group = 'test'    THEN revenue END) AS arpu_test,
    AVG(CASE WHEN experiment_group = 'test'    THEN revenue END) -
    AVG(CASE WHEN experiment_group = 'control' THEN revenue END) AS diff
FROM ab_tests
GROUP BY experiment_num
ORDER BY experiment_num;
	
  

