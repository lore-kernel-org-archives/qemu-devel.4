Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A693F606A333
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:08:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kaxj3IPV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfxe0-000326-4M; Tue, 22 Dec 2026 06:03:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxdo-0002Rz-7t
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:02:48 -0500
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxdi-0007g8-EW
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:02:47 -0500
Received: by mail-dy1-x1329.google.com with SMTP id
 5a478bee46e88-38adbe81e8dso727377eec.1
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 03:02:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937351; x=1798542151; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gwYi/DFCWQJuthP8LdaxUW2zUsGplj94pEradQlTo+I=;
 b=kaxj3IPVl2tg0vp0mbTmPu2UaeP8MWps04aQ4/LoNXiNUIt+rx4rbF2WeWwk/PykXQ
 TXbxZ3Pel9KDEmb8QaaNy+ONnDPUSwjFGSg0PhFRrJTJWfs20aGNfp6q55WHHTdobmzO
 +1q/x49Yly8RzvVJ/CchbnfoWv9lS7WoKdxTaxEnVHELm9rn4HQ5cxOuoVUIz4yYuLKz
 UxITPkUgP7Gk4dlJsI2Yw/1NLb0pdirepfMy9zqCXWjSMKmsvIZ7XQcGyx2mhwvFDLVI
 /D6A3YFjS8QrWHIFpRX6kYeQGHsgKTM1YfsjIDnWi7zisfInwsaF+SQS17BVZFyRoYRA
 gDmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937351; x=1798542151;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gwYi/DFCWQJuthP8LdaxUW2zUsGplj94pEradQlTo+I=;
 b=UIs8rHcPVd+Zqwi759L6lIPThzLqMWFYJhKd7bMUOgVcoTQuaTBnBL0eMf5cI7Uj11
 Svmv8MNbFZY9QAJWjOpK12RvQfMgwBDodv3BwoDEwk1XTYdAIzBlWY7mnXBULXcATAaV
 x28gbK59LSM8Slk/RpAHR53QuKVB8xeEEPfwKxfM8IbIRivfCBaEq7NoBeyIBbp/4/Uj
 HElyKeoTx2ZTaV0SZPHvw09neXNem3VsunYXsFd0xCyeLfRlujqQQ4tEhiQGqHS41Bdl
 PCoXuAzXD2QFKfWR5nrha0i87BgHtK5qXAzi0KjfJEL1cmc3nHypew6QDsLQFBLgaaBW
 FlTA==
X-Gm-Message-State: AB4q+uHWOOw3MMt/NU4vHXIcmPvRJumy4sxJigs5Jv+j9/R5bV0Z+xsP
 xanUAQrkB7DVNIwkH4cR61/w+RY+Cs3EZV6QzBXZYecEoTPlFlXDw+Z5cBF+0aJALjdMOiL8iFm
 7c+40ISA=
X-Gm-Gg: AZFdTZcPvzn4FmiAtY/zP5vLxAzk9XfjNxnZm8K5geXt0d07K45C2Mxoa8kzj6y5Yeg
 tXIBya5g8QE/bfWfV3GBGL/IuniJEWfJBEkW2G+56xMGfpQfAI1D+ChjtQdtXxMBwb18THxSsYL
 qmI17VYO0+j7XkNlqb39bk5VO+3H0lO2abMCQy7mLBZLHqRUoOR1pavCsj1oEF9Uyd19rVLCPP5
 K87MVOBdDsomPHNRUtIL/lYnsmndrjSth/GdIm4JFsrYqwS3H7tkS3B+hiUdaPA8+YV7GvsuBOb
 LSRF8fhrydLI7o1tJnE7qD2ZYVv2asce2i8tsqR8O6Q6PLdnlsz/Gcf075bODvto+/NR1ZUPjEF
 iKBuDCDn6ZI6jCgVq8+Z8yqg84kIifFHUHmSUAsQq/LXyffFn8I/NPP3zFGqa0j4tRy/Cbpy2KH
 yUHV+5pM32FnICphsyEIO8uwO5XiNzMmr8CwCCuuK+aALm0LgFhqFSYj6tS3Vcw/an/Arah8MNu
 o+RHAvnBi7VlrLPUIH5vLIsaLlbGPufGs0OoSBAnO4QW4CvnJgpI0yCTKjkZFneZBxr4pjiGeS6
 1XaUhOOdjoZVpjYm+0fEceovNsWrs3AN3mrDcw7mvf3snYP6XG7Q6X4zVSjA77hZiK5cwufWIi/
 3
X-Received: by 2002:a05:7300:2d15:b0:389:a95f:28ed with SMTP id
 5a478bee46e88-38b18345f18mr2508646eec.11.1797937351118; 
 Tue, 22 Dec 2026 03:02:31 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.02.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:02:30 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com
Subject: [PATCH v4 12/52] target/arm: Use wp argument in
 arm_debug_check_watchpoint
Date: Tue, 22 Dec 2026 22:00:55 +1100
Message-ID: <20261222110135.3769238-13-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1329;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1329.google.com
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

Use the matched watchpoint instead of looping over all.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/arm/tcg/debug.c | 35 ++++++-----------------------------
 1 file changed, 6 insertions(+), 29 deletions(-)

diff --git a/target/arm/tcg/debug.c b/target/arm/tcg/debug.c
index 2389830b2a..daad2ac440 100644
--- a/target/arm/tcg/debug.c
+++ b/target/arm/tcg/debug.c
@@ -365,7 +365,7 @@ bool arm_debug_check_breakpoint(CPUState *cs, CPUBreakpoint *bp)
     return bp_wp_matches(cpu, env->cp15.dbgbcr[bp->id], arm_current_el(env));
 }
 
-bool arm_debug_check_watchpoint(CPUState *cs, CPUWatchpoint *ignore)
+bool arm_debug_check_watchpoint(CPUState *cs, CPUWatchpoint *wp)
 {
     /*
      * Called by core code when a CPU watchpoint fires; need to check if this
@@ -373,37 +373,14 @@ bool arm_debug_check_watchpoint(CPUState *cs, CPUWatchpoint *ignore)
      */
     ARMCPU *cpu = ARM_CPU(cs);
     CPUARMState *env = &cpu->env;
-    int n;
-
     /*
-     * If watchpoints are disabled globally or we can't take debug
-     * exceptions here then watchpoint firings are ignored.
+     * The LDRT/STRT/LDT/STT "unprivileged access" instructions should
+     * match watchpoints as if they were accesses done at EL0, even if
+     * the CPU is at EL1 or higher.
      */
-    if (extract32(env->cp15.mdscr_el1, 15, 1) == 0
-        || !arm_generate_debug_exceptions(env)) {
-        return false;
-    }
+    int access_el = wp->hitattrs.user ? 0 : arm_current_el(env);
 
-    for (n = 0; n < ARRAY_SIZE(env->cpu_watchpoint); n++) {
-        CPUWatchpoint *wp = env->cpu_watchpoint[n];
-        int access_el;
-
-        if (!wp || !(wp->flags & BP_WATCHPOINT_HIT)) {
-            continue;
-        }
-
-        /*
-         * The LDRT/STRT/LDT/STT "unprivileged access" instructions should
-         * match watchpoints as if they were accesses done at EL0, even if
-         * the CPU is at EL1 or higher.
-         */
-        access_el = (wp->hitattrs.user ? 0 : arm_current_el(env));
-
-        if (bp_wp_matches(cpu, env->cp15.dbgwcr[n], access_el)) {
-            return true;
-        }
-    }
-    return false;
+    return bp_wp_matches(cpu, env->cp15.dbgwcr[wp->id], access_el);
 }
 
 /*
-- 
2.53.0


