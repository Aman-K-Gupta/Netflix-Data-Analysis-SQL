-- 1. Using the Viewing History table, identify the top 3 most-watched movies based on viewing hours.
select v.contentId, titlename, sum(v.runtime) as watch_time from netflix.viewinghistory as v
join content as c on c.contentid=v.ContentID
where c.category = 'movie'
group by v.ContentID, c.titlename
order by watch_time desc
limit 3;

-- 2. Partition the viewing hours by category and genre to find the top genre in each category. Use the rank function to rank genres within each category.
select * from 
(select category, genre, sum(runtime) as watch_time, rank() over (partition by category order by sum(runtime) desc) as rn from netflix.viewinghistory as v 
join content as c on c.ContentID=v.ContentID
group by category, Genre
) t 
where rn=1;

-- 3. Determine the number of subscriptions for each plan. Display Plan ID, Plan Name and Subscriber count in descending order of Subscriber count.
select p.planid, p.planname, count(*) as subscriber_count from subscribes as s 
join plans as p on p.planid=s.PlanID
group by p.planid, p.planname
order by subscriber_count desc; 

-- 4. Which device type is most commonly used to access Netflix content? Provide the Device Type and count of accesses.
select devicetype, count(deviceid) as count_of_accesses from devices
group by DeviceType
order by count_of_accesses desc
limit 1;

-- 5. Compare the viewing trends of movies versus TV shows. What is the average viewing time for movies and TV shows separately?
select category, sum(runtime) as total_watch_time, avg(runtime) avg_watch_time from netflix.viewinghistory as v
join content as c on c.ContentID=v.ContentID
group by Category;

-- 6. Identify the most preferred language by customers. Provide the number of customers, and language.
select language, count(custid) as number_of_customers from customerslanguagepreferred
group by language
order by number_of_customers desc
limit 1;

-- 7. How many customers have adult accounts versus child accounts? Provide the count for each type.
select "adult" as account_type, count(*) as customers_count from adultacc
union all 
select "children" as account_type, count(*) as customers_count from childacc;

-- 8. Determine the average number of profiles created per customer account.
select round(avg(count)) as avg_profiles_per_customer from (
select custid, count(profileid) as count from profiles
group by custid 
) t;

-- 9. Identify the content that has the lowest average viewing time per user. Provide the titles and their average viewing time.
select c.titlename, avg(v.runtime) as avg_view_time from content c
join viewinghistory v on c.ContentID=v.ContentID
group by c.ContentID, c.TitleName
order by avg_view_time
limit 1;

-- 10. Determine the count for each content type.
select category, count(*) as total from content
group by category;

-- 11. Compare the number of customers that have unlimited access and who do not.
select "Unlimited_Access" as access_type, count(*) as number_of_customers from viewinghistory as v 
 join content as c on c.ContentID=v.ContentID
 where UnlimitedAccess = 'yes'
 union
 select "limited_access" as access_type, count(*) as number_of_customers from viewinghistory as v 
 join content as c on c.ContentID=v.ContentID
 where UnlimitedAccess = 'no';
 
 -- 12. Find Average monthly price for plans with Content Access as "unlimited".
select avg(monthlyprice) as avg_monthlyprice from plans
where ContentAccess = 'unlimited';

-- 13. List all the customers who have taken the plan for till 2028 and later. Display CustomerID, Customer name and Expiration Date of the plan, ordered by Expiration Date in descending order first, and then by Customer Name.
select c.custid, concat(Fname, "", lname) as customer_name, expirationdate from paymentmethod as p
join customers as c on c.CUSTID=p.CUSTID
where year(expirationdate) >= '2028'
group by c.CUSTID, ExpirationDate
order by ExpirationDate desc, customer_name;

-- 14. Display Average Revenue generated from each city. Rank city based on average revenue.
select city, avg(paymentamount) as avg_revenue, dense_rank() over(order by avg(paymentamount) desc ) as city_rank from paymentmethod as pm
join paymenthistory as ph on ph.CardID=pm.CardID
group by city;

-- 15. Display most frequently viewed genre among adults for each category.
select category, genre from (
select category, genre, sum(runtime) as view_time , dense_rank() over (partition by category order by sum(runtime) desc) rn from viewinghistory as v 
join content as c on c.ContentID=v.ContentID
join adultacc as a on a.ProfileID=v.ProfileID
group by Category, Genre
) t 
where rn = 1;
 
 





