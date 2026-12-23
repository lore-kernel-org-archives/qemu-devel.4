Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BC90606A337
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 10:34:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=EM8ACqXz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgJeN-0003Ex-1J; Wed, 23 Dec 2026 05:32:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xgJeL-00037v-LO
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 05:32:49 -0500
Received: from msg-1.mailo.com ([213.182.54.11] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xgJeJ-0007g2-Ud
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 05:32:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798021966; bh=4y2SNlrR3Kexlvm0JtJnfp1ACgllv0ys4IuQnN3QGvY=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=EM8ACqXzkwn66tZ7aQwiWf0ALJQtKZGfFykGYwBFenHI/7MG0SE5QFR7NwtPRXt3p
 t4DUoZC/h4R1ga6AJtkTR7E6BMJebafAZwHd7CC00Q9+T5QMJv2yk9ZhIKGTphkbBT
 9BkGcCWpL1GMYdihVPIFegjaJ4mO1P0lcEzR5Jxg=
Received: by be1-2.in.mailobj.net [192.168.91.12] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Wed, 23 Dec 2026 11:32:46 +0100 (CET)
X-EA-Auth: 81vjCZMZEGi5NzFdcGt5+OfpX98YUmQKVKhD88dEJAxRoD9CTHL1+ixUuqVuveZgAqO92CwmgQnYfnelEpeLP0V4w0BDwNAG
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v2 19/23] target/sparc: Use 64-bit TB flags
Date: Wed, 23 Dec 2026 11:31:26 +0100
Message-ID: <20261223103130.81198-20-philmd@mailo.com>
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

TranslationBlock::flags and TCGTBCPUState::flags are now
64-bit, use matching types for the values derived from them.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Reviewed-by: Anton Johansson <anjo@rev.ng>
---
 target/sparc/cpu.h | 4 ++--
 target/sparc/cpu.c | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/target/sparc/cpu.h b/target/sparc/cpu.h
index 3c1ba223eb25..4ac6e95307a4 100644
--- a/target/sparc/cpu.h
+++ b/target/sparc/cpu.h
@@ -742,7 +742,7 @@ trap_state* cpu_tsptr(CPUSPARCState* env);
 #define TB_FLAG_FSR_QNE      (1 << 8)
 #define TB_FLAG_ASI_SHIFT    24
 
-static inline bool tb_fpu_enabled(int tb_flags)
+static inline bool tb_fpu_enabled(uint64_t tb_flags)
 {
 #if defined(CONFIG_USER_ONLY)
     return true;
@@ -751,7 +751,7 @@ static inline bool tb_fpu_enabled(int tb_flags)
 #endif
 }
 
-static inline bool tb_am_enabled(int tb_flags)
+static inline bool tb_am_enabled(uint64_t tb_flags)
 {
 #ifndef TARGET_SPARC64
     return false;
diff --git a/target/sparc/cpu.c b/target/sparc/cpu.c
index 77294136988b..436e1ada97eb 100644
--- a/target/sparc/cpu.c
+++ b/target/sparc/cpu.c
@@ -723,7 +723,7 @@ static void sparc_cpu_synchronize_from_tb(CPUState *cs,
 static TCGTBCPUState sparc_get_tb_cpu_state(CPUState *cs)
 {
     CPUSPARCState *env = cpu_env(cs);
-    uint32_t flags = cpu_mmu_index(cs, false);
+    uint64_t flags = cpu_mmu_index(cs, false);
 
 #ifndef CONFIG_USER_ONLY
     if (cpu_supervisor_mode(env)) {
@@ -742,7 +742,7 @@ static TCGTBCPUState sparc_get_tb_cpu_state(CPUState *cs)
     if ((env->pstate & PS_PEF) && (env->fprs & FPRS_FEF)) {
         flags |= TB_FLAG_FPU_ENABLED;
     }
-    flags |= env->asi << TB_FLAG_ASI_SHIFT;
+    flags |= (uint64_t)env->asi << TB_FLAG_ASI_SHIFT;
 #else
     if (env->psref) {
         flags |= TB_FLAG_FPU_ENABLED;
-- 
2.55.0




