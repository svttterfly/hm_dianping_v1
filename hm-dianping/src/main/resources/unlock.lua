-- 这里的KEYS[1]就是锁的key，这里的ARGV[1]就是当前线程标示
-- 比较线程标示与锁中的标示是否一致
if(redis.call('get',KEYS[1]) == ARGV[1] ) then
    -- 释放锁 del key
    return redis.call('del',KEYS[1])
end
return 0