# 사내 규칙 (최우선)

## 알림 / 확인 / 성공 / 오류
```javascript
import { Modal, toast } from 'signlw';
```
- 확인·성공·오류 모달: `signlw`의 `Modal`
- 토스트 알림: `signlw`의 `toast`
- TODO: Modal / toast 호출 예시 (예: `Modal.confirm(...)`, `toast.success(...)`)

## API 호출
- API URL은 `src/api`에 작성한다.
- 호출은 `axiosUtil`을 사용한다.
```javascript
const res = await axiosUtil.get('url', searchData, {});
```
- TODO: `axiosUtil` import 경로
- TODO: 저장/수정/삭제 호출 방식 (`axiosUtil.post` 등)
- TODO: 응답 형식 (res 구조)

## 화면 파일 분리
- TODO: xfdl 1개를 React로 옮길 때의 파일 구조 (사용자가 직접 작성)

## 공통 그리드
- TODO: 사내 공통 그리드 컴포넌트 이름, 주요 props, 사용 예시 (사용자가 직접 작성)
