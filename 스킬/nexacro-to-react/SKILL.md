---
name: nexacro-to-react
description: 넥사크로14 화면(.xfdl/.xjs)과 iBATIS SQL Map을 React + Spring Boot + MyBatis로 전환할 때 사용. 화면 전환, transaction→API 호출 변환, 백엔드(Api/Service/Store/Mapper) 작성, iBATIS→MyBatis 쿼리 변환 요청에 쓴다.
---

# 넥사크로 → React 전환

## 전환 범위
1. 화면: xfdl → React
2. 서버 호출: transaction → API
3. 백엔드: Spring Boot (Api / Service / Store / Dto)
4. SQL: iBATIS SQL Map → MyBatis Mapper XML

## 전환 순서
1. **화면 분석**: xfdl의 Dataset, 컴포넌트, 이벤트, transaction 목록을 표로 먼저 정리해 보여준다.
2. **화면 전환**: 개념 대응은 `references/screen-mapping.md`, 파일 분리와 사내 공통 사용법은 `references/company-rules.md`를 따른다.
3. **서버 호출 전환**: transaction 1개당 API 함수 1개. `references/company-rules.md`의 API 호출 규칙을 따른다.
4. **백엔드 + SQL 전환**: `references/backend.md`를 따른다.
5. **최종 점검**: 결과물을 `references/company-rules.md`와 대조한다. **사내 규칙이 다른 모든 규칙보다 우선한다.**

## 원칙
- 사내 공통 컴포넌트·함수가 있으면 라이브러리 직접 사용보다 우선한다.
- 문서에 없는 사내 함수·컴포넌트는 지어내지 말고 사용자에게 물어본다.
- 문서에 `TODO`로 비어 있는 항목은 추측하지 말고 사용자에게 확인한다.
