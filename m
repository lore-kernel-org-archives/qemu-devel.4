Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F68A606A333
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:08:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ku9YhLaF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfxe2-0003C9-VV; Tue, 22 Dec 2026 06:03:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxdr-0002eI-2Y
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:02:51 -0500
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxdm-0007Og-An
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:02:50 -0500
Received: by mail-dy1-x1333.google.com with SMTP id
 5a478bee46e88-33fb4680717so1656352eec.1
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 03:02:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937348; x=1798542148; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=0rr/45fmM3fff2gJJ+KvyG8w37MFM51K06BK3UCWfso=;
 b=Ku9YhLaFJCl4rRvCiMZ5N0pP+7vrnzz0Ot60yn1Wfi75Nr5DxlUcYL0uJDGpF/IRom
 EjHADN7C3Ts74Yxi2Zt22CNK+IOVhybH8asO+ywTK74d87S/jBdezwUACESivSyFQYId
 UYqskHXlkmaS9Ibpaag22XisE1Nzu3hRSMI5qInyXp9BqiAkTiFd/H5cAZt/6WkO2wMp
 Qrb0gVmlZBQYGFM3CM9f0boZZSVGfqaheDwZRDRzf5celYxxtEcwIFBnVTAR3aYaWzPw
 o6oaDTNOVXBnyqvLuUZv79/Ptdzzc52LsvBJEn6x9iOCxVemiOIxcKmvQAqsYvGOqlEG
 7PJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937348; x=1798542148;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0rr/45fmM3fff2gJJ+KvyG8w37MFM51K06BK3UCWfso=;
 b=sI+datG25USwCpfuSxtXFoOpGa+3us9zY01d8GlAFdNrE0iBPlBMeM8oLBucCH/c7b
 vBYTmTIF7QlNekQbRbJSqzFPMNoBx06mW11HYPT6EziAOIoGQjU/4aq/sxyZHKzfcC1k
 b4zXpxwnSCVugJJSuaVKYJhqtJBlYMnagI9d8ENoFhv/Ozee0yCt1X3+PwvnIgCZnJx4
 ewrHHKO+9SPt3fKMLYSPEwr3LKWrqddHvltQqCI7vcpFi2FF4XbGGxfNgnQWGLZlnqrZ
 Nwh540SVSvtVJ1nsbxpX5N9ieygDn5iniRLTHapfIowCTM16zWDnwIQ44l7qHG/4CbKu
 AmNQ==
X-Gm-Message-State: AB4q+uFxXmM/LLlZtXlHo2V/pHpvWY1mGA1P3zynuBr1DKvEO/FMF5JG
 rxmqGq+TnII94Vt+Q+KF8ll5CEwSzgK8EKhNuSn/dv+8IvLvYA2L+SNUm7rGvkO7krzmi0PshGt
 VNAIvC1g=
X-Gm-Gg: AZFdTZegjHlKVwDNLClyLzzU7F/qiLOf2nkIaOOKF50+pdMSaItOypzo0XTO1P7P8tC
 vtNuoXQLtmmw9n18voUMiXNS2H7/DbzRvgIXemxkCRQanZqIwYx4x3qsH4r75JFgM0h3Z3gqqK2
 L5Bgz6fY2A/1E9WPsNEOjLbJ2/G1BszfI/hRuAt5PIJGa0RtS8Skyl5gjW57888LVrwpnWXyByu
 T9+2Bj9AfstZNQGnKTkVBd6ZD5mNJLYRA2t6pv5HTbtIm7IBL5+9tDiRMKWMLKyCWVNTagF3aPj
 PoEu2U4IQPuSutvA8SkJeS6ytCjybxvHHC5WVSit0Ob/XG0ngSr7KODAvStcwXw6aROQnJ0NIHU
 7BUPtecadHmkZbVwlhnuEI5+UK2wQciXDT3sxnc8ozP2B1dwOepw/ImEYDD0G8LlOWmaePsPnKQ
 S1ZsSxCVDuBiWvZ7KxE0R0L1Afr7ER0ul5a6D36yj3pX/QvU/04KGGDsUZYOZkPnLPec18WuZeE
 9frfWI90YFk1su0xB2BmdVzRMdMlagD75dZ0Rn5ejDv8dYSsieyB3Gn0ZgzATrSpkGoKdToYnSa
 2rMBe8kfgd1PxcPo1BTxVJX6Or3gX4L416qZRsrN/1A/6z5Y+iktvFw=
X-Received: by 2002:a05:7300:434b:b0:386:ad3b:a48a with SMTP id
 5a478bee46e88-38b278cf54fmr2533808eec.5.1797937347726; 
 Tue, 22 Dec 2026 03:02:27 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.02.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:02:27 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v4 11/52] target/arm: Use bp argument in
 arm_debug_check_breakpoint
Date: Tue, 22 Dec 2026 22:00:54 +1100
Message-ID: <20261222110135.3769238-12-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1333;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1333.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

Use the matched breakpoint instead of looping over all.

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/arm/tcg/debug.c | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/target/arm/tcg/debug.c b/target/arm/tcg/debug.c
index 519a06fbc7..2389830b2a 100644
--- a/target/arm/tcg/debug.c
+++ b/target/arm/tcg/debug.c
@@ -331,7 +331,6 @@ bool arm_debug_check_breakpoint(CPUState *cs, CPUBreakpoint *bp)
     ARMCPU *cpu = ARM_CPU(cs);
     CPUARMState *env = &cpu->env;
     vaddr pc;
-    int n;
 
     /*
      * If breakpoints are disabled globally or we can't take debug
@@ -363,15 +362,7 @@ bool arm_debug_check_breakpoint(CPUState *cs, CPUBreakpoint *bp)
      * TODO: We would need to look up the page for PC and verify that
      * it is present and executable.
      */
-
-    for (n = 0; n < ARRAY_SIZE(env->cpu_breakpoint); n++) {
-        if (env->cpu_breakpoint[n] &&
-            env->cpu_breakpoint[n]->pc != pc &&
-            bp_wp_matches(cpu, env->cp15.dbgbcr[n], arm_current_el(env))) {
-            return true;
-        }
-    }
-    return false;
+    return bp_wp_matches(cpu, env->cp15.dbgbcr[bp->id], arm_current_el(env));
 }
 
 bool arm_debug_check_watchpoint(CPUState *cs, CPUWatchpoint *ignore)
-- 
2.53.0


