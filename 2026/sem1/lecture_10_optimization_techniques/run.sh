SRC="example.cpp"
COMMON_OPTS="example.cpp -std=c++17"
LIBSTDCPP_OPTS="$COMMON_OPTS -I benchmark.install/include benchmark.install/lib/libbenchmark.a benchmark.install/lib/libbenchmark_main.a"
LIBCPP_OPTS="$COMMON_OPTS -I benchmark.libcpp.install/include benchmark.libcpp.install/lib/libbenchmark.a benchmark.libcpp.install/lib/libbenchmark_main.a -stdlib=libc++"

function run_bm() {
  # taskset -c 1 ./a.out --benchmark_repetitions=6 --benchmark_display_aggregates_only
  taskset -c 0 ./a.out
}


echo "#"
echo "#  gcc 13 libstdc++"
echo "#"
g++-13 -O3 $LIBSTDCPP_OPTS && run_bm

echo ""
echo "#"
echo "# clang 20 libstdc++"
echo "#"
clang++-20 -O3 $LIBSTDCPP_OPTS && run_bm

echo ""
echo "#"
echo "# clang 20 libc++"
echo "#"
clang++-20 -O3 $LIBCPP_OPTS && run_bm

