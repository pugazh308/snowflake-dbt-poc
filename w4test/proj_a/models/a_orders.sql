-- upstream project model
select
    md5(seq::string) as order_key,
    seq as order_id,
    mod(seq, 5) as region_id,
    uniform(10, 500, random(42)) as amount
from (select seq4() as seq from table(generator(rowcount => 100)))
