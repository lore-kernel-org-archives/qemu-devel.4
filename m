Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8AD8606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:06:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=neocxeU0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfxe2-0003A8-8P; Tue, 22 Dec 2026 06:03:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxdp-0002Yc-OH
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:02:49 -0500
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxdm-0007xz-7Q
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:02:49 -0500
Received: by mail-dy1-x1333.google.com with SMTP id
 5a478bee46e88-3282db206d3so1408487eec.0
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 03:02:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937355; x=1798542155; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2LX9ZIAjaR8GVgrUYw5np6Auhj4roOt6chqEcx8z8xI=;
 b=neocxeU0fYEWtAMJzfC3gJnl0kmAOBNaDou7aa/CHqYGiHrQ/Z63mcts/omax1cFC6
 X7SvDD8pzD7Eeg/bWy7deL8b2WBWrFI/RXb1+bk7j7aoOyd2bobvFvra3EoaV9ImIzkb
 cCOr292LYl98gAmtFHou6hY0uyg8y1TDDyKGwEQ6rqsczuXnyMlxMbzMkoe5u650E/8K
 uKj8L6MiLykPWUhl4BbtM4KGutEqZM71PPb5u5Gqx1uNZ8NlQN4EJ+o3LWnt0VKwYmEJ
 3dt2zjQeLY44nDSlfpZFROTdd+Z8WKp0//bIPKx77WWY/C4ztnh5OvMrj1VGnQfveM9T
 7skQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937355; x=1798542155;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=2LX9ZIAjaR8GVgrUYw5np6Auhj4roOt6chqEcx8z8xI=;
 b=L+soMBBiIZ9r5YJPMNmbuurHO40OntrcUNVber/o6G5/zWCn3c0aADlhLq1+/E6xxW
 yN7vBG1cdCDgSnpOncqrIbQah4aB2ogaGAtCUtLoJl7/nVQLfkZmJAcECbb1mDc49hAt
 w3uRW4YuViENCZBGzyrAvHUelmF+r33yvkLbn/qZdELw1U+u4Z7s+ONrmU739sSoVKpb
 fLD/3XhLwm3+C58t9I4dIZPaPtwh9SD+PpwTENhO8hzsVC1a9hN6biAQTRBYyYWelFjR
 kGHO49VEzgDotg4N1+Qny5q27PyorytJ1GyOsEEWAltVjcUxG7mKT4liTaVjlzOq+wrd
 Ek1A==
X-Gm-Message-State: AB4q+uFeOhT0+oWR0t5kApyDDwfvRkt8zo+/wGURvQ/l276kBM6SgqRT
 nbsAZ/DDDxMoM3awR8IZNv4M8JTnSIbIm1TvvYY1GkX//k+sqEgVdu9sLyi5YMk9URFqK8o2Z5d
 UCt6kPOg=
X-Gm-Gg: AZFdTZfVEnr1s0QbZURom0v5d3JPEiBh9BlSFSwLNTkg1etnf7dNXPpXgNewGCJYQoy
 qkHcTE4DHivpoLqlvkwfoBmzBz8vL1C2JoTwpNU/B0n5718aeTkc0T1vv4h+kHqhAlXMOVDqI49
 698I9n/vU5jg5A+sbyicffIkibqUT3G31X/3dqpZtXaVZJNigvwU2AkDaUuls7M8bS3mQhCY7ni
 /GJ7xGkCLvq27VYX3PTqYrcxZbcV8xbK6pYRHJ8i916Yg5IycM+9chkfgOzjH0b5183V7nrKeCS
 k3ERhhdNkdawcZ1PbAtpXxc6MvmbYxXIcdYANW8QvDUmr7DUc7ALxzNMdRgah6jvZqcqGSZt+Sc
 sULdx98M+qEYPzQMG3m0M6Nd/q6XPuSPopAxdCQWjCR7qamewhsOpOSlHBD52XlzUUjSQpdk1JF
 wFnNMeh4+jko+wGFc2nbva5b13X1EXM/34TA9H/w1UKjLQlwR2nH9n2J4wVFTpO2yWTgHw7iz7j
 x9fZwJuAZ0rGSqp+ggdhysEltLQvA97mNN49ADCz1fz0kJngXBU26folP2lrB+wgXiffpBcIq4F
 Ooy5mUwX0s4K1AJkkZLKH0w2j7k5WaZJk+afU3TARU/vRmQPzNRJJLD0cz1HMVVPjlvPfoFc05t
 i
X-Received: by 2002:a05:7300:214b:b0:38a:4c47:feca with SMTP id
 5a478bee46e88-38b2790fdcemr2421389eec.16.1797937354597; 
 Tue, 22 Dec 2026 03:02:34 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.02.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:02:34 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com
Subject: [PATCH v4 13/52] target/riscv: Use bp argument in
 riscv_cpu_debug_check_breakpoint
Date: Tue, 22 Dec 2026 22:00:56 +1100
Message-ID: <20261222110135.3769238-14-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1333;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1333.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use the ID of the breakpoint instead of a loop over all.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/riscv/tcg/debug.c | 44 ++++++----------------------------------
 1 file changed, 6 insertions(+), 38 deletions(-)

diff --git a/target/riscv/tcg/debug.c b/target/riscv/tcg/debug.c
index c8959a6389..501aad0f15 100644
--- a/target/riscv/tcg/debug.c
+++ b/target/riscv/tcg/debug.c
@@ -1040,48 +1040,16 @@ void riscv_cpu_debug_excp_handler(CPUState *cs)
     }
 }
 
-bool riscv_cpu_debug_check_breakpoint(CPUState *cs, CPUBreakpoint *ignore)
+bool riscv_cpu_debug_check_breakpoint(CPUState *cs, CPUBreakpoint *bp)
 {
     RISCVCPU *cpu = RISCV_CPU(cs);
     CPURISCVState *env = &cpu->env;
-    CPUBreakpoint *bp;
-    target_ulong ctrl;
-    target_ulong pc;
-    int trigger_type;
-    int i;
+    int i = bp->id;
+    trigger_type_t trigger_type = get_trigger_type(env, i);
 
-    QTAILQ_FOREACH(bp, &cs->breakpoints, entry) {
-        for (i = 0; i < env->num_triggers; i++) {
-            trigger_type = get_trigger_type(env, i);
-
-            if (!trigger_common_match(env, trigger_type, i)) {
-                continue;
-            }
-
-            switch (trigger_type) {
-            case TRIGGER_TYPE_AD_MATCH:
-                ctrl = env->tdata1[i];
-                pc = env->tdata2[i];
-
-                if ((ctrl & TYPE2_EXEC) && (bp->pc == pc)) {
-                    env->badaddr = pc;
-                    return true;
-                }
-                break;
-            case TRIGGER_TYPE_AD_MATCH6:
-                ctrl = env->tdata1[i];
-                pc = env->tdata2[i];
-
-                if ((ctrl & TYPE6_EXEC) && (bp->pc == pc)) {
-                    env->badaddr = pc;
-                    return true;
-                }
-                break;
-            default:
-                /* other trigger types are not supported or irrelevant */
-                break;
-            }
-        }
+    if (trigger_common_match(env, trigger_type, i)) {
+        env->badaddr = env->tdata2[i];
+        return true;
     }
 
     return false;
-- 
2.53.0


