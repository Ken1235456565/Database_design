
-- ##################################################
-- # Sales Orders Database
-- ##################################################
-- ##################################################
-- # List customers who ordered bikes.
-- ##################################################





-- ##################################################
-- # Find all customers who ordered a bicycle but did not order a helmet.
-- ##################################################






-- ##################################################
-- # What products have never been ordered?
-- ##################################################






-- ##################################################
-- # Display products and the latest date each product was ordered.
-- ##################################################






-- ##################################################
-- # Entertainment Agency Database
-- ##################################################
-- ##################################################
-- # Show me all entertainers and the count of each entertainer’s engagements.
-- ##################################################







-- ##################################################
-- # Find the entertainers who played engagements for customers Berg or Hallmark.
-- ##################################################







-- ##################################################
-- # Display agents who haven’t booked an entertainer.
-- ##################################################







-- ##################################################
-- # List customers who have booked entertainers who play country or country rock.
-- ##################################################







-- ##################################################
-- # School Scheduling Database
-- ##################################################
-- ##################################################
-- # List all staff members and the count of classes each teaches.
-- ##################################################






-- ##################################################
-- # Display students enrolled in a class on Tuesday.
-- ##################################################







-- ##################################################
-- # Show me the students who have an average score of 85 or better in Art 
-- # and who also have an average score of 85 or better in Computer Science.
-- ##################################################






-- ##################################################
-- # List the subjects taught on Wednesday.
-- ##################################################






-- ##################################################
-- # Bowling League Database
-- ##################################################
-- ##################################################
-- # Show me all the bowlers and a count of games each bowled.
-- ##################################################






-- ##################################################
-- # Show me tournaments that haven’t been played yet.
-- ##################################################







-- ##################################################
-- # Find the bowlers who had a raw score of 170 or better 
-- # at both Thunderbird Lanes and Bolero Lanes.
-- ##################################################







SELECT table_name, column_name, data_type
FROM information_schema.columns
WHERE table_schema = 'BowlingLeagueModify';