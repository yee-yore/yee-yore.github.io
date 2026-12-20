---
title: "Claude CVP 후기"
date: 2026-12-20 23:21:00 +0900
categories: [Review]
---

Claude를 Desktop, Claude Code, Hermes Agent 등 다양한 곳에서 사용하는데, 공개된 악성코드 샘플 분석과 같은 블루팀 업무에서도 가드레일에 막히거나 모델이 다운그레이드되는 경우가 있다.

특히나 옛날에는 침투 도구 사용법도 알려주고 익스도 수정해주고 그랬는데 요즘은 버그바운티 할 때 조차도 설득하고 우회하기 너무 빡세졌다.

그러다 CVP(Cyber Verification Program)를 알게됐는데, 운 좋게 제보했던 이력이 있어 개인 자격으로 Defense Access를 신청했다.

CVP는 인증을 통해, 등급에 따라 Claude의 가드레일을 조정해주는 제도다. Defense Access는 가장 낮은 등급이며 방어 업무를 위한 개인 연구자나 버그바운티 헌터도 신청할 수 있다. 자세한 조건은 [공식 문서](https://support.claude.com/en/articles/14604842-cyber-verification-program) 참고

당시 증빙 항목에는 HackerOne, Bugcrowd 같은 해외 플랫폼명이 적혀 있었는데, 나는 [네이버 버그바운티](https://bugbounty.naver.com/hall-of-fame) 링크를 넣었다.

![Defense Access 신청 내역](/assets/img/posts/claude-cvp/application.png)

국내 프로그램이라 안 되려나 싶었는데 거의 바로 증빙 요건 미충족으로 거절 메일이 왔다.(이때 AI가 판단한 듯하다)

![10월 22일 받은 거절 메일](/assets/img/posts/claude-cvp/rejected.png)

안 되나 보다 하고 잊고 지냈는데, 11월 7일에 갑자기 승인 메일이 왔다. 왜 다시 승인됐는지는 설명이 없었다.... 

![11월 7일 받은 Defense Access 승인 메일](/assets/img/posts/claude-cvp/approved.png)

승인 후 업무를 할 때 차단되는 일이 체감상 많이 줄었다. 여전히 막힐 때는 있지만 이전보다 편해진 건 확실히 느꼈다. 

한 번 거절되기는 했지만, Defense Access의 진입장벽이 높지 않은 건가 싶었다.. 보안 업무에 쓰면서 불편했던 사람이라면 신청해볼 만한 것 같다.