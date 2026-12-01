git clone https://github.com/google/benchmark.git

# google benchmark wich libstdc++
cmake -B benchmark.build -DCMAKE_INSTALL_PREFIX=benchmark.install -G Ninja -S benchmark -DCMAKE_BUILD_TYPE=Release -DBENCHMARK_DOWNLOAD_DEPENDENCIES=on
ninja -C benchmark.build install

# google benchmark with libc++
cmake -B benchmark.libcpp.build -DCMAKE_INSTALL_PREFIX=benchmark.libcpp.install -G Ninja -S benchmark -DCMAKE_BUILD_TYPE=Release -DBENCHMARK_DOWNLOAD_DEPENDENCIES=on -DCMAKE_C_COMPILER="clang-20" -DCMAKE_CXX_COMPILER="clang++-20" -DCMAKE_CXX_FLAGS="-stdlib=libc++"
ninja -C benchmark.libcpp.build install
