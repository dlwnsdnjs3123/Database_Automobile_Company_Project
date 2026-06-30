# Database_Automobile_Company_Project

자동차 회사 업무를 주제로 수행한 데이터베이스시스템 과제를 하나의 포트폴리오 저장소로 정리한 프로젝트입니다.  
개념적 ERD 설계부터 관계형 스키마 구현, 샘플 데이터 구성, C++ 기반 질의 애플리케이션 개발까지 전체 흐름을 담고 있습니다.

## 프로젝트 구성

- `project1_erd_design/`
  - 자동차 회사 업무 도메인에 대한 ERD 중심 개념 설계
- `project2_database_implementation/`
  - MySQL 스키마, 샘플 데이터, C++ 콘솔 애플리케이션 구현

## 사용 기술

- 데이터 모델링
- ERD 설계
- MySQL
- SQL
- C++
- MySQL C API

## Project 1. ERD 설계

`project1_erd_design`은 자동차 회사의 운영 데이터를 개념적으로 모델링한 설계 과제입니다.

### 핵심 설계 포인트

- `Brand - Model - Vehicle` 계층을 분리해 브랜드/모델/실차를 구분
- 결함 부품 추적을 위해 `Part`와 `Part Instance`를 분리
- 공급업체와 공급업체 공장을 분리해 생산 이력 추적 가능하도록 설계
- 판매 이력 분석을 위해 `Sale` 엔티티를 독립적으로 구성
- 재고 효율 분석을 위해 `Inventory Record`를 분리

### 포함 산출물

- [`project1_erd_design/docs/automobile_company_erd.png`](./project1_erd_design/docs/automobile_company_erd.png)

## Project 2. 데이터베이스 구현

`project2_database_implementation`은 Project 1의 ERD를 실제 관계형 데이터베이스와 애플리케이션으로 구현한 과제입니다.

### 구현 내용

- ERD를 관계형 스키마로 변환
- BCNF 기준을 고려한 테이블 구조 정리
- MySQL 물리 스키마 작성
- 샘플 데이터 설계 및 삽입 스크립트 작성
- C++ 콘솔 프로그램에서 질의 메뉴 구현
- MySQL C API 기반 DB 연결 및 조회 처리

### 포함 산출물

- [`project2_database_implementation/database/schema.sql`](./project2_database_implementation/database/schema.sql)
- [`project2_database_implementation/database/sample_data.sql`](./project2_database_implementation/database/sample_data.sql)
- [`project2_database_implementation/src/main.cpp`](./project2_database_implementation/src/main.cpp)
- [`project2_database_implementation/src/database.h`](./project2_database_implementation/src/database.h)
- [`project2_database_implementation/docs/logical_schema.png`](./project2_database_implementation/docs/logical_schema.png)
- [`project2_database_implementation/docs/physical_schema.png`](./project2_database_implementation/docs/physical_schema.png)
- [`project2_database_implementation/src/README.md`](./project2_database_implementation/src/README.md)

## 구현된 질의

- 최근 3년 판매 추이
- 결함 부품 추적
- 최근 1년 매출 상위 2개 브랜드
- 최근 1년 판매 대수 상위 2개 브랜드
- 특정 차체 유형의 최다 판매 월
- 평균 재고 보유 기간이 가장 긴 딜러
- 가장 많은 모델을 커버하는 공급업체

## 메모

- 원본 제출 보고서 PDF는 학번 등 개인 식별 정보가 포함될 수 있어 공개 저장소에서는 제외했습니다.
- 이 저장소는 과제 제출본을 그대로 복제한 형태가 아니라, 취업 및 대학원 지원용 포트폴리오 관점에서 재구성한 공개 버전입니다.
