-- =====================================================================
-- XE 로컬 DB에 RPLS_ADM 계정 생성
--   실행 계정 : system
--   접속 정보 : localhost / 1521 / 서비스 이름 XEPDB1
-- =====================================================================

-- [1] 계정 생성 (비밀번호는 원하는 값으로 변경)
CREATE USER RPLS_ADM IDENTIFIED BY 비밀번호
  DEFAULT TABLESPACE users
  QUOTA UNLIMITED ON users;

-- [2] 권한 부여
GRANT CONNECT, RESOURCE, CREATE VIEW, CREATE SYNONYM TO RPLS_ADM;

-- [3] 생성 확인
SELECT username, default_tablespace, created
  FROM dba_users
 WHERE username = 'RPLS_ADM';


-- =====================================================================
-- 데이터 복사 후 확인용 (RPLS_ADM 접속에서 실행)
-- =====================================================================

-- 테이블 목록 / 통계 기준 건수 (실제 건수는 COUNT(*)로 확인)
SELECT table_name, num_rows
  FROM user_tables
 ORDER BY table_name;

-- 객체 유형별 개수 (원본 DB와 비교용)
SELECT object_type, COUNT(*) AS obj_cnt
  FROM user_objects
 GROUP BY object_type
 ORDER BY object_type;

-- INVALID 객체 확인 (뷰/프로시저 컴파일 오류)
SELECT object_name, object_type
  FROM user_objects
 WHERE status = 'INVALID';
