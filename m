Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8902C606A333
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:11:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xeIfOpq+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfxfP-0006MJ-5R; Tue, 22 Dec 2026 06:04:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxf4-0005Vk-V1
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:04:14 -0500
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxf3-00020S-BI
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:04:06 -0500
Received: by mail-dy1-x1331.google.com with SMTP id
 5a478bee46e88-38ab8092b33so1068405eec.1
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 03:04:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937444; x=1798542244; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nV4/mgKQ45M2pbZL1bYKl8N7+WBOTFFnKfJOjOyk2Rk=;
 b=xeIfOpq+pp2bI0DUf6yzKUlUa4TZ685UWk1N9PaeMFZ++XSWjFBAW//B9MkYi431V8
 UcOqBSQGvKTfuJ6cBmzTSfjpZXoKuypS8DTEwGEGVNescAd2aZN4A8tjVVRZUOaPu9r/
 OgFc4tINgkiHcAwBeAIgIwj07Qq8uaoqHiFVPjriay2RDyzTkaxO8tskcRGHccnqf83e
 PrwGLx9UX/oQX4nDAVj830SKKCbqI3bfDcvnuSDlDFvTD/GKwziHjE4+Bf1JkCUbr/SL
 WCtfZDYb0YJIaKuVWaz4vJmdB91cJNUa7h5NvbkmSUoBCYJIwJQLNXowVZOUzmXdz5Bi
 SYZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937444; x=1798542244;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=nV4/mgKQ45M2pbZL1bYKl8N7+WBOTFFnKfJOjOyk2Rk=;
 b=0Yr61au1THKDRggZKMjsxS53CKCBv/qKmLn2H03sE3lPwND84jRc8B0fBGn4GwveUh
 8FzSWv65Euoz6Szsp6rooMVTNmHxPYx5oWOwjUcpO18hdsp/3upWcmjBhcivo8MOLcZl
 MDj0hDJhSfzlzADETkiU1PpRTqiLf22Z7Q5g4zKTs0wCp9h/m4BAvENecr+oweuwgaJH
 NqNmVLKCUrJrbZONXI0KI/ZXGW8Y4lckA4t4nKH/et5fw7HIhrt95/LLKy2BYV0P/s1V
 9FX6YghhyMr/DoWqL1jHe7E1Ti+0h3CwN47XRFctBXKZp497JImGuaHtcEdMYgLmTMFu
 jmJg==
X-Gm-Message-State: AB4q+uG1JcPU5mVc+KWYXFwWdOebhVEimvKDGtIBldSkRczrWU97YjpU
 aBbVTv+b3lxr1hUx3fg7rbg9JRbcIywgK0zy+xrgn/uf98svn4l9KzMzhh+FVnryk62ONb+mPAE
 VNC15Owc=
X-Gm-Gg: AZFdTZdd9EHTHCKIfGsOQ75O1lHvHMhkNdHrX4daiBrbeHhdDaD8YIcCZOkuOfsQj1o
 C35gG/zFN0PPUeKKG6VQN4UYbaO0sps8zsjVWLr9XizwqxwH7DNbCdkKE1en9N2DbyV7vQlsQyQ
 xaGf9hgb5HLUpVEzBYLMTrDMowX7ip32ut1IZa7soVuMyefDlPvjgJLJye6QU4m71zw4AQoLTUV
 F4sqy7e+hcd7y/WaujtC10ZQUaXpG263Pj/vi6lSiSuUBZb8+73lsnXTf7uOyk7/zOOPwFmztg+
 pbM0VbJ1o32iwOBMN/TSWgRAoPM8gyxg90+vjsC8cb3v787/HqAi6QHOngDg21X2EjIxZnwlHRs
 yntVKxyhCSwx6fJU4ZFUmEQ9vfD17Dlf383df+0mjli7tXFJuu87dmr6B5jg1mu7BQ0BAyoKzwz
 YSP2fr/YSXD1MNZpJQImuw+q6tlU43868hk9CssIx2ErKAcBX5c0zIle18/CP2GHeCmIB5SWTby
 EjlLPJYEMrD3dQZuZBnAfYpFbC2XBfQ9rnzbyK4vwR0VpCWcZ4p5T1GeNioSHDJJoegvnl5wuSP
 OTUjk9ACWPeaSVOh8rRJMrVvHponk/hb/O6kir05p18CpiZvvqRP59MkFlfTamLHgI+WW2DhECr
 H
X-Received: by 2002:a05:7300:dc10:b0:389:aca0:ed41 with SMTP id
 5a478bee46e88-38b27948cd4mr2212213eec.27.1797937443692; 
 Tue, 22 Dec 2026 03:04:03 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.04.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:04:03 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com
Subject: [PATCH v4 36/52] target/riscv: Move debug_mode check to
 trigger_common_match
Date: Tue, 22 Dec 2026 22:01:19 +1100
Message-ID: <20261222110135.3769238-37-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1331;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1331.google.com
X-Spam_score_int: 4
X-Spam_score: 0.4
X-Spam_bar: /
X-Spam_report: (0.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 SUSPICIOUS_RECIPS=2.51 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Testing in riscv_cpu_debug_excp_handler is incorrect.
At that point, we've already verified that a hit has
occurred.

According to the comment we need to stop the hit entirely, so
place the check in the common subroutine of
riscv_cpu_debug_check_{watch,break)point.

This will in addition prevent itrigger_match from firing,
which sounds correct, as if we'd missed a check previously.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/riscv/tcg/debug.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/target/riscv/tcg/debug.c b/target/riscv/tcg/debug.c
index 8a6eb29002..d5d2ad90de 100644
--- a/target/riscv/tcg/debug.c
+++ b/target/riscv/tcg/debug.c
@@ -437,6 +437,11 @@ static bool trigger_textra_match(CPURISCVState *env, trigger_type_t type,
 static bool trigger_common_match(CPURISCVState *env, trigger_type_t type,
                                  int trigger_index)
 {
+    /* Triggers must not match or fire while in Debug Mode. */
+    if (env->debug_mode) {
+        return false;
+    }
+
     return trigger_priv_match(env, type, trigger_index) &&
            trigger_textra_match(env, type, trigger_index);
 }
@@ -1013,11 +1018,6 @@ void riscv_cpu_debug_excp_handler(CPUState *cs, CPUBreakpoint *hit)
     RISCVCPU *cpu = RISCV_CPU(cs);
     CPURISCVState *env = &cpu->env;
 
-    /* Triggers must not match or fire while in Debug Mode. */
-    if (env->debug_mode) {
-        return;
-    }
-
     if (cs->watchpoint_hit) {
         if (cs->watchpoint_hit->flags & BP_CPU) {
             do_trigger_action(env, DBG_ACTION_BP);
-- 
2.53.0


