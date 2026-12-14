# 백엔드 (Spring Boot + MyBatis)

## 이름 규칙
- `Mad013` = 화면(업무) 코드
- `Mad01301` = 화면 안 기능 번호(01, 02 ...)

## 파일 구성 (Mad013 예시)
| 파일 | 역할 |
|---|---|
| `Mad013Api` | Controller. URL을 받는 곳 |
| `Mad013Service` | 서비스. 로직 / 트랜잭션 |
| `Mad013Store` | DB 접근. Mapper 호출 |
| `Mad01301RequestDto` | 기능 01의 요청 파라미터 |
| `Mad01301ResponseDto` | 기능 01의 응답 데이터 |
| `resources/mapper/Mad013Mapper.xml` | SQL |

- 기능이 늘어나면 `Mad01302RequestDto`, `Mad01302ResponseDto` 식으로 번호를 올린다.
- 호출 흐름: Api → Service → Store → Mapper.xml

## iBATIS → MyBatis 문법
| iBATIS | MyBatis |
|---|---|
| `<sqlMap namespace="x">` | `<mapper namespace="...">` |
| `#param#` | `#{param}` |
| `$param$` | `${param}` (SQL Injection 위험, 가능하면 `#{}`로) |
| `parameterClass` | `parameterType` |
| `resultClass` | `resultType` |
| `<isNotEmpty property="a">` | `<if test="a != null and a != ''">` |
| `<isEqual property="a" compareValue="Y">` | `<if test="a == 'Y'.toString()">` |
| `<dynamic prepend="WHERE">` | `<where>` |
| `<iterate>` | `<foreach>` |
| `<![CDATA[ ]]>` | 그대로 유지 |

- TODO: Mapper.xml의 namespace 규칙
- TODO: Api의 URL 규칙, 공통 응답 형식
