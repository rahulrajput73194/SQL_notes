--Compare stores profit with previous day profit .i.e store wise


select store_id,summary_date,net_profit,
lag(net_profit) over (partition by store_id order by summary_date) as prev_day_profit,


from "finance"."revenue_summary";


--paramter offset inside the lag function 
--which means comapre with last particluar day (that is offset )
select store_id,summary_date,net_profit,
lag(net_profit) over (partition by store_id order by summary_date) as prev_day_profit,
lag(net_profit,1) over (partition by store_id order by summary_date) as prev_day_profit,
lag(net_profit,3) over (partition by store_id order by summary_date) as prev_day_profit

from "finance"."revenue_summary";

--then find the chnage between the current month and previus month diffrence 


select store_id,summary_date,net_profit,
lag(net_profit,1,0) over (partition by store_id order by summary_date) as prev_day_profit,
net_profit-lag(net_profit,1,0) over (partition by store_id order by summary_date) as Change

from "finance"."revenue_summary";

--calculate the precentage
select store_id,summary_date,net_profit,
lag(net_profit,1,0) over (partition by store_id order by summary_date) as prev_day_profit,

round(((net_profit-lag(net_profit,1,0) over (partition by store_id order by summary_date))/net_profit)*100) as Change

from "finance"."revenue_summary";


--FLag the stores with 3-month continous drop 
with month_summarry as (

select  store_id,summary_date,
lag(net_profit,2,0) over (partition by store_id order by summary_date) as prev_2_month,
lag(net_profit,1,0) over (partition by store_id order by summary_date) as prev_month
,net_profit
from "finance"."revenue_summary"

)

select * ,

    case 
          when net_profit<prev_month and prev_month < prev_2_month  then 'Drop for contineaus 3 Days'
          else 'Stable'
    end


from month_summarry