# 화면 개념 대응 (넥사크로 → React)

일반적인 대응 규칙이다. 사내 규칙과 충돌하면 `company-rules.md`를 따른다.

| 넥사크로 | React | 비고 |
|---|---|---|
| Dataset (여러 행) | `useState([])` 배열 | 행 1개 = 객체 1개 |
| Dataset (조회조건 1행) | `useState({})` 객체 | 검색 영역 값 |
| Bind (컴포넌트↔Dataset) | `value` + `onChange` | 자동 양방향 바인딩 없음 |
| form_onload | `useEffect(() => {...}, [])` | 최초 1회 실행 |
| transaction() | API 함수 + `async/await` | company-rules.md 참고 |
| fn_callback(svcId, errCd, errMsg) | `try / catch` | svcId 분기 불필요 |
| alert / confirm | 사내 Modal / toast | company-rules.md 참고 |
| Grid | 사내 공통 그리드 | company-rules.md 참고 |
| 팝업 (showModal) | 모달 컴포넌트 + props 콜백 | 반환값 = 콜백 인자 |

## 이벤트 이름
| 넥사크로 | React |
|---|---|
| onclick | onClick |
| onchanged | onChange |
| onkeydown (Enter 조회) | onKeyDown + `e.key === 'Enter'` |
