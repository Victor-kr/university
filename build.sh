#!/bin/bash
# 1. Java 8 환경 변수 셋팅
export JAVA_HOME=/usr/lib/jvm/java-1.8.0-openjdk
export PATH=$JAVA_HOME/bin:$PATH
unset MAVEN_OPTS

# 2. 버전 확인 (안전 장치)
echo "=== 빌드 환경 Java 버전 ==="
java -version

# 3. 메이븐 빌드 실행
echo "=== Maven 빌드 시작 ==="
mvn clean package
