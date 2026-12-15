# 왕의 만찬 (Royal Banquet)

`Claw & Blade` 에셋으로 만든 **비례 퍼즐**입니다.
기준 인분의 조리법을 손님 수에 맞게 늘려, 같은 비율로 **여덟 개의 상**을 차립니다.

- 엔진: Godot 4.8 (GL Compatibility)
- 화면: 1280×720, 가로 / 데스크톱·태블릿·웹
- 언어: 한국어
- 버전: **v0.2 여덟 상 만찬** (최대 ★ 24)
- GitHub: <https://github.com/WBmaker2/royal-banquet>
- 웹에서 실행: <https://wbmaker2.github.io/royal-banquet/>

> 이 저장소는 **왕의 만찬 단독 저장소**입니다. 자매 게임 「네 개의 깃발」은 별도 저장소
> <https://github.com/WBmaker2/claw-and-blade> · <https://wbmaker2.github.io/claw-and-blade/>에서 관리합니다.
> 두 게임은 에셋 팩과 분위기만 공유하며 진행·저장은 연결되어 있지 않습니다.

## 실행

```bash
GODOT="/Volumes/ External Drive 256G/Download-Ex/Godot.app/Contents/MacOS/Godot"
"$GODOT" --path "/Volumes/ External Drive 256G/Dev2/godot/royal-banquet"
```

에디터에서 열려면 같은 경로에 `--editor`를 붙입니다.

## 웹 빌드·배포

- 공개 주소: <https://wbmaker2.github.io/royal-banquet/>
- 로컬 산출물: `build/web/` (저장소에는 `gh-pages` 브랜치로 배포, `main`에는 빌드 산출물을 넣지 않음)
- 빌드: `python3 tools/build_web.py`
- 배포: `bash tools/deploy_pages.sh`
- `tools/build_web.py`가 릴리스 사본에서 `addons/godot_ai`와 `_mcp_game_helper`를 제거하고, 폰트를 게임 문자열 317자로 서브셋(171.4KB), 음악을 OGG(179.8KB)로 바꿔 nothreads WebGL2로 내보냅니다.
- 빌드 크기: `index.pck` 1.29MB, `index.wasm` 31.26MB, 전체 32.14MB(gzip 약 10.33MB).

## 조작

| 입력 | 동작 |
|---|---|
| 마우스/터치 | 접시의 ＋/－, 봉사하기, 힌트 |
| 1 / 2 / 3 | 왼쪽 / 가운데 / 오른쪽 접시에 한 몫 더 |
| Q / W / E | 왼쪽 / 가운데 / 오른쪽 접시에서 한 몫 빼기 |
| Enter | 봉사하기 |
| H | 힌트 |
| Esc | 일시정지 |

## 여덟 개의 상

| 상 | 손님 | 기준 | 조리법 (접시 3개) | 목표 개수 | 배수·새로 배우는 것 |
|---|---:|---:|---|---|---|
| 1 | 4명 | 4인분 | 빵 2 : 고기 1 : 포도 2 | 2 / 1 / 2 (5개) | ×1 · 조리법 읽기, ＋/－ |
| 2 | 8명 | 4인분 | 빵 2 : 고기 1 : 포도 2 | 4 / 2 / 4 (10개) | ×2 · 두 배 비례 |
| 3 | 12명 | 4인분 | 빵 2 : 버섯 1 : 포도 2 | 6 / 3 / 6 (15개) | ×3 · 재료 치환(고기→버섯) |
| 4 | 6명 | 2인분 | 빵 2 : 치즈 2 : 사과 1 | 6 / 6 / 3 (15개) | ×3 · 2인분 기준, 새 비율 2:2:1, 치즈·사과 |
| 5 | 9명 | 3인분 | 빵 1 : 생선 2 : 사과 2 | 3 / 6 / 6 (15개) | ×3 · 3인분 기준, 1:2:2, 생선 |
| 6 | 8명 | 4인분 | 빵 3 : 생선 2 : 꿀 2 | 6 / 4 / 4 (14개) | ×2 · 3:2:2, 꿀 |
| 7 | 12명 | 3인분 | 빵 2 : 고기 1 : 포도 2 | 8 / 4 / 8 (20개) | ×4 · 네 배 비례 |
| 8 | 12명 | 3인분 | 빵 2 : 버섯 2 : 사과 1 | 8 / 8 / 4 (20개) | ×4 · 2:2:1 + 버섯, 최종 대연회 |

- 기준 인분은 2·3·4인분으로 바뀌고, 비율은 2:1:2 · 2:2:1 · 1:2:2 · 3:2:2가 나옵니다. 손님 수는 항상 기준 인분의 정수배(×1~×4)입니다.
- 접시 한 개는 3×3(최대 9개)까지 놓을 수 있어, 모든 목표와 상한은 9 이하로 설계했습니다.
- 별 3개(상마다): 첫 시도 성공 + 힌트 없음 + 촛불 22% 이상. 상마다 최대 3개, **전체 최대 24개**.
- 상당 제한 시간은 110초입니다. 설정에서 **느긋한 만찬**을 켜면 시간 제한이 사라집니다.
- 실패하면 어느 재료가 몇 몫 많고 모자란지, 비율이 맞는지 알려 줍니다. 힌트 2단계는 현재 기준 인분과 배수를 곱셈으로 안내합니다.

## 개발·검증

- Godot 4.8 · godot-ai 4.6.1 MCP (`addons/godot_ai`, 에디터에서 연결).
- 자동 테스트 **17개 통과**: 조리법 9, 상 데이터 7, 폰트 1 (`tests/`).
- 로컬 웹·공개 Pages에서 키보드만으로 8개 상을 완주해 **★ 24/24**, 첫 시도 성공 8/8, 최고 기록 24/24를 확인했습니다.
- 소리는 자동화 환경에서 귀로 확인하지 않았습니다. 외부 3~5인 플레이 테스트는 아직 하지 않았습니다.
- 자세한 검증 기록: `docs/PLAYTEST_RESULTS.md`

## 폴더

- `assets/` — 원본 팩에서 게임에 쓰는 파일만 정리 복사 (`python3 tools/prepare_assets.py`)
- `audio/` — 직접 합성한 CC0 톤 (`python3 tools/make_audio.py`)
- `assets/fonts/` — Noto Sans KR (OFL)
- `scenes/`, `scripts/`, `tests/`, `addons/`(개발용 godot-ai MCP, 웹 빌드에서 제외)
- `tools/` — `build_web.py`, `deploy_pages.sh`, `prepare_assets.py`, `make_audio.py`
- `docs/IMPLEMENTATION_PLAN.md`, `docs/ASSET_ANALYSIS.md`, `docs/PLAYTEST_RESULTS.md`, `docs/UPDATELOG.md`
- `docs/screenshots/` — 로컬·공개 Pages 검증 스크린샷

## 라이선스

- 아트: SPIRIT CLAW, *Claw & Blade v3.0*. 개인·교육·상업 사용 가능, 원본 팩 재배포/AI 학습 금지. `assets/claw_and_blade/LICENSE.txt` 참고.
- 폰트: Noto Sans KR, SIL Open Font License 1.1. `assets/fonts/NotoSansKR-OFL.txt` 참고.
- 사운드: 이 프로젝트에서 직접 합성한 CC0.
