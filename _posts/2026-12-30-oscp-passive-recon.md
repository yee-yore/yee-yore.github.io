---
title: "OSCP 준비 (1) - 수동 정보수집"
date: 2026-12-30 20:44:24 +0900
categories: [Red Team, OSCP]
tags: [oscp, osint, recon]
---

OSCP 파트: 6. 정보수집 중 일부 공부하면서 정리한 내용

Cheatsheet: <https://github.com/yee-yore/OSCP-cheatsheet/blob/main/passive_recon.md>

버그바운티에서 Information Disclosure 찾겠다고 똥꼬쇼 해본 사람들은 넘겨도 될 거 같다..! Wayback Machine, JS 분석 등 소개 안 해줘서 아쉬웠다.

정보수집은 침투 대상에 대한 최대한 많은 정보를 수집하는 과정으로, 수동 정보수집(OSINT)와 능동 정보수집으로 구분된다.

수동 정보수집은 "대상과 직접적인 상호작용 없이" 정보를 수집하는 것이다.

OSCP에서 소개하는 수동 정보수집 기법들은 다음과 같다.

## 1. Whois

도메인에 대한 정보(등록일시, 소유, 만료기한 등)를 조사하기 위해 사용하며, `-h` 옵션으로 IP를 지정하여 Whois 서버를 선택할 수 있음.

```bash
whois <domain> -h <ip>
```

## 2. Google Hacking

[기존 포스팅](https://yee-yore.github.io/posts/google-dorking/) 참조

## 3. Netcraft

Wappalyzer, WebCheck과 같이 웹페이지 Tech stack을 식별할 수 있게 도와주는 도구

<https://sitereport.netcraft.com/>

## 4. Open Source

Github, Gist, GitLab, SourceForge 등 Target이 업로드한 소스코드에서 시크릿 등 중요 정보 식별

Google Hacking에 사용되는 Google Dorks와 마찬가지로 Github Dorks가 있다.

Repo를 clone한 후 gitleaks로 시크릿 스캔

```bash
git clone <repo_url>
gitleaks git -v <repo_path>
```

## 5. Shodan

공인 IP 대역을 대규모 스캔하여 식별된 자산, 포트, 서비스, 취약점 등을 제공하는 OSINT 서비스

## 6. Security Headers by snyk, SSL Server Test by Qualys

웹의 보안 관련 헤더(CSP, X-Frame-Options) 설정 여부 식별 및 TLS/SSL 취약점 식별

Blackhat에서 본 기업들이라 반가웠다,,

<https://securityheaders.com/>

<https://www.ssllabs.com/ssltest/>
