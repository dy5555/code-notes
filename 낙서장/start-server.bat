@echo off
chcp 65001 > nul
title Spring Boot Server

rem ===== 설정 (본인 환경에 맞게 수정) =====
set "PRJ_DIR=C:\workspace\my-project"
rem JAVA_HOME이 환경변수에 없으면 아래 주석 풀고 JDK 경로 지정
rem set "JAVA_HOME=C:\Program Files\Java\jdk-17"

cd /d "%PRJ_DIR%"
if errorlevel 1 (
    echo [오류] 프로젝트 폴더가 없습니다: %PRJ_DIR%
    pause
    exit /b 1
)

if exist "gradlew.bat" (
    echo Gradle로 서버 시작...
    call gradlew.bat bootRun
) else if exist "mvnw.cmd" (
    echo Maven으로 서버 시작...
    call mvnw.cmd spring-boot:run
) else (
    echo [오류] gradlew.bat / mvnw.cmd 파일이 없습니다.
)

pause
