# Common differences
c-cpp.yml - names of branches, patch filename.
# stable13 -> stable14
* QueryID machinery. From stable14 we can use the jumbling technique to generate queryid or another lightweight signature of a query or expression.
* compute_query_id = 'regress' - added to avoid regression tests inconsistencies.
* Core patch - core changes in interface of estimate_num_groups(), partitioning logic.
* New MemoizePath node introduced in the core planner.
* Structure of ModifyTablePath changed
* Added more tests on team working of AQO and pg_stat_statements with the same queryid.