# GUCs
* _aqo.mode_ - defines how AQO works with incoming queries. Possible modes: `DISABLED`, `CONTROLLED`, `LEARN`, `INTELLIGENT` and `FROZEN`.
* _aqo.show_hash_ - hash value computed by a query tree which have a sense of a class of queries or class of plan nodes. Starting from PostgreSQL 14 AQO uses native queryid as a query class on purpose of interconnection with another extensions, such as `pg_stat_statements`. So, QueryId can be taken from 'Query Identifier' field in EXPLAIN ANALYZE of a query. 
* _aqo.show_details_ - adds some details into EXPLAIN of a query, such as prediction or feature subspace hash. Also, shows some additional on screen information related to AQO specifics. 
* _aqo.join_threshold_ - ignore queries which embodies lesser number of joins.
* _aqo.learn_statement_timeout_ - AQO will use current state of a plan tree to improve future predictions if query is interrupted with statement timeout.
* _aqo.force_collect_stat_ - allow AQO to gather statistics on query executions even in `DISABLED` mode. Although AQO doesn't make any predictions, some additional overhead will be added.
* _aqo.wide_search_ - enable searching neighbours with the same fss among different query classes.
* _aqo.fs_max_items_ - maximum number of feature spaces that AQO can operate with.
* _aqo.fss_max_items_ - maximum number of feature subspaces that AQO can operate with.
* _aqo.querytext_max_size_ - maximum size of query text, which is saved in aqo_query_texts.
* _aqo.min_neighbors_for_predicting_ - minimum number of neighbors is used for cardinality prediction: if there are fewer of them, AQO won't make prediction.
* _aqo.predict_with_few_neighbors_ - enable to make predictions with fewer neighbors than were found.
* _aqo.statement_timeout_ - the initial value of smart statement timeout is for manual training of AQO on complex queries.
* _aqo.dsm_size_max_ - maximum size of dynamic shared memory which AQO could allocate to store learning data.
# Functions
AQO adds into postgres catalog several additional functions.
## Storage management
* _aqo_cleanup()_ - remove data related to a query classes which [partly] linked with removed relations. Returns a number of removed feature spaces (classes) and feature subspaces. Insensitive to removing of another objects.
* _aqo_enable_query(queryid)_ - set _learn_aqo_, _use_aqo_ and _auto_tuning_ to true related to given query class.
* _aqo_disable_query(queryid)_ - set _learn_aqo_, _use_aqo_ and _auto_tuning_ to false related to given query class.
* _aqo_drop_class(queryid)_ - remove all data from the AQO storage related to given query class.
* _aqo_reset()_ - remove data from the AQO storage (ML data, query texts, statistics, query class preferences).
* _aqo_queries_update()_ - for specific queryid allow to manually change some class settings: feature space ID, learn or not AQO on this class, use AQO for cardinality predictions of queries, included in this class, use autotuning or not. NULL value means 'Stay the same'.

## Analytics
* _aqo_cardinality_error(controlled)_ - show cardinality error for each query class. If `controlled == true`, show the error of last execution under control of AQO. With `controlled == false` returns average cardinality error among all logged executions made without control of AQO.
* _aqo_execution_time(controlled)_ - show execution time for each query class. Semantics of `controlled` parameter see in description of aqo_cardinality_error routine.

## AQO VIEWs
* _aqo_data()_ - show raw learning data
* _aqo_queries()_ - show per class settings
* _aqo_query_stat()_ - show statistics (under control of AQO or without, if aqo.force_collect_stat is on)
* _aqo_query_texts()_ - show text of first query which caused the query class creation.