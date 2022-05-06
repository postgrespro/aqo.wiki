To realize how **stable** is AQO code, before a release it should be tested according to the steps:
1. _make check_, of course.
2. Don't forget to test on 32-bit hardware: this code uses many numbers and a number conversions.
2. make installcheck in different modes of AQO.
3. [Join Order Benchmark](https://github.com/danolivo/jo-bench) - here we analyze speedup and convergency of an query execution time under control of AQO.