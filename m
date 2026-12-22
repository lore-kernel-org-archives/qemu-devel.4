Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20114606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:04:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qeEHvmLo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfxfb-0007tE-Qa; Tue, 22 Dec 2026 06:04:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxeu-00059G-0T
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:03:56 -0500
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxes-0001xK-7I
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:03:55 -0500
Received: by mail-dy1-x1334.google.com with SMTP id
 5a478bee46e88-33fb4680717so1658741eec.1
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 03:03:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937433; x=1798542233; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TsIUVCfP3UXd8UdGyUNzhffgFbGWHbBzsI+8sgUY1/M=;
 b=qeEHvmLoSmI4VzCWS4FE1umtY2b7FTOKne9WyJh0s8eYzMEgAYOiEE5IfvlD9YrkJz
 GXQrFP26Qb8CZZFbhM+NCYP90IMWdU8upzHYdxP1myhuB2xLVcx7rE7l3N7tV1LKLU6V
 ZtRspV/KOwafVZzQfVslrEpyyz5125lsW8HiVHTgBYPez/fExq1pJlVt1nKvbA4VBPYi
 0/FxvcGoTuR/CDuMnSG0UIh9alrI/Q5CB6nvYzVXX9ibMTBWRr2q0l/A2KPnSQsczlem
 EthXjOb4iaHRdppG3K8jGgFqhExzn1WL1/tZsrID2rBwuZhWOqt6UEFazmPn2su07qYe
 5A0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937433; x=1798542233;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=TsIUVCfP3UXd8UdGyUNzhffgFbGWHbBzsI+8sgUY1/M=;
 b=2BedlKq8NM2M2PCbkTSLTVEbpoXganIuZdE6eMHKn2pET4DEWrnOxjmHf3rO0335ZB
 t3+sj1jafQJQRrZs+aWq9imWJrup+psgwTFdNBiPIZECpm99FZWgRW7U5BXFYtXBPfMw
 DlaIFB012qAB5zjI7rEoYNTUS3LvjwRSWZB77PdF+UlJfbsiIY2Vwea28JowUFwKOWHK
 GMlMSLf9BbBKsA6rgfL9zpxtfmTaNmx81AD19x9+eNd3pf4lK0+zOSbJcD+yAfz/5Z+X
 lv/pJ6Orz8INyTNGeBopzMHzBQWU/B/YWyuuavmg4UzuJkV0ttyzQGhF2hHwfJka1HRm
 eqOw==
X-Gm-Message-State: AB4q+uHfCpA4oLNAFCGTY66Z6hMeiJ/8hU6TJJphWWvCN3tRRNkgI5q0
 1v5jKGolIlq05mmJ9Tq50OS6aWX0LXAtOH70S2FxQt0xeKe2XymUGRua9BfgUrzqfftjjxj9hrl
 aG7FAOPg=
X-Gm-Gg: AZFdTZcYkVrH55JCRk493zIMTV/ynQbLHKoNeSfBqyDGIBCaXF4CF0IsoP0HbFbp+Si
 EhUnftT7gBqRpr0giAOqwkjFYqQhY7Q9HOtJCOjMbb/00lhYBDKiOXhIkAr5PDcUhN8Z8THPIAj
 mQkdepwS/OwO4lIZCeuV+TLRK51ahV/diXY9GKRQO/mSvY84SQtsxsU+U68xFGBNXzFjoZcgjRD
 YvMDlteaWPfFjh+z1UcIpIbRLgZ1IqlzFsemoP068wwmpvKY0LzjVv7u1cUVFFPF73rihRCZuAD
 PTBueevpW6aMzElqydm3KQ+QAeb9NPpRQRnHVU6GvYAGiigdRnZ8g9VYAv5iUPn10lQgufG4zLe
 g4dH6In3qpRKnx+GGf8nLvLW5BSEvHo3u+220MPq6rpdkYbhD/PcvbDSJrEak9XLt+iozB/9AY0
 W8KDRDd2qoEz1VIVFG3z5IaaT8LfERGeE4Dks2T3vpOAMwW6Y+OJKwe3O83ogJQg5W7vDFPZ7TW
 FtRkjEjfCKqwb42m+bwtEcW88JdPL1FZIPj54q4PTB79cB8g/c2jfHYPJhCkQhBayvgUdJ0mBpv
 4IqTm4x850uud0hNd15P6kr712ASLpLwX6ZElmkyFcZt2SK7KmAwzP0=
X-Received: by 2002:a05:7300:d70b:b0:38a:6aa7:1523 with SMTP id
 5a478bee46e88-38b278d06afmr2580957eec.8.1797937432641; 
 Tue, 22 Dec 2026 03:03:52 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.03.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:03:52 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com
Subject: [PATCH v4 33/52] target/ppc: Simplify ppc_cpu_debug_check_breakpoint
Date: Tue, 22 Dec 2026 22:01:16 +1100
Message-ID: <20261222110135.3769238-34-richard.henderson@linaro.org>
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

We don't need to check PPC2_ISA207, because that's already
done starting with register_book3s_207_dbg_sprs().
Replace target_ulong with uint64_t, as we're under TARGET_PPC64.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/ppc/tcg-excp_helper.c | 28 ++++++++++++----------------
 1 file changed, 12 insertions(+), 16 deletions(-)

diff --git a/target/ppc/tcg-excp_helper.c b/target/ppc/tcg-excp_helper.c
index 02289889ac..b7cb813348 100644
--- a/target/ppc/tcg-excp_helper.c
+++ b/target/ppc/tcg-excp_helper.c
@@ -331,23 +331,19 @@ bool ppc_cpu_debug_check_breakpoint(CPUState *cs, CPUBreakpoint *bp)
 {
 #if defined(TARGET_PPC64)
     CPUPPCState *env = cpu_env(cs);
+    uint64_t priv = env->spr[SPR_CIABR] & PPC_BITMASK(62, 63);
 
-    if (env->insns_flags2 & PPC2_ISA207) {
-        target_ulong priv;
-
-        priv = env->spr[SPR_CIABR] & PPC_BITMASK(62, 63);
-        switch (priv) {
-        case 0x1: /* problem */
-            return env->msr & ((target_ulong)1 << MSR_PR);
-        case 0x2: /* supervisor */
-            return (!(env->msr & ((target_ulong)1 << MSR_PR)) &&
-                    !(env->msr & ((target_ulong)1 << MSR_HV)));
-        case 0x3: /* hypervisor */
-            return (!(env->msr & ((target_ulong)1 << MSR_PR)) &&
-                     (env->msr & ((target_ulong)1 << MSR_HV)));
-        default:
-            g_assert_not_reached();
-        }
+    switch (priv) {
+    case 0x1: /* problem */
+        return env->msr & (1ull << MSR_PR);
+    case 0x2: /* supervisor */
+        return (!(env->msr & (1ull << MSR_PR)) &&
+                !(env->msr & (1ull << MSR_HV)));
+    case 0x3: /* hypervisor */
+        return (!(env->msr & (1ull << MSR_PR)) &&
+                 (env->msr & (1ull << MSR_HV)));
+    default:
+        g_assert_not_reached();
     }
 #endif
 
-- 
2.53.0


