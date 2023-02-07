# GUCs
* _aqo.min_neighbors_for_predicting_ - minimum number of neighbors is used for cardinality prediction: if there are fewer of them, AQO won't make prediction.
* _aqo.predict_with_few_neighbors_ - enable to make predictions with fewer neighbors than were found.
* _aqo.statement_timeout_ - the initial value of smart statement timeout is for manual training of AQO on complex queries.
# Functions
## Storage management
* _aqo_query_texts_update(queryid, query_text)_ - update or insert an aqo_query_texts record for given 'queryid'.
* _aqo_query_stat_update(queryid, execution_time_with_aqo, execution_time_without_aqo, planning_time_with_aqo, planning_time_without_aqo, cardinality_error_with_aqo, cardinality_error_without_aqo, executions_with_aqo, executions_without_aqo)_ - update or insert an aqo_query_stat record for given 'queryid'.
* _aqo_data_update(fs, fss, nfeatures, features, targets, reliability, oids)_ - update or insert an aqo_data record for given 'fs' & 'fss'.
## Memory management.
* _aqo_memory_usage_ - used to display sizes of aqo's memory contexts and hash tables.
## AQO VIEWs
Add extension columns for _aqo_queries_, which present smart_statement_timeout and count_increase_timeout values. 
* _smart_statement_timeout_ - value of smart_statement_timeout for this query class.
* _count_increase_timeout_ - how many times have been increased smart_statement_timeout value for this query class.