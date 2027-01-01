Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94479606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 01:20:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=DXJwezRB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjRJV-0007PZ-OP; Thu, 31 Dec 2026 20:20:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xjRJT-0007M6-SS; Thu, 31 Dec 2026 20:20:11 -0500
Received: from xmbghk7.mail.qq.com ([43.163.128.50])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xjRJP-0001IH-AK; Thu, 31 Dec 2026 20:20:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
 s=s201512; t=1798766396;
 bh=P0MrTm1XWYcjztbFg+wc4b/3qpWYuJzB50fGuxPHsQQ=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=DXJwezRBuiP50cz8NzoU1pBoQzS7nV2Y7ZPqqe7mR2V+y1awDYIBdMuWvufMEk7Xw
 bXcIpaLgbkV6A1xrU74hGBsMbqRuRk3cLysG4N4HPZ/sjvCWAtpjUd1mxAOJ63Pkr3
 RWAZtOnycNz1yg2oTtA/7W8MokX5l9YYjFCSKByI=
Received: from Dell265.tail216f96.ts.net ([198.137.20.39])
 by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
 id 4F4A7AA6; Fri, 01 Jan 2027 09:19:52 +0800
X-QQ-mid: xmsmtpt1798766392tvpuqsgzw
Message-ID: <tencent_52CE6168127AEB56EF34DD3BA09C65044709@qq.com>
X-QQ-XMAILINFO: MtBLxhwT1LD+H3wvmxoEgiAy+IJ2eKLjwye6NJmfMWAMHq9RxUhgOdaG+bD2CP
 /1IEJFp7zyBBLKDXAwW2ZBOcS90JNkhCtHPumuoKBOpQK5qwsLAHfd3+xJEVm92ap0CmOCy/4wy7
 Zc40Ot8z4u/i/Glw4NkpiBlzkmzRQH2VyhMRwRVZPpSGg7i7dT9s7L8yHn1b7Q+4dcUotIu0vnW2
 KGHgzRzqc0c+VK1T6V2rhfst98IjYAtto8zi5498sfIo5uoYLm958qVb6Hpx6XzSjJI5bzTnjGWl
 1JHon/odXl51Dag+27h6e7phQCvB9LY6rUPZGdq9LgNc6mZBlYiG79GWQzl6qNlIQWtUYrnPPwcB
 5v1jQtERymS6utS43SYpbmDPjOJiLB8+0rW1IpuU4gMqyhkC73YXV9i/syi3KxvM2Kgbh2KulMBR
 BCyWfmZH/o2nOIioZviCUpbhngxIsPZ2+0NFPgHDUfqCeT4KOF/Lb9SNxutzKdwdpW0bZtL7hKHO
 SnR1+B2DALjcMsE66Tynvmk6Xe7KkvpJhcxkp4Fbs3gMdwvuD18ZEFSOgSElfgpaMr3XtXvTaoWb
 eIzyBZT253lEvr4tx9HgwSTDS5z3MvSRVGWXmYjVrAuXBraU7QagTLENCsqYZVffjrT6JW/hkDKB
 Y0pK4yE49KMUXKVBaLN0ID0lUYJ+g9a6iatUEvEDtY14qiRbVQhoVMPlf7/nwMQvZZyK8qz0FgEs
 mZ6tWc7tThIsdjNZIgI5yUyxMyCe+VZfRpVTHyGwH+Ks14vRJz5Cz1CetX7XOofMch6XN9l6mF4B
 +91yjD8D2+k7jcl1NZzx0vIt7HtNy/UagEO31RpVPRHUGup0259ca/Onufxu33lGoY3eKU12wbj0
 4LePuIXdPMZ7z4j2EUHxWODWG+Z1yjgxm3c42/jjL/fMq2LDUtVyFR+EOdxDICYnNULi157/I8a0
 +eSvuTvcxxsU2Tadw5uh0ttRn9+gupY+2QF/DiXngrEFgOASDkvHOK6TeqzldaGmJeN6MvYZN2uq
 l+pbLJFWdDC7Ptwv6NsMwiD7/z02S/URC6lKf35kRlhIRkBBd7DbpiKHr5Qjo=
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Quintin Kong <quintin.kong@foxmail.com>
To: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org
Cc: peter.maydell@linaro.org
Subject: [PATCH 1/3] target/arm: Reject LDRD (register) with PC as second
 destination
Date: Thu, 31 Dec 2026 20:19:50 -0500
X-OQ-MSGID: <20270101011952.3778996-1-quintin.kong@foxmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <tencent_A8C9AB259ADA1DB5CE278225E7C8345ABD08@qq.com>
References: <tencent_A8C9AB259ADA1DB5CE278225E7C8345ABD08@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=43.163.128.50;
 envelope-from=quintin.kong@foxmail.com; helo=xmbghk7.mail.qq.com
X-Spam_score_int: 12
X-Spam_score: 1.2
X-Spam_bar: +
X-Spam_report: (1.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_PBL=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

LDRD lr, pc, [r0], pc loads PC first and then uses PC as the post-index
offset. At that point PC is already updated, QEMU no longer knows the
old PC value, and aborts with an assertion failure.

It is enough to reject the case where Rt is LR (14), because the encoding
ensures that Rt2 is always Rt + 1, so PC can only be loaded when Rt is
14. This is UNPREDICTABLE, so treat it as undefined, like an odd Rt.

I checked that the immediate forms of LDRD, in A32 and T32, can also
load PC. They do not abort, because their offset is a constant and the
old PC value is not needed. So I leave them unchanged.

AI-used-for: code(partial)
Signed-off-by: Quintin Kong <quintin.kong@foxmail.com>
---
 target/arm/tcg/translate.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/target/arm/tcg/translate.c b/target/arm/tcg/translate.c
index 62746a6..5be7c18 100644
--- a/target/arm/tcg/translate.c
+++ b/target/arm/tcg/translate.c
@@ -3888,7 +3888,8 @@ static bool trans_LDRD_rr(DisasContext *s, arg_ldst_rr *a)
     if (!ENABLE_ARCH_5TE) {
         return false;
     }
-    if (a->rt & 1) {
+    /* Rt == 14 is UNPREDICTABLE, because Rt2 would be the PC; we UNDEF. */
+    if ((a->rt & 1) || a->rt == 14) {
         unallocated_encoding(s);
         return true;
     }
-- 
2.43.0


