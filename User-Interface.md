# GUCS
* aqo.join_threshold;
* aqo.learn_statement_timeout;
* aqo.show_hash;
* aqo.show_details;
* aqo.force_collect_stat;
* aqo.mode;
# Functions
## Storage management
* aqo_cleanup()
* aqo_drop_class(queryid)
* aqo_clear_hist(hash)
* aqo_enable_query(hash)
* aqo_disable_query(hash)

## Analytics
* aqo_status(hash)
* show_cardinality_error(controlled)
* show_execution_time(controlled)

## Dubious
* invalidate_deactivated_queries_cache()