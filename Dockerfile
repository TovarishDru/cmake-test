FROM ubuntu:latest AS builder

RUN apt-get update && \
    apt-get install -y git cmake ninja-build libgtest-dev g++ gcc

WORKDIR /tmp

COPY cmake/ ./cmake/
COPY lib ./lib/
COPY tests/ ./tests/
COPY CMakeLists.txt ./CMakeLists.txt
COPY CMakePresets.json ./CMakePresets.json
COPY main.cpp ./main.cpp

RUN cmake --preset release
RUN cmake --build --preset release

FROM ubuntu:latest AS runner

WORKDIR /app

COPY --from=builder /tmp/build-release/cmake_test_project /app/cmake_test_project