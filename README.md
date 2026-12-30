# 송다영 | AI·데이터·로보틱스 포트폴리오

AI와 데이터로 문제를 분석하고, 모델·웹 서비스·로봇 프로젝트로 해결책을 구현한 경험을 정리합니다.

## 데이터 분석과 제조 AI

| 프로젝트 | 핵심 경험 |
|---|---|
| [영천시 대중교통 데이터 분석](projects/yeongcheon-spark-mobility.md) | Spark로 교통카드·유동인구 데이터를 분석하고 교통 개선 방향 제안 |
| [다이캐스팅 품질 검사](projects/die-casting-quality-inspection.md) | 제조 데이터를 검수하고 계층형 불량 분류 모델과 품질 검사 웹 데모 제작 |

## AI 모델과 인지

| 프로젝트 | 핵심 경험 |
|---|---|
| [감정·음성 인식](projects/emotion-and-speech-recognition.md) | 음성 감정 분류 및 Whisper 기반 음성 인식 실험 |
| [BEV 인지 알고리즘 경험](projects/bev-perception.md) | 자율주행 인지 알고리즘 관련 경험 |

## 로보틱스와 미래차

| 프로젝트 | 핵심 경험 |
|---|---|
| [로봇팔 모방학습](projects/robot-arm-imitation-learning.md) | LeRobot·Hugging Face 기반 시연 데이터 구성과 정책 학습 |
| [AEB 제동 판단 아이디어](projects/aeb-braking-decision.md) | 자동긴급제동 판단 아이디어 기획, 장려상 수상 |

## 웹 서비스와 보안

| 프로젝트 | 핵심 경험 |
|---|---|
| [맞춤형 재난 문자 대응 웹앱](projects/personalized-disaster-alert-webapp.md) | 개인 상황에 맞춘 재난 대응 안내 웹앱 기획·개발·배포 |
| [내부정보 유출 방지 시스템](projects/insider-risk-dlp-hackathon.md) | 엔드포인트 감시와 보안 관제 프로토타입, 창의아이디어상 수상 |

## 정리 기준

- 프로젝트 상세 문서에서 문제, 접근 방법, 결과, 본인 기여를 확인할 수 있도록 구성합니다.
- 공개 가능한 코드·화면·영상만 연결하고 원본 데이터와 개인정보는 올리지 않습니다.
- `[확인 필요]` 항목은 담당 역할, 지표, 링크를 확인한 뒤 갱신합니다.

## GitHub 업로드

GitHub 레포를 `origin`으로 연결한 뒤 PowerShell에서 아래 명령으로 변경 사항을 커밋하고 푸시합니다.

```powershell
.\publish.ps1 -Message "프로젝트 경험 정리"
```

이 스크립트는 이 포트폴리오 저장소의 변경 파일만 올리고, 100 MiB 이상 파일이 포함되면 중단합니다. 대용량 영상은 외부 공유 링크로 연결하는 방식을 권장합니다.
