Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F1FA606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:05:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uTQysLLF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfxfN-0006A1-6C; Tue, 22 Dec 2026 06:04:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxej-0004kp-BT
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:03:48 -0500
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxeh-0001uL-FB
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:03:44 -0500
Received: by mail-dy1-x1334.google.com with SMTP id
 5a478bee46e88-38431138772so834685eec.1
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 03:03:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937422; x=1798542222; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5XGIv5qSQXP/AE711szrQgrJnf+cgamW5vU6CQ0rMcU=;
 b=uTQysLLFd9Bp/XSD5mK7F7wkA2phJsr+VliO+mCiYbPlEZgHtOMK/dpqoJR5O5SgOM
 1EH0pu0K9hsOkTkTSKC+dMYSVtmswD7K9Ewjznw9B1zHzW9EAeeXDyM8AmIeDnmjpHAj
 0S7i1iISWT/jGkL6dmflzOZ/hjWwVZvRkn5KiKa6H1oG3C0Agd57sIr/EqMtCqWjbEhR
 i5wrC4opYnZR0COCojEjXvjk25GoJk0P7qHJP8esYR5kJ6C4EEaqQuXh3ys6ONVTd2z+
 RcFFDPyjQAJUE+Qm6uKlqMEV4bFOjDSYzj4rPkJqfvDQBUsFD25JT9IK7TMTBMdJ3swU
 j7Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937422; x=1798542222;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=5XGIv5qSQXP/AE711szrQgrJnf+cgamW5vU6CQ0rMcU=;
 b=dLsL9lDG24Loke+G9mrxMeJIp6mgEgZckZtTCyroVSpbQS9E8IEAVDKOrT5H/vNIl7
 71NFSNBtMbCuaJol91LbI08db6WKJv+H+KYyPkTxwfV4kTKvcl8MC90ZJDozhslUTW5X
 rBZ0CW6cKluYf8jfCsIBYw4it6KTLN9UPLObIwJKIHqa+x0ERrkTf5B6q1zJHuAdV4x3
 qhivQvq0ouAlal/dQcHhlj4S8uS2sKt5VFuY+Q5WvmvGUfrq9w8OMUky5I7g8f9SJWHl
 XcrwCN7pSxcUhxrizfyGzRRdGQiBqiI4dCTSDm3VD9tO+U4Wgwwhs3T6BIITp72Q4sZU
 1IWg==
X-Gm-Message-State: AB4q+uE8qVTOw2FWc3RIiRE7rLB2Rjp4sl29F6PzRdZ+kAtmuwQl8ifb
 1E5a0MwNb95MI54yoYQcRXGL1HJiJgW20gcOxsvhceoz7UOTTH6Sx+/nMY8oyZiHJaOgSOTwJQV
 L0K8sKwM=
X-Gm-Gg: AZFdTZeHKBTTdyOdwO7Yofl0rcWd//s6Gn8EjEBfqnMG5wkpatJkRi22VBJAbwIWT4I
 6ALsxqqgntKtx0aD5/UH3quTn3ptwHWZf/aXV44cdQAvApXzTy08l1EFm4xL7DTqToZyVf9iEPI
 pUKX1Xm6u0EuEWQIGz8Bo3t+M5VLvVc5jQrH+z+kceoFz2nOhi2ZHajlqlMCWCvjbTyJ+ZwDD6Y
 KoHpX16cSitN8+QsiyX5SaNhqp7GtoiB3gX0NYXw1xowm5aGvPAuSFN8HZ4pYXWjl1jbI5iNovj
 0vHfr5h/fVydU9i9hLKmjnw3E/O34UcUL4elEH0NiwyAFpzlf5gTsrt0qjTTfS/S8GsOGzQjbRW
 IbGs+ztJ8GQWvAr8EEDj1rX53zADjDzkJV+0gPXSHAULAGbpk5cRoD239qA+HQIKDr/FZH8BnKH
 xziG1xVfqsWxMWlqgQrLTGJM/g5YdyKf5uv/g4hMhYm+fX/iyAYEYzj/pilFUas/eZujSXOvevQ
 x94FnC843i4jxeXEEHuvbGjVIB3Tn5O6ntf9t4xGpH9+9efVRiLHwDh3P+2z9iG8zIqyo5/ek2x
 N1kaO3qm+b+P24I30klX1YZ/B/4I1H1X/ImblWhCEb9YepzadseF4oCg
X-Received: by 2002:a05:7300:6d21:b0:389:d450:8e4d with SMTP id
 5a478bee46e88-38b27896b12mr2255276eec.7.1797937421926; 
 Tue, 22 Dec 2026 03:03:41 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.03.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:03:41 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com
Subject: [PATCH v4 30/52] target/i386: Improve debug_check_{break,watch}point
Date: Tue, 22 Dec 2026 22:01:13 +1100
Message-ID: <20261222110135.3769238-31-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1334;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1334.google.com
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

Test hw_breakpoint_enabled as part of the check.
Use the same test for both breakpoints and watchpoints.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/i386/tcg/helper-tcg.h        |  1 +
 target/i386/tcg/system/bpt_helper.c | 10 ++++++++++
 target/i386/tcg/tcg-cpu.c           | 12 ++----------
 3 files changed, 13 insertions(+), 10 deletions(-)

diff --git a/target/i386/tcg/helper-tcg.h b/target/i386/tcg/helper-tcg.h
index 680c737c63..1e30ad01b9 100644
--- a/target/i386/tcg/helper-tcg.h
+++ b/target/i386/tcg/helper-tcg.h
@@ -44,6 +44,7 @@ bool x86_cpu_exec_interrupt(CPUState *cpu, int int_req);
 #endif
 
 void breakpoint_handler(CPUState *cs, CPUBreakpoint *hit);
+bool x86_debug_check_bp_wp(CPUState *cs, CPUBreakpoint *hit);
 
 /* n must be a constant to be efficient */
 static inline target_long lshift(target_long x, int n)
diff --git a/target/i386/tcg/system/bpt_helper.c b/target/i386/tcg/system/bpt_helper.c
index 637b12152a..f145e35f50 100644
--- a/target/i386/tcg/system/bpt_helper.c
+++ b/target/i386/tcg/system/bpt_helper.c
@@ -202,6 +202,16 @@ bool check_hw_breakpoints(CPUX86State *env, bool force_dr6_update)
     return hit_enabled;
 }
 
+bool x86_debug_check_bp_wp(CPUState *cs, CPUBreakpoint *hit)
+{
+    X86CPU *cpu = X86_CPU(cs);
+    CPUX86State *env = &cpu->env;
+
+    /* RF disables all architectural breakpoints. */
+    return (!(env->eflags & RF_MASK) &&
+            hw_breakpoint_enabled(env->dr[7], hit->id));
+}
+
 void breakpoint_handler(CPUState *cs, CPUBreakpoint *hit)
 {
     X86CPU *cpu = X86_CPU(cs);
diff --git a/target/i386/tcg/tcg-cpu.c b/target/i386/tcg/tcg-cpu.c
index 7c92a29ca4..0170ce0188 100644
--- a/target/i386/tcg/tcg-cpu.c
+++ b/target/i386/tcg/tcg-cpu.c
@@ -134,15 +134,6 @@ static int x86_cpu_mmu_index(CPUState *cs, bool ifetch)
 }
 
 #ifndef CONFIG_USER_ONLY
-static bool x86_debug_check_breakpoint(CPUState *cs, CPUBreakpoint *bp)
-{
-    X86CPU *cpu = X86_CPU(cs);
-    CPUX86State *env = &cpu->env;
-
-    /* RF disables all architectural breakpoints. */
-    return !(env->eflags & RF_MASK);
-}
-
 static void x86_cpu_exec_reset(CPUState *cs)
 {
     CPUArchState *env = cpu_env(cs);
@@ -188,7 +179,8 @@ const TCGCPUOps x86_tcg_ops = {
     .cpu_exec_reset = x86_cpu_exec_reset,
     .do_unaligned_access = x86_cpu_do_unaligned_access,
     .debug_excp_handler = breakpoint_handler,
-    .debug_check_breakpoint = x86_debug_check_breakpoint,
+    .debug_check_breakpoint = x86_debug_check_bp_wp,
+    .debug_check_watchpoint = x86_debug_check_bp_wp,
     .need_replay_interrupt = x86_need_replay_interrupt,
 #endif /* !CONFIG_USER_ONLY */
 };
-- 
2.53.0


