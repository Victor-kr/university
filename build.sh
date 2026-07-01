#!/bin/bash

# --- 설정 변수 ---
PROJECT_DIR="/home/rocky/univers"
TOMCAT_DIR="/home/rocky/tomcat9"
WAR_FILE="${PROJECT_DIR}/univers-web/target/univers-web-0.0.1-SNAPSHOT.war"

# 1. 빌드 전용 Java 8 환경 변수 설정
export JAVA_HOME=/usr/lib/jvm/java-1.8.0-openjdk
export PATH=$JAVA_HOME/bin:$PATH
unset MAVEN_OPTS

echo "=========================================="
echo " 1. Maven 빌드 시작 (Java 8 환경)"
echo "=========================================="
cd $PROJECT_DIR
mvn clean package

# 2. 빌드 성공 여부 검증 (매우 중요)
if [ $? -ne 0 ]; then
    echo "=========================================="
    echo " [ERROR] Maven 빌드에 실패했습니다."
    echo " 로그를 확인하고 소스 코드를 수정하세요."
    echo " 기존 Tomcat 서비스는 유지됩니다."
    echo "=========================================="
    exit 1
fi

echo "=========================================="
echo " 2. 기존 Tomcat 서비스 중지"
echo "=========================================="
$TOMCAT_DIR/bin/shutdown.sh
# 톰캣 프로세스가 완전히 종료될 때까지 약간 대기 (파일 잠금 방지)
sleep 3 

echo "=========================================="
echo " 3. 기존 배포 파일 삭제 및 새 WAR 파일 복사"
echo "=========================================="
rm -rf $TOMCAT_DIR/webapps/ROOT*
cp $WAR_FILE $TOMCAT_DIR/webapps/ROOT.war

echo "=========================================="
echo " 4. Tomcat 서비스 시작"
echo "=========================================="
$TOMCAT_DIR/bin/startup.sh

echo "=========================================="
echo " 5. 배포 완료! 실시간 로그를 출력합니다."
echo " (로그 보기를 종료하려면 Ctrl + C 를 누르세요)"
echo "=========================================="
tail -f $TOMCAT_DIR/logs/catalina.out
