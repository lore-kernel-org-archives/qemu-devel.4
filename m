Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38B12606A689
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:56:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dA/xNSUm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiVmv-00046j-U3; Tue, 29 Dec 2026 06:54:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVmn-0003kG-CF
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:54:37 -0500
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVml-0003TV-CU
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:54:37 -0500
Received: by mail-dy1-x132c.google.com with SMTP id
 5a478bee46e88-38ab58f2d41so14635946eec.0
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 03:54:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798545274; x=1799150074; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Zo9NFMGxEWOCjL3oOvNHog7Dbd+AwKj/hK7IGjWdNoI=;
 b=dA/xNSUm6gXoaolV7XDNQUhhQowTQrdlJFQTHBjMlVrEuGcff8Hv9O2AODlEGZyiBU
 PeaIATGO/JOt7cU9TuuJIR506JHtissN5wQtyhSNJ38xrEdIoHX4SInEoBH/7qOlSi5/
 7kwX8wVYEpGMQJemiCjOb9iVhFp2UWsuX6SeKKJ2ogNxiA3DMWIL9eWb/sHnFv89bf01
 MRodWPHTJdhDuvvXerrdGErth/R5Y5iY8bNYxF09pP28CEkmjK62IBYsgHDUgOGN9pQK
 hBHxU5B+U/MVGAilqKZa0SpOC5nIfd+zB2HDRAbdrQA4gZRzlVHpJABBQ+kN0DZABYPh
 n9TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798545274; x=1799150074;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Zo9NFMGxEWOCjL3oOvNHog7Dbd+AwKj/hK7IGjWdNoI=;
 b=D8SKUPvTlqTFcwCiZHic2jaaK87SiBObXRWynkCTUIG76Az24XDuuCaDoeBKCY/iMt
 W4OVHgvqYU9PTKfjK/ztS3CQmG5NZZ1HnGpHRmOoE/oN3ZMRQ6GnfNWo9/LA++ZcnYYo
 ay5yWMvHVDMLSxstEfAteN5CF1KAc+CU4fgPcjCfNzB98A6ffK6T/nw1zXUIK09VN5SX
 1AyERKffcKQ6qRwyEz3FNiXUu/j/bmNgqLE7sIRV2Vf6XFdDV83LZtl5VAYKgi1JtKP1
 4G69oXt1qZNtjM51GCpMVTsL5iaqwwqAcIhkRdnAXRbmn9c1ZG90hLY2TEGioQXQjWW1
 T47Q==
X-Gm-Message-State: AB4q+uHPTguy14CCUxIm2YEPTdKxBWik8Si4W6FtrmMZvOdKWk1neoOe
 cT+e01QhCn5GxAHd+7dV3klRjofMduFncrEYfTqy3vEhueFUacP1GzwzCK30O77yPL8PoR7HZXU
 Xnz792iI=
X-Gm-Gg: AZFdTZemlgNr4k24oUb0nmp+jpShK46UcxwRomH0GHID6cJj0arM4dOJ6HFKHc3LdNG
 DuPMBp9N9RRqScxa3Gp4uaDGrs3N260aBW0lKHFt9sDF8GS9/EbjhnjYJAU+QaQSzWH/64GNO+S
 IEyGSaqeoyi8jnMNtU0dFhWe/GJvxOXiq9Rzo6ZApm4sCVxKjOClXYlGz6XHxTYbO70SCxB3Z6F
 yAsXsJjFghWY8jqI21PQDAMSAfBsrQG2Nmazsb5Z1hjdo8u0iuytgJ6Cdoj0cZ5w2kOMKac4jdb
 3v3rzjttQ+q5ZkKPVqu1uJ/vFbU4XlzCgGZII8NpsUGFqgdKhEY8Cvj3ci9TSG3XLigH8Dsr8wk
 P8eKFitUcqVyDyPzFj2FudD9KJOJo0S3BNAI+oEExwnpa92bc8IOatWT6tKW8uBqo8SGjq03jeL
 TS4LOnklU8BrE3dY9sXJ23iQUhIPo/vaWFPdvpYED6VdpcjvEuKjDC0bdn1nrt89i56lPfUySkL
 ok1pQUDxHWxIxhoekmHQVqDHzZNz8RWTbe2quFrXgovhA71HmOQyG0jTPPnwMa/h9alRQcCfL6m
 e993+vhecXJ7wKyr38PCoRehSCBdPQFFHyBtsEQRjdRj0YzQ52zb
X-Received: by 2002:a05:7300:3b1a:b0:38d:8e2:1cae with SMTP id
 5a478bee46e88-38d08e2207fmr28140404eec.26.1798545273954; 
 Tue, 29 Dec 2026 03:54:33 -0800 (PST)
Received: from stoup ([43.252.115.83]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d38c24c0asm35541513eec.18.2026.12.29.03.54.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 03:54:33 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Chinmay Rath <rathc@linux.ibm.com>
Subject: [PULL 29/36] target/ppc: Widen CPUPPCState::hflags to 64 bits
Date: Tue, 29 Dec 2026 22:53:06 +1100
Message-ID: <20261229115314.2458236-31-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229115314.2458236-1-richard.henderson@linaro.org>
References: <20261229115314.2458236-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132c;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

env->hflags uses almost all 32 bits: HFLAGS_DMMU_IDX is
bit 29, and the composite dmmu_idx occupies bits 29..31.
Widen CPUPPCState::hflags and the helpers accessing it to
64 bits (adapting format strings), so more hflags can be
added.

Suggested-by: Chinmay Rath <rathc@linux.ibm.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261223103130.81198-24-philmd@mailo.com>
---
 target/ppc/cpu.h         |  2 +-
 target/ppc/cpu_init.c    |  2 +-
 target/ppc/helper_regs.c | 19 ++++++++++---------
 3 files changed, 12 insertions(+), 11 deletions(-)

diff --git a/target/ppc/cpu.h b/target/ppc/cpu.h
index 2f131ba650..29c94de8e0 100644
--- a/target/ppc/cpu.h
+++ b/target/ppc/cpu.h
@@ -1434,7 +1434,7 @@ struct CPUArchState {
 #endif
 
     /* These resources are used only in TCG */
-    uint32_t hflags;
+    uint64_t hflags;
     target_ulong hflags_compat_nmsr; /* for migration compatibility */
 
     /* Power management */
diff --git a/target/ppc/cpu_init.c b/target/ppc/cpu_init.c
index 331c96d3f7..fcf39e2ede 100644
--- a/target/ppc/cpu_init.c
+++ b/target/ppc/cpu_init.c
@@ -7608,7 +7608,7 @@ void ppc_cpu_dump_state(CPUState *cs, FILE *f, int flags)
                  env->nip, env->lr, env->ctr, cpu_read_xer(env),
                  cs->cpu_index);
     qemu_fprintf(f, "MSR " TARGET_FMT_lx " HID0 " TARGET_FMT_lx "  HF "
-                 "%08x iidx %d didx %d\n",
+                 "%016" PRIx64 " iidx %d didx %d\n",
                  env->msr, env->spr[SPR_HID0], env->hflags,
                  ppc_env_mmu_index(env, true), ppc_env_mmu_index(env, false));
 #if !defined(CONFIG_USER_ONLY)
diff --git a/target/ppc/helper_regs.c b/target/ppc/helper_regs.c
index acf74c543a..0ed188c4d7 100644
--- a/target/ppc/helper_regs.c
+++ b/target/ppc/helper_regs.c
@@ -81,9 +81,9 @@ static bool hreg_check_bhrb_enable(CPUPPCState *env)
 }
 #endif
 
-static uint32_t hreg_compute_pmu_hflags_value(CPUPPCState *env)
+static uint64_t hreg_compute_pmu_hflags_value(CPUPPCState *env)
 {
-    uint32_t hflags = 0;
+    uint64_t hflags = 0;
 #if defined(TARGET_PPC64)
     target_ulong mmcr0 = env->spr[SPR_POWER_MMCR0];
 
@@ -114,9 +114,9 @@ static uint32_t hreg_compute_pmu_hflags_value(CPUPPCState *env)
 }
 
 /* Mask of all PMU hflags */
-static uint32_t hreg_compute_pmu_hflags_mask(CPUPPCState *env)
+static uint64_t hreg_compute_pmu_hflags_mask(CPUPPCState *env)
 {
-    uint32_t hflags_mask = 0;
+    uint64_t hflags_mask = 0;
 #if defined(TARGET_PPC64)
     hflags_mask |= 1 << HFLAGS_PMCC0;
     hflags_mask |= 1 << HFLAGS_PMCC1;
@@ -128,11 +128,11 @@ static uint32_t hreg_compute_pmu_hflags_mask(CPUPPCState *env)
     return hflags_mask;
 }
 
-static uint32_t hreg_compute_hflags_value(CPUPPCState *env)
+static uint64_t hreg_compute_hflags_value(CPUPPCState *env)
 {
     target_ulong msr = env->msr;
     uint32_t ppc_flags = env->flags;
-    uint32_t hflags = 0;
+    uint64_t hflags = 0;
     uint32_t msr_mask;
 
     /* Some bits come straight across from MSR. */
@@ -264,13 +264,14 @@ void hreg_update_pmu_hflags(CPUPPCState *env)
 TCGTBCPUState ppc_get_tb_cpu_state(CPUState *cs)
 {
     CPUPPCState *env = cpu_env(cs);
-    uint32_t hflags_current = env->hflags;
+    uint64_t hflags_current = env->hflags;
 
 #ifdef CONFIG_DEBUG_TCG
-    uint32_t hflags_rebuilt = hreg_compute_hflags_value(env);
+    uint64_t hflags_rebuilt = hreg_compute_hflags_value(env);
     if (unlikely(hflags_current != hflags_rebuilt)) {
         cpu_abort(env_cpu(env),
-                  "TCG hflags mismatch (current:0x%08x rebuilt:0x%08x)\n",
+                  "TCG hflags mismatch "
+                  "(current:0x%016" PRIx64 " rebuilt:0x%016" PRIx64 ")\n",
                   hflags_current, hflags_rebuilt);
     }
 #endif
-- 
2.53.0


