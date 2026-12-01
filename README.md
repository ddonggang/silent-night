# Silent Night 배포 가이드

> ✅ Supabase 프로젝트(silent-night, 서울)와 카드 테이블은 이미 만들어져 있고, index.html에 키도 들어가 있어요. Netlify 사이트(silent-night-ears)도 만들어져 있어요. **파일 업로드만 하면 됩니다:** Netlify 대시보드 → silent-night-ears → Deploys → 아래 드래그 영역에 이 폴더를 놓기.

폴더 구성
- `index.html` : 사이트 전체 (이 파일 하나로 동작)
- `og.jpg` : SNS 링크 미리보기 이미지
- `supabase.sql` : 카드 저장용 데이터베이스 설정

---

## 1단계. Supabase 만들기 (카드 저장소, 무료)

1. https://supabase.com 에 가입하고 **New project** 생성
   - 이름은 자유, 비밀번호는 아무거나 저장해두기, Region은 `Northeast Asia (Seoul)` 추천
2. 왼쪽 메뉴 **SQL Editor** → `supabase.sql` 내용을 통째로 붙여넣고 **Run**
3. 프로젝트 설정의 **API / API Keys** 화면에서 두 값을 복사
   - **Project URL** (예: `https://abcdefgh.supabase.co`)
   - **Publishable key** (`sb_publishable_...`) 또는 예전 방식의 **anon public** 키
   - ⚠️ `service_role` / `secret` 키는 절대 쓰지 말 것

## 2단계. index.html에 키 넣기

`index.html`을 메모장이나 VS Code로 열고 `SUPABASE_URL` 을 검색해서 두 줄을 채워 넣기:

```js
const SUPABASE_URL='https://abcdefgh.supabase.co';
const SUPABASE_ANON_KEY='sb_publishable_xxxxxxxx';
```

이 키는 공개돼도 괜찮은 키예요. 1단계 SQL이 "읽기와 새 카드 걸기만 허용"으로 막아두기 때문에 남의 카드를 고치거나 지울 수 없어요.

## 3단계. Netlify에 올리기

1. https://app.netlify.com/drop 접속
2. 이 폴더(`silent-night`)를 통째로 드래그해서 놓기 → 몇 초 뒤 `xxx.netlify.app` 주소가 생김
3. **꼭 가입해서 사이트를 claim 하기.** 가입 안 하면 1시간 안에 사이트가 삭제돼요.
4. 사이트 설정에서 주소 이름 변경 가능 (예: `silent-night-ears.netlify.app`)

### 링크 미리보기 이미지 고치기 (선택)
카카오톡·인스타 등에서 미리보기 이미지가 안 뜨면, `index.html`에서
`<meta property="og:image" content="og.jpg">` 를
`content="https://내주소.netlify.app/og.jpg"` 처럼 전체 주소로 바꾸고 다시 드래그해서 올리기.

## 수정하고 다시 올릴 때
Netlify 사이트 대시보드 → **Deploys** → 아래쪽 드래그 영역에 수정한 폴더를 다시 놓기.

---

## 운영 팁
- **카드 지우기:** Supabase → Table Editor → `cards` → 지울 줄 선택 → Delete
- **스팸 방지:** 사이트에서 같은 브라우저는 20초에 한 장만 걸 수 있어요. 그 이상 막으려면 Supabase에서 테이블 정책을 바꾸거나 잠시 insert 정책을 꺼두면 됩니다.
- **내 카드 표시(금색 테두리):** 카드를 건 브라우저에만 기억돼요. 다른 기기에서는 일반 카드로 보여요.
- **Supabase 무료 플랜:** 일정 기간 접속이 없으면 프로젝트가 일시정지될 수 있어요. 대시보드에서 다시 켜면 됩니다.

---

## 개인 트리 버전 (2026.12)
- `/` : 공용 트리 + "내 트리 만들기" (이름, 귀지 컬러)
- `/t/트리ID` : 친구용 링크. 친구가 주인의 귀지를 파고 카드를 걸면 봉인된 봉투로 걸림. 주인만 열어볼 수 있음.
- 카드를 쓸 때 "공용 트리에도 걸기"를 고르면 `/` 에도 공개로 걸림.
- 주인 권한은 만든 브라우저에 저장됨. 다른 기기에서는 공유 창의 "private link"(#k=...)로 열기.
- DB: `trees` 테이블 + RPC(create_tree, get_tree, tree_envelopes, owner_cards, check_owner, hang_card, site_stats). 카드 직접 insert는 막혀 있음.
