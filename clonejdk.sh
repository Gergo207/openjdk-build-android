#!/bin/bash
set -e

git clone --depth 1 https://github.com/Google61/mobile openjdk

# On Android, find the JRE through JAVA_HOME, not /proc/self/exe (that is app_process)
F=openjdk/src/java.base/unix/native/libjli/java_md.c
sed -i 's/^#if defined(__linux__)$/#if defined(__linux__) \&\& !defined(__ANDROID__)/' $F
grep -q '__linux__) && !defined(__ANDROID__)' $F
