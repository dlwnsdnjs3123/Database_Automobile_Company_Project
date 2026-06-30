# 자동차 회사 데이터베이스 프로젝트 2 실행 안내

이 프로젝트는 Project 1에서 설계한 자동차 회사 ERD를 기반으로 MySQL 데이터베이스를 만들고, C++ 콘솔 애플리케이션에서 7개 질의(Query)를 실행하는 프로젝트입니다.

애플리케이션은 **MySQL C API**를 사용하여 MySQL 데이터베이스에 접속합니다. 조교님의 공지에 따라 **ODBC 설치 및 ODBC DSN 설정은 필요하지 않습니다.**

간단한 실행 과정 요약
1. MySQL Workbench에서 database/schema.sql 실행
2. database/sample_data.sql 실행
3. VS Code 터미널에서 MSVC 환경 설정
4. cl 명령으로 src/main.cpp 컴파일
5. project2_app.exe 실행

## 1. 제출 파일 구성

최종 제출 폴더는 아래 구조를 기준으로 합니다.

```text
20201125_Project2/
  docs/
    logical_schema.png
    physical_schema.png
    project_report.pdf
  database/
    schema.sql
    sample_data.sql
  src/
    main.cpp
    database.h
    README.md
```

`database/queries.sql`은 Workbench에서 쿼리를 따로 검증하기 위해 만든 보조 파일입니다. 최종 제출 필수 파일은 아니며, 실제 애플리케이션에서 실행되는 쿼리문은 `src/main.cpp` 안에 포함되어 있습니다.

최종 제출 압축 파일에는 아래 파일을 포함하지 않아도 됩니다.

```text
project2_app.exe
main.obj
libmysql.dll
libssl-3-x64.dll
libcrypto-3-x64.dll
```

조교님의 공지에 따라 MySQL C API 실행에 필요한 DLL 파일들은 채점 환경에 이미 세팅되어 있다고 가정할 수 있습니다.

## 2. 실행 환경

테스트한 환경은 다음과 같습니다. 채점 환경은 조교님의 공지에 따라 MySQL 8.0 이상이 설치된 Windows 11 또는 macOS 환경이라고 가정합니다.

```text
운영체제: Windows 11
DBMS: MySQL Server 8.0.46
DB 도구: MySQL Workbench
개발 도구: Visual Studio Code
C++ 컴파일 환경: Visual Studio 2022 Build Tools / MSVC cl.exe
DB 연결 방식: MySQL C API
```

Windows에서 MySQL Server 8.0이 기본 위치에 설치되어 있다면 보통 아래 경로가 사용됩니다.

```text
C:\Program Files\MySQL\MySQL Server 8.0\include
C:\Program Files\MySQL\MySQL Server 8.0\lib
```

MySQL이 다른 위치에 설치되어 있다면 아래 컴파일 명령의 `include` 경로와 `lib` 경로만 해당 컴퓨터의 MySQL 설치 경로에 맞게 바꾸면 됩니다.

## 3. 데이터베이스 생성 순서

MySQL Workbench에서 `Local instance MySQL80`에 접속한 뒤 아래 순서대로 SQL 파일을 실행합니다.

### 3.1 스키마 생성

Workbench에서 아래 파일을 엽니다.

```text
database/schema.sql
```

전체 실행 버튼(번개 아이콘)을 눌러 실행합니다. 이 파일은 다음 작업을 수행합니다.

- 기존 `auto_company_project2` 데이터베이스 삭제
- `auto_company_project2` 데이터베이스 생성
- 전체 테이블 생성
- Primary Key, Foreign Key, Unique, Check 제약조건 생성
- 인덱스 생성
- 트리거 생성

실행 후 Workbench의 Schemas 탭에서 `auto_company_project2` 데이터베이스와 테이블들이 보이면 정상입니다.

### 3.2 샘플 데이터 삽입

Workbench에서 아래 파일을 엽니다.

```text
database/sample_data.sql
```

전체 실행 버튼(번개 아이콘)을 눌러 실행합니다. 이 파일은 각 테이블에 샘플 데이터를 삽입하고, 마지막에 테이블별 row count를 출력합니다.

정상 실행 시 주요 row count는 다음과 같습니다.

```text
brand                         10
model                         20
manufacturing_plant           10
vehicle                       32
part                          15
supplier                      10
supplier_plant                10
part_instance                 72
dealer                        10
customer                      20
customer_phone                21
model_requires_part           100
supplier_supplies_part        28
vehicle_contains_part_instance 64
inventory_record              32
sale                          30
```

## 4. Windows에서 VS Code로 컴파일하는 방법

이 프로젝트는 VS Code에서 작성하고 실행했습니다. 단, VS Code 자체가 C++ 컴파일러는 아니므로 VS Code 터미널에서 Visual Studio 2022 Build Tools의 MSVC 컴파일러(`cl.exe`)를 호출하여 컴파일합니다.

VS Code 터미널에서 `cl` 명령이 인식되지 않으면, 먼저 아래 순서로 MSVC 개발자 환경을 잡아야 합니다.

```bat
cmd
"C:\Program Files\Microsoft Visual Studio\2022\Community\Common7\Tools\VsDevCmd.bat" -arch=amd64 -host_arch=amd64
cl
```

`cl`을 입력했을 때 Microsoft C/C++ 컴파일러 버전과 사용법이 출력되면 정상입니다.

Visual Studio가 `Community`가 아닌 `BuildTools`, `Professional`, `Enterprise` 경로에 설치된 경우에는 위의 `VsDevCmd.bat` 경로만 실제 설치 경로에 맞게 바꾸면 됩니다. 또는 Windows 시작 메뉴에서 `x64 Native Tools Command Prompt for VS 2022`를 실행한 뒤 프로젝트 폴더로 이동해도 됩니다.

예를 들어 Visual Studio Build Tools만 설치된 환경에서는 보통 아래 경로를 사용할 수 있습니다.

```bat
"C:\Program Files\Microsoft Visual Studio\2022\BuildTools\Common7\Tools\VsDevCmd.bat" -arch=amd64 -host_arch=amd64
```

MySQL Server 8.0이 64-bit로 설치되어 있으므로 Windows에서는 64-bit MSVC 환경을 사용하는 것을 권장합니다.

컴파일 명령은 제출 압축 파일을 푼 뒤, 프로젝트 루트 폴더에서 실행해야 합니다. 프로젝트 루트 폴더는 `docs`, `database`, `src` 폴더가 함께 들어 있는 폴더입니다.

예를 들어 프로젝트 루트 폴더가 아래 위치라고 가정하면 다음과 같습니다.

```text
C:\coding\20201125_Project2
```

VS Code 터미널 위치가 프로젝트 루트인지 확인합니다.

```bat
cd C:\coding\20201125_Project2
```

채점 환경에서 압축을 푼 위치가 다르다면 위 경로 대신 실제 압축 해제 위치로 이동하면 됩니다.

그 다음 아래 명령으로 컴파일합니다.

```bat
cl /EHsc /std:c++17 /I"C:\Program Files\MySQL\MySQL Server 8.0\include" src\main.cpp /Fe:project2_app.exe /link /LIBPATH:"C:\Program Files\MySQL\MySQL Server 8.0\lib" libmysql.lib ws2_32.lib Secur32.lib
```

정상적으로 컴파일되면 `project2_app.exe`가 생성됩니다.

제출 파일에는 실행 파일을 포함하지 않아도 됩니다. 채점자는 같은 명령으로 `src/main.cpp`를 다시 컴파일하여 실행할 수 있습니다.

## 5. macOS에서 컴파일하는 방법

macOS에서 MySQL C API 헤더와 라이브러리가 설치되어 있고 `mysql_config`가 사용 가능하다면 아래 명령으로 컴파일할 수 있습니다.

```bash
clang++ -std=c++17 src/main.cpp -o project2_app $(mysql_config --cflags --libs)
```

만약 `mysql_config`가 바로 인식되지 않으면 MySQL 설치 경로에 따라 아래 중 하나를 먼저 확인합니다.

```bash
/usr/local/mysql/bin/mysql_config --cflags --libs
/opt/homebrew/opt/mysql-client/bin/mysql_config --cflags --libs
```

예를 들어 공식 MySQL 설치 경로가 `/usr/local/mysql`이면 다음처럼 컴파일할 수 있습니다.

```bash
clang++ -std=c++17 src/main.cpp -o project2_app $(/usr/local/mysql/bin/mysql_config --cflags --libs)
```

## 6. 애플리케이션 실행 방법

Windows에서는 프로젝트 루트 폴더에서 아래 명령으로 실행합니다.

```bat
project2_app.exe
```

VS Code 터미널이 PowerShell인 경우에는 현재 폴더 실행 파일을 명확히 지정하기 위해 아래처럼 실행해도 됩니다.

```powershell
.\project2_app.exe
```

macOS에서는 아래 명령으로 실행합니다.

```bash
./project2_app
```

실행하면 MySQL 접속 정보를 입력하라는 메시지가 나옵니다. 기본값을 사용할 경우 Enter를 누르면 됩니다.

```text
Host [localhost]:
User [root]:
Password:
Database [auto_company_project2]:
Port [3306]:
```

비밀번호에는 MySQL 설치 시 설정한 MySQL 계정 비밀번호를 입력합니다. 데이터베이스 이름은 기본값인 `auto_company_project2`를 사용하면 됩니다.

개인 MySQL 비밀번호는 README, 소스코드, 제출 파일에 적지 않습니다. 채점자는 채점 환경에서 사용하는 MySQL 계정 비밀번호를 직접 입력하면 됩니다.

정상 접속 시 아래와 같은 메뉴가 출력됩니다.

```text
1. Sales trends over the past 3 years
2. Defective part tracking
3. Top 2 brands by revenue in the past year
4. Top 2 brands by unit sales in the past year
5. Best-selling month(s) for a body style
6. Dealer(s) with longest average inventory time
7. Supplier(s) with widest model coverage
0. Exit
```

실행할 쿼리 번호를 입력하면 해당 결과가 콘솔 표 형태로 출력됩니다. `0`을 입력하면 프로그램이 종료됩니다.

## 7. 쿼리 입력값

일부 쿼리는 실행 시 조건값을 입력받습니다. 아무 값도 입력하지 않고 Enter를 누르면 기본값이 사용됩니다.

### Query 1, 3, 4, 6

기준 날짜를 입력받습니다.

```text
Reference date for time-window queries [2026-06-03]:
```

기본값은 `2026-06-03`입니다.

### Query 2

결함 부품 추적 조건을 입력받습니다.

```text
Defective part supplier name [Precision Transmission Group]:
Defective part type [transmission]:
Defective production start date [2025-02-01]:
Defective production end date [2025-02-28]:
```

기본값을 그대로 사용하면 `Precision Transmission Group`이 2025년 2월에 생산한 transmission 부품이 들어간 판매 차량과 고객이 출력됩니다.

### Query 5

차체 유형을 입력받습니다.

```text
Body type [convertible]:
```

기본값은 `convertible`입니다.

## 8. 구현된 쿼리 목록

애플리케이션은 과제 명세의 7개 쿼리를 모두 구현합니다.

```text
Query 1: 최근 3년 판매 추이
Query 2: 결함 부품 추적
Query 3: 최근 1년 매출 상위 2개 브랜드
Query 4: 최근 1년 판매 대수 상위 2개 브랜드
Query 5: 특정 body type의 최다 판매 월
Query 6: 평균 재고 보유 기간이 가장 긴 딜러
Query 7: 가장 많은 모델을 커버하는 공급업체
```

Query 1은 조교님의 답변 기준에 맞춰 아래 6개 결과를 출력합니다.

```text
연도별 / 성별
연도별 / 소득구간
월별 / 성별
월별 / 소득구간
주별 / 성별
주별 / 소득구간
```

## 9. MySQL C API 사용 여부

이 프로젝트는 ODBC를 사용하지 않고 MySQL C API를 사용합니다.

코드에서 사용하는 대표적인 MySQL C API 함수는 다음과 같습니다.

```text
mysql_library_init
mysql_init
mysql_real_connect
mysql_query
mysql_store_result
mysql_fetch_row
mysql_free_result
mysql_close
mysql_stmt_prepare
mysql_stmt_bind_param
mysql_stmt_execute
mysql_stmt_close
```

사용자 입력값은 SQL 문자열에 직접 이어 붙이지 않고, MySQL C API prepared statement를 통해 세션 변수에 설정한 뒤 쿼리를 실행합니다.

## 10. 실행 시 주의사항

- 먼저 `schema.sql`을 실행하고, 그 다음 `sample_data.sql`을 실행해야 합니다.
- 애플리케이션 실행 전 MySQL Server가 실행 중이어야 합니다.
- `auto_company_project2` 데이터베이스가 존재해야 합니다.
- MySQL 비밀번호는 README나 소스코드에 저장되어 있지 않으며, 실행 시 각자 환경의 비밀번호를 직접 입력합니다.
- ODBC 드라이버나 ODBC DSN 설정은 필요하지 않습니다.
- Windows에서 DLL 관련 실행 오류가 발생하면 MySQL Server 8.0의 `lib` 또는 `bin` 경로가 시스템 PATH에 잡혀 있는지 확인합니다. 일반적인 후보 경로는 `C:\Program Files\MySQL\MySQL Server 8.0\lib` 또는 `C:\Program Files\MySQL\MySQL Server 8.0\bin`입니다. 채점 환경에서는 조교님의 공지에 따라 MySQL 관련 파일들이 세팅되어 있다고 가정합니다.
