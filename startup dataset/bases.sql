CREATE DATABASE startup;
use startup;
show tables;
drop table startup;
select * from startup;

delete from startup
where Amount in ("undisclosed",
"Private Equity","nan"
,"N/A","\\xc2\\xa0N/A",
"\\xc2\\xa0685,000"
,"\\xc2\\xa0600,000",
"\\xc2\\xa05,000,000",
"\\xc2\\xa020,000,000",
"\\xc2\\xa019,350,000",
"\\xc2\\xa016,200,000",
"\\xc2\\xa010,000,000");

delete from startup
where City_Location like "\\xc2\\%";