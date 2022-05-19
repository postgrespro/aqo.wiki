# GUCs
* _aqo.mode_ - defines how AQO works with incoming queries. Possible modes: `DISABLED`, `CONTROLLED`, `LEARN`, `INTELLIGENT` and `FROZEN`.
* _aqo.show_hash_ - (deprecated) hash value computed by query tree schematic which have a sense of a class of queries. Starting from PostgreSQL 14 AQO uses native queryid as a query class on purpose of interconnection with another extensions, such as `pg_stat_statements`. So, QueryId can be taken from 'Query Identifier' field in EXPLAIN ANALYZE of a query. 
* _aqo.show_details_ - adds some details into EXPLAIN of a query, such as prediction or feature subspace hash. Also, shows some additional on screen information related to AQO specifics. 
* _aqo.join_threshold_ - ignore queries which embodies lesser number of joins.
* _aqo.learn_statement_timeout_ - AQO will use current state of a plan tree to improve future predictions if query is interrupted with statement timeout.
* _aqo.force_collect_stat_ - allow AQO to gather statistics on query executions even in `DISABLED` mode. Although AQO doesn't make any predictions, some additional overhead will be added.
# Functions
## Storage management
* _aqo_cleanup()_ - remove data related to a query classes which [partly] linked with removed relations.
* _aqo_drop_class(queryid)_ - remove all data from the AQO storage related to the query class.
* _aqo_reset_query(queryid)_ - remove the only learning data from the AQO storage. Doesn't touch the query class preferences and statistics.
* aqo_enable_query(hash)
* aqo_disable_query(hash)

## Analytics
* aqo_status(hash)
* _aqo_cardinality_error(controlled)_ - show cardinality error for each known query class. If `controlled == true`, show the error of last execution under control of AQO. With `controlled == false` returns average cardinality error among all logged executions made without control of AQO.
* aqo_execution_time(controlled) - show execution time for each known query class. Semantics of `controlled` parameter see in description of aqo_cardinality_error routine.

## Dubious
* invalidate_deactivated_queries_cache()