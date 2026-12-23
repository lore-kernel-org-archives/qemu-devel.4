Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DCB0606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 10:34:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=fJJPcYoS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgJet-0003zV-Ig; Wed, 23 Dec 2026 05:33:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xgJeb-0003Yr-4M
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 05:33:08 -0500
Received: from msg-1.mailo.com ([213.182.54.11] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xgJeZ-0001V9-CH
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 05:33:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798021981; bh=C9MPjr+JOfx0sfdcIWNGZRP272P+aWlAbm0Ar/W8Ckc=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=fJJPcYoSCWjqFNbsqSQUkany0RD0N+A3auVSBtjMLbbZ5VB8ag137QYeUU8KZMGje
 Ejj9FMqO3k/fvnb++Cs8hFV2g1y7MCKYQ7yEOCkHfGpPRkBdCjoxpBd91lFmCe/7St
 M89j5tmFTF/ekAHe+tpy5XcDjpX4DK81l0DYOolw=
Received: by be1-7.in.mailobj.net [192.168.91.17] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Wed, 23 Dec 2026 11:33:01 +0100 (CET)
X-EA-Auth: LsEY01+nKCEC4KPHMgxXPWiEqHGUN2TrQ/266sNr2ecucC+uyncTWCc01E8GOU5mx43O7/k4IK0rJSHaNmROhscQssfZhiQ6
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v2 23/23] target/ppc: Widen CPUPPCState::hflags to 64 bits
Date: Wed, 23 Dec 2026 11:31:30 +0100
Message-ID: <20261223103130.81198-24-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261223103130.81198-1-philmd@mailo.com>
References: <20261223103130.81198-1-philmd@mailo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.11; envelope-from=philmd@mailo.com;
 helo=mailo.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
---
 target/ppc/cpu.h         |  2 +-
 target/ppc/cpu_init.c    |  2 +-
 target/ppc/helper_regs.c | 19 ++++++++++---------
 3 files changed, 12 insertions(+), 11 deletions(-)

diff --git a/target/ppc/cpu.h b/target/ppc/cpu.h
index 0f44096bad77..c8c9578f413f 100644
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
index 7f3036d903ea..8675a8d772f4 100644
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
index acf74c543a17..0ed188c4d70b 100644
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
2.55.0




