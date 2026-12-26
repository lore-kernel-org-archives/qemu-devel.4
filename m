Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC37E606A320
	for <qemu-devel@archiver.kernel.org>; Sun, 27 Dec 2026 00:42:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mBueslfx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhcKG-0008Tl-Ul; Sat, 26 Dec 2026 19:41:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <baptiste.coudurier@gmail.com>)
 id 1xhbK0-0006c0-Vy
 for qemu-devel@nongnu.org; Sat, 26 Dec 2026 18:37:10 -0500
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <baptiste.coudurier@gmail.com>)
 id 1xhbJw-0007ls-4L
 for qemu-devel@nongnu.org; Sat, 26 Dec 2026 18:37:07 -0500
Received: by mail-dy1-x1336.google.com with SMTP id
 5a478bee46e88-38aa699ce1cso7161026eec.1
 for <qemu-devel@nongnu.org>; Sat, 26 Dec 2026 15:37:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798328223; x=1798933023; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yJtW4ZXmvCMiXR2pydwOb0Ug7tnqp19EBNdvSx/i0lI=;
 b=mBueslfx2te0EKlVgxuYisLRzEyTxFjF8Tr+qX5CHodthGhIBo2EwEqFBybVXtw3JK
 jlDFxV1YBjIvyFR7kA0fRXovmC1rNx1jRTbSdfjRQzR4TFjKeXITTkBypmUja2fOiPh6
 2qF48czLv3t0Zz3GSVeLQwWTJAn9OVB14PBRx6LdRRq90ekmxTkcXsl/nlgHmsyUDGsa
 UElLYn+SQgcVP11PstESfbvWsrXwS+pqpptU0q0f2MjopUWc7PTjtnrdGqUYCwOEdwos
 BRm7VD5F3Cf3I7FxH/SbmtPcJjvARZMp0K92oBil8NPgdrUzVK3xVbJQ64XeMCw8Gp+E
 yHNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798328223; x=1798933023;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=yJtW4ZXmvCMiXR2pydwOb0Ug7tnqp19EBNdvSx/i0lI=;
 b=hFHU0K1c2YJ7HctnedlGGqu/mxGiz1y8yQ2E39njzNHpXeKvUTOl955rdyU594lqmW
 fjt4Cz2H3993MjpNrYPeTic8kgBLH/C6n0W8Y9yab5cL7+HpIlt7AYqrApZUso2C2fcA
 4kCwqHI72tHVEYBEmOQfzWR+hl+Hu0nOnr9BPVRwR606Twt/CV/fnObjcNQoS1yS5LGM
 qp0HIbWiJsWOkpi0GHe9qzs4n01T2eK+ICRT7dskn7KemDR3L8dHCURYPyhZl8h4savp
 7m2SLU0LaUht7sg/J5avRU7ooCWcczvbqL+LbFKlDmpvLTZxF9HAnt4bhjgpCWTGglxG
 uNDg==
X-Gm-Message-State: AB4q+uGSicP0HoJDDyazTv9mIpc+SbdI2wneGOH1OP5vQfz+1oziOYG7
 0O6+DljOg0UFloDBsAdOkOzCOQkwp7cWfZOm13lLPu9mE81e+Kpdqoj4CTI6CWIK
X-Gm-Gg: AZFdTZfYqlWiwglLhN1cL7BZdUURxVsHYX8HNi1mRkRdRS/yJ394YyVjOznluoshPqn
 4Ts5uhG3HIgApAZ08ptyCeD6QjJMaal/WVuDP8U8TUJNZcS7U3+9+C31QQUHpBvEhTYQmnYOJF6
 zpUgvl+LwjBjb7N32uPGNqf+HzralLW+Hb2jjw/H1Gph9MPN0FliM4EYeLjiBQT17v6v/QBU3is
 3Ph9HooOlsDq6IGHbZgoqcRZT31+A2DMAK6bHJ6ASmD59rFRlblM4CJbIelKoDhWnB+WH+1sVJu
 OObPNzPVOW19UiEWAhZjvEtnXtRohYJgvxH9cQxUFf6Tzkg7gXIxlQewePJcasm3o3XC/l+kKpF
 clbDxbV01NbUVMYZlimUTZ8UeTVQEHghWM0dg9dcw280J2XdVmg0/RwQxyebAsIKujhiHFKeZRQ
 aTgEHYskQT9FPXQMXTm44T0pZP+bKg6fGimoz39sziqDhBPMjiIy6xM1x8+NOGsjvBy8eCov8l8
 PLhYiDF9euNf+xmuJO+JPod16/cfsfB7xzbrSYqIgaIYTwIZYes4z9+ST36GCFk34Q1xk54Rhih
 6E7A0iiq8SqUrYrTgPMjggNyLL5i01JgKmnB2v5Ep8LvKSVnZS00/HW0PyK3COnLRoULJZyG9On
 v6mvogtgDC3CN
X-Received: by 2002:a05:7301:1691:b0:384:3123:a0cb with SMTP id
 5a478bee46e88-38b278ff3camr22254075eec.27.1798328222742; 
 Sat, 26 Dec 2026 15:37:02 -0800 (PST)
Received: from localhost.localdomain ([47.154.24.103])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38bfd67a38asm50989921eec.3.2026.12.26.15.37.02
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sat, 26 Dec 2026 15:37:02 -0800 (PST)
From: Baptiste Coudurier <baptiste.coudurier@gmail.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Aurelien Jarno <aurelien@aurel32.net>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>,
 Aleksandar Rikalo <arikalo@gmail.com>,
 Baptiste Coudurier <baptiste.coudurier@gmail.com>
Subject: [PATCH 3/6] target/mips: Fix Loongson MMI PCMPGTB/PCMPGTH/PCMPGTW
 signedness
Date: Sat, 26 Dec 2026 15:35:54 -0800
Message-ID: <20261226233558.17282-4-baptiste.coudurier@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261226233558.17282-1-baptiste.coudurier@gmail.com>
References: <20261226233558.17282-1-baptiste.coudurier@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1336;
 envelope-from=baptiste.coudurier@gmail.com; helo=mail-dy1-x1336.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sat, 26 Dec 2026 19:41:27 -0500
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

They are signed compares, but the helpers compared unsigned values.

Fixes: bd277fa1966b ("target-mips: Implement Loongson Multimedia Instructions")
AI-used-for: code
Signed-off-by: Baptiste Coudurier <baptiste.coudurier@gmail.com>
---
 target/mips/tcg/lmmi_helper.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/target/mips/tcg/lmmi_helper.c b/target/mips/tcg/lmmi_helper.c
index 725c32ca6a..ebc5667a31 100644
--- a/target/mips/tcg/lmmi_helper.c
+++ b/target/mips/tcg/lmmi_helper.c
@@ -496,7 +496,7 @@ uint64_t HELPER(pcmpgtw)(uint64_t fs, uint64_t ft)
     vs.d = fs;
     vt.d = ft;
     for (i = 0; i < 2; i++) {
-        vs.uw[i] = -(vs.uw[i] > vt.uw[i]);
+        vs.uw[i] = -(vs.sw[i] > vt.sw[i]);
     }
     return vs.d;
 }
@@ -522,7 +522,7 @@ uint64_t HELPER(pcmpgth)(uint64_t fs, uint64_t ft)
     vs.d = fs;
     vt.d = ft;
     for (i = 0; i < 4; i++) {
-        vs.uh[i] = -(vs.uh[i] > vt.uh[i]);
+        vs.uh[i] = -(vs.sh[i] > vt.sh[i]);
     }
     return vs.d;
 }
@@ -548,7 +548,7 @@ uint64_t HELPER(pcmpgtb)(uint64_t fs, uint64_t ft)
     vs.d = fs;
     vt.d = ft;
     for (i = 0; i < 8; i++) {
-        vs.ub[i] = -(vs.ub[i] > vt.ub[i]);
+        vs.ub[i] = -(vs.sb[i] > vt.sb[i]);
     }
     return vs.d;
 }
-- 
2.54.0 (Apple Git-157)


