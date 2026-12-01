# MovieLog 10주차 Android 릴리스

## 빌드 준비 (Windows PowerShell)

`pubspec.yaml`이 있는 폴더에서 진행한다. 로컬 `.env`에 기존 TMDB Read Access Token을 설정한다. 이 파일은 빌드할 때 앱에 포함된다. 토큰이 포함된 APK는 개인 실습 기기에만 설치하고 GitHub에는 소스 코드를 올린다.

앱 표시명은 MovieLog, 버전은 `1.0.0+1`, Android applicationId는 `io.github.yunseo89.movielog`이다. 앱 식별자가 바뀌었으므로 이전 주차 앱과 별도로 설치된다.

1. 기존 upload keystore가 있으면 그대로 사용한다. 처음 만드는 경우 아래 명령을 실행하고 암호는 프롬프트에 입력한다. 키는 프로젝트 밖에 보관한다.

   ```powershell
   keytool -genkeypair -v -storetype JKS -keystore "$env:USERPROFILE/movielog-upload.jks" -alias upload -keyalg RSA -keysize 2048 -validity 10000
   ```

2. `android/key.properties`를 로컬에 만들고 다음 항목을 채운다. `storeFile`은 실제 절대 경로를 쓰고 Windows 경로 구분자로도 `/`를 사용한다. 이 파일과 키는 Git에서 제외된다.

   ```properties
   storeFile=<upload keystore의 절대 경로>
   storePassword=<저장소 암호>
   keyPassword=<키 암호>
   keyAlias=upload
   ```

3. 환경값이 로컬에 있는지 확인하고 분석·테스트·빌드를 실행한다. 첫 번째 명령은 토큰 값 대신 True/False만 출력한다.

   ```powershell
   (Test-Path .env) -and (Select-String -Path .env -Pattern '^TMDB_ACCESS_TOKEN=\S+' -Quiet)
   git check-ignore .env android/key.properties
   flutter pub get
   flutter analyze
   flutter test
   flutter build apk --release
   ```

4. APK와 upload keystore에서 출력한 인증서의 SHA-256 지문이 같은지 확인한다. `apksigner.bat`는 Android SDK의 `build-tools/<버전>`에 있다. 캡처에는 지문과 검증 결과를 담는다.

   ```powershell
   apksigner.bat verify --verbose --print-certs .\build\app\outputs\flutter-apk\app-release.apk
   keytool -list -v -alias upload -keystore "$env:USERPROFILE/movielog-upload.jks"
   ```

5. Android Studio에서 기기를 켜고 설치한다. 기기 녹화를 시작한 뒤 홈 화면에서 MovieLog 아이콘을 누른다.

   ```powershell
   adb devices -l
   adb install -r .\build\app\outputs\flutter-apk\app-release.apk
   adb shell getprop ro.build.version.sdk
   ```

## 제출할 실행 기록

기기명과 API 레벨을 적고, 아래 각 행의 결과를 직접 실행한 뒤 갱신한다. 개인 이메일, 토큰, 암호, 키 파일 위치는 가린다.

| 단계 | 기기 결과 | 촬영할 장면 |
| --- | --- | --- |
| 1. 앱 시작 | 미검증 | 설치된 MovieLog 홈 아이콘을 누르는 순간 |
| 2. 시작 화면 전환 | 미검증 | OS의 밝은 배경과 로고 → Flutter 세션 확인 화면. Android 12 이상은 시스템이 런처 아이콘을 그린다. |
| 3. 첫 화면 | 미검증 | 새 설치 후 로그인 화면 또는 세션 복원 후 홈 |
| 4. 로그인 | 미검증 | 로그인 성공 후 홈으로 전환 |
| 5. 홈 | 미검증 | 인기 영화 5개와 포스터 |
| 6. 영화 목록·검색 | 미검증 | 더 보기, 검색어 입력 및 결과 |
| 7. 영화 상세 | 미검증 | 검색 결과의 영화와 상세 제목 일치 |
| 8. 즐겨찾기 | 미검증 | 상세에서 등록하고, 목록을 확인한 뒤 해제 |
| 9. 내 즐겨찾기 | 미검증 | 마이페이지 목록에 등록·해제 결과 반영 |
| 10. 앱 정보 | 미검증 | 마이페이지 ⓘ → 버전과 TMDB 로고·문구 → 뒤로가기 |
| 11. 로그아웃 | 미검증 | 마이페이지 로그아웃 후 로그인 화면 |
| 12. 보호 화면 차단 | 미검증 | 로그아웃 후 뒤로가기로 마이페이지 재진입이 차단됨 |

아이콘 원본은 기존 MovieLog 로고다. 다시 생성할 때는 `dart run flutter_launcher_icons`와 `dart run flutter_native_splash:create`를 실행한다. 앱 정보 화면에 사용한 TMDB 로고의 원본은 [TMDB Logos & Attribution](https://www.themoviedb.org/about/logos-attribution)에서 확인할 수 있다.

## 클라우드 검증 결과

2026-12-01에 Flutter 3.47.9, Android SDK 36, JDK 21에서 정적 분석, 테스트 59개, 릴리스 APK 빌드가 통과했다. apksigner 검증 결과의 인증서 SHA-256이 검증용 upload keystore와 일치했고, APK의 MainActivity 클래스와 인터넷 권한, 이름·버전·ID, 로고 asset을 확인했다. [검증 기록](verification/week10-release.txt)

검증 APK는 클라우드에서 만든 임시 upload 키로 서명했고 TMDB 토큰은 비어 있다. 기기 설치와 실제 로그인·TMDB 조회·즐겨찾기 흐름은 미검증이다. 제출 시에는 위 순서로 로컬 토큰과 본인이 관리하는 upload 키를 사용해 다시 빌드하고, 기기에서 실행한 결과와 영상을 기록한다.
