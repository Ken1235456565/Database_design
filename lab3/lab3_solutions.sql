
-- ##################################################
-- # Sales Orders Database
-- ##################################################



-- ##################################################
-- # List customers who ordered bikes.
-- ##################################################
select CustomerID, 
(select CustFirstName 
from customers 
where customers.CustomerID = orders.customerid) as custFirstName
from orders
where ordernumber in
	(select orderNumber 
	from order_details 
	where productNumber in
			(select productNumber
			from products
			where productName like "%bike%"
			)
            )


-- ##################################################
-- # Find all customers who ordered a bicycle but did not order a helmet.
-- ##################################################

select *
from orders
where orderNumber in (
		select orderNumber
		from order_details
		where productNumber in(
			select productNumber
			from products
			where productName like "%bicycle%")
		)
and customerID not in 
	(select customerid
	from orders
	where orderNumber in (
		select orderNumber
		from order_details
		where productNumber in(
			select ProductNumber
			from products
			where productName like "%helmetOrders%")
            )
		)





-- ##################################################
-- # What products have never been ordered?
-- ##################################################

select *
from products
where productNumber not in
	(select productNumber
	from order_details)




-- ##################################################
-- # Display products and the latest date each product was ordered.
-- ##################################################

select *,
		(select max(orderDate)  as maxDate
        from (select *,
				(select orderDate 
                from orders 
				where order_details.orderNumber = orders.orderNumber) as OrderDate
			from order_details) as maxDateTable
where products.productNumber = maxDateTable.ProductNumber) as maxDate
from products



-- ##################################################
-- # Entertainment Agency Database
-- ##################################################

-- ##################################################
-- # Show me all entertainers and the count of each entertainer’s engagements.
-- ##################################################
select *,
		(select count(*)
        from engagements 
        where engagements.entertainerid = entertainers.entertainerid) as engagementCount
from entertainers;




-- ##################################################
-- # Find the entertainers who played engagements for customers Berg or Hallmark.
-- ##################################################

select *,
	(select entStageName from entertainers where entertainers.entertainerID = engagements.entertainerID) as stageName,
    (select custFirstName from customers where customers.customerID = engagements.customerid) as FirstName,
    (select custLastName from customers where customers.customeriD = engagements.customerid) as LastName
from engagements
where customerId in 
	(select customerID
	from customers
	where custLastName = "Berg" or custLastName = "Hallmark")



-- ##################################################
-- # Display agents who haven’t booked an entertainer.
-- ##################################################
select *
from agents
where agentid not in 
	(select distinct agentid
	from engagements)




-- ##################################################
-- # List customers who have booked entertainers who play country or country rock.
-- ##################################################
select *,
	(select custFirstName from customers where engagements.customerID = customers.customerID) as FirstName
from engagements
where entertainerID in (
	select entertainerid 
    from (
		select entertainerID,
				(select styleName 
				from musical_styles 
				where entertainer_styles.styleID = musical_styles.StyleID) as styleName
		from entertainer_styles
		having styleName = "country" or styleName = "country rock") etids
)





-- ##################################################
-- # School Scheduling Database
-- ##################################################

-- ##################################################
-- # List all staff members and the count of classes each teaches.
-- ##################################################
select *, 
	(select count(classId) from faculty_classes where faculty_classes.staffid = faculty.staffid) as classCount
from faculty




-- ##################################################
-- # Display students enrolled in a class on Tuesday.
-- ##################################################
SELECT StudentID, StudFirstName, StudLastName
FROM Students
WHERE StudentID IN (
    SELECT StudentID
    FROM Student_Schedules
    WHERE ClassID IN (
        SELECT ClassID
        FROM Classes
        WHERE TuesdaySchedule = 1
    )
);




-- ##################################################
-- # Show me the students who have an average score of 85 or better in Art 
-- # and who also have an average score of 85 or better in Computer Science.
-- ##################################################
SELECT StudentID, StudFirstName, StudLastName
FROM Students
WHERE StudentID IN (
    SELECT StudentID
    FROM Student_Schedules
    WHERE ClassID IN (
        SELECT ClassID
        FROM Classes
        WHERE SubjectID IN (
            SELECT SubjectID
            FROM Subjects
            WHERE CategoryID = (
                SELECT CategoryID FROM Categories WHERE CategoryDescription = 'Art'
            )
        )
    )
    GROUP BY StudentID
    HAVING AVG(Grade) >= 85
)
AND StudentID IN (
    SELECT StudentID
    FROM Student_Schedules
    WHERE ClassID IN (
        SELECT ClassID
        FROM Classes
        WHERE SubjectID IN (
            SELECT SubjectID
            FROM Subjects
            WHERE CategoryID = (
                SELECT CategoryID FROM Categories WHERE CategoryDescription = 'Computer Science'
            )
        )
    )
    GROUP BY StudentID
    HAVING AVG(Grade) >= 85
);




-- ##################################################
-- # List the subjects taught on Wednesday.
-- ##################################################

SELECT SubjectName
FROM Subjects
WHERE SubjectID IN (
    SELECT SubjectID
    FROM Classes
    WHERE WednesdaySchedule = 1
);




-- ##################################################
-- # Bowling League Database
-- ##################################################

-- ##################################################
-- # Show me all the bowlers and a count of games each bowled.
-- ##################################################
SELECT 
    B.BowlerID, 
    B.BowlerFirstName, 
    B.BowlerLastName, 
    (SELECT COUNT(*) 
     FROM Bowler_Scores BS 
     WHERE BS.BowlerID = B.BowlerID) AS GamesBowled
FROM Bowlers B;


-- ##################################################
-- # Show me tournaments that haven’t been played yet.
-- ##################################################
SELECT T.TourneyID, T.TourneyDate, T.TourneyLocation
FROM Tournaments T
WHERE NOT EXISTS (
    SELECT 1 
    FROM Tourney_Matches TM 
    WHERE TM.TourneyID = T.TourneyID
);



-- ##################################################
-- # Find the bowlers who had a raw score of 170 or better 
-- # at both Thunderbird Lanes and Bolero Lanes.
-- ##################################################

SELECT DISTINCT BowlerID, BowlerLastName, BowlerFirstName
FROM Bowlers
WHERE BowlerID IN (
    SELECT BowlerID 
    FROM Bowler_Scores
    WHERE RawScore >= 170 
    AND MatchID IN (
        SELECT MatchID 
        FROM Tourney_Matches
        WHERE TourneyID IN (
            SELECT TourneyID 
            FROM Tournaments 
            WHERE TourneyLocation = 'Thunderbird Lanes'
        )
    )
)
AND BowlerID IN (
    SELECT BowlerID 
    FROM Bowler_Scores
    WHERE RawScore >= 170 
    AND MatchID IN (
        SELECT MatchID 
        FROM Tourney_Matches
        WHERE TourneyID IN (
            SELECT TourneyID 
            FROM Tournaments 
            WHERE TourneyLocation = 'Bolero Lanes'
        )
    )
);



SELECT table_name, column_name, data_type
FROM information_schema.columns
WHERE table_schema = 'BowlingLeagueModify';