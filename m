Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87AAF606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:54:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=c266Gqbd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiVm5-0001WT-6C; Tue, 29 Dec 2026 06:53:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVm2-0001VA-R7
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:53:50 -0500
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVm1-0006DF-36
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:53:50 -0500
Received: by mail-dy1-x132d.google.com with SMTP id
 5a478bee46e88-38af265f23cso13592537eec.1
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 03:53:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798545227; x=1799150027; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=fsYiiZw6O5B+AFxMP5Dpu+QUyNy1fIeQHSrCa4UGljE=;
 b=c266GqbdCj7EEVsPYIC0qGXw2nd4I/8gF2vMoJm7uedvfMEGLvtW4wDPE6AzRDX82z
 mdByO33RCb3cIhYeRt2X8V9lSY/mWMBxeTyG7sqdHY6tUZc5niyTSshl/yp4N7O57hTB
 pQb1zvZk6BCMX3//OduS97yBffqL0H11eUY0vSLiyKStmejWXQG5bcORP3B71Jyb3U9X
 NGF5EhQ7+ILc6Oqs65th83bC/Je0eLbytzOS3QmHqHEoTQtAwd8HwiREBlVhRkL6p98a
 PrFOCUrTRiam/Lo/Ds62lgGNUEhbVA22CSc4GYxYI4c4NlCx2UgeaFuKOY7viDYPPvLu
 w+Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798545227; x=1799150027;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fsYiiZw6O5B+AFxMP5Dpu+QUyNy1fIeQHSrCa4UGljE=;
 b=D9IVMuiZAzuWGTevakBdLlC+W4u8oQUmmSQ+iQ25j7/eK2aGM+Zplzv7jCh54hpE0d
 IcmPXigBlnpPBW1WUkJYE+zE8+cIlAXM9p0SJBQ8fU5adNAc1CECBKZIAjUOB1BSh9hS
 3JbnBDtRt2Yg0UuxXQYCbq1ZDjpF8WG7qBIbt3wlxMbf5DoqJGZ9v8TAMK6po0hXq9b3
 IwbkOBgnb5XpyB1QVtdDZLTQ2MDmMaPaqEKdTy+3cAiTaKTaY4Zkru7ZAt54vIzn6iGc
 SUISstjk78qlXmbB+Ve5A0hncxD+M+Bj9ypcJOBAsje9mzPhDViFak0oQKL+5cmTeut0
 3f/g==
X-Gm-Message-State: AB4q+uG69lAKeB9I7au+wX3WuecA/Sm1FtS6b4VYZYkzGWnO4Ai/GGeb
 i3ePKSlSAo1u6VtFzPBE/SsPHwMJwSo32NCh/iEph0cgBH0J7UAQN2d/oYeFExmH8iIp4+kMXcn
 9YlBBwaE=
X-Gm-Gg: AZFdTZfbeG1ZleeCXzoDHIj5vPJ0PbflKiSIx60RqsACN+du9b7co0p4oAVCizJ6A3D
 yY1zpoR2d78REOOv2zPv2Gv5g9GRuSi4OMebcuCx/C858OjW6r5nxfYswfaeOcYQ7oV7OXyAwgH
 vUsxp5pWvICym0f2QoiuhSKlnzdNrLxPlbD/tf5d0NRfa1+VQ2zKz9tHUsQRV9wdSr+EZmradBz
 6lFjyLNICtxrDgWlOo5FSfRlTkwMXOGGyUAE2a/YnvES6m7R8jxqCm3gWZSJuk50DyDFvLlIWjb
 lG9WIfclZCPYYGueQxdmnmtiGthQFyGWQMiIWSnSAfEmqGxoLPhIlONKf5+Njg1Wpv+cqch9N64
 HgsH5Cl7eFeYgyie7jHqLEMF1ZM36dyWecuWhuAD/5DUt6Phq0oBomjKnAsiYsr0PrRlJo8Ctfk
 f9qnnr6wGjCkmubczUkIgGGVExp8Zyl9cJvW3hMWjnz5KZK1exW51IK3G646u1JjrAJpOtj0xni
 /8IcI/U9DaI4wvz2MaX7VAUybEMNVAzLX2VZQ7I9C+boSwJbhPLqnqRuKDJgnWKOymgT8JMPUa8
 fXEg6LgbP08EwC0wQNy97gF16omvcALNGX9v6yVmPZcHfRkpWsAk
X-Received: by 2002:a05:7300:7256:b0:38a:44df:5d19 with SMTP id
 5a478bee46e88-38b277eaaa9mr30520358eec.19.1798545227334; 
 Tue, 29 Dec 2026 03:53:47 -0800 (PST)
Received: from stoup ([43.252.115.83]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d38c24c0asm35541513eec.18.2026.12.29.03.53.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 03:53:47 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Brian Cain <brian.cain@oss.qualcomm.com>
Subject: [PULL 11/36] target/hexagon: Use 64-bit TB flags
Date: Tue, 29 Dec 2026 22:52:48 +1100
Message-ID: <20261229115314.2458236-13-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229115314.2458236-1-richard.henderson@linaro.org>
References: <20261229115314.2458236-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132d;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132d.google.com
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

TranslationBlock::flags and TCGTBCPUState::flags are now
64-bit, use matching types for the values derived from them.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Reviewed-by: Brian Cain <brian.cain@oss.qualcomm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261223103130.81198-6-philmd@mailo.com>
---
 target/hexagon/cpu.c       | 16 ++++++++--------
 target/hexagon/translate.c | 16 ++++++++--------
 2 files changed, 16 insertions(+), 16 deletions(-)

diff --git a/target/hexagon/cpu.c b/target/hexagon/cpu.c
index b3a43cd93e..3b0156b6c5 100644
--- a/target/hexagon/cpu.c
+++ b/target/hexagon/cpu.c
@@ -376,13 +376,13 @@ static TCGTBCPUState hexagon_get_tb_cpu_state(CPUState *cs)
 {
     CPUHexagonState *env = cpu_env(cs);
     vaddr pc = env->gpr[HEX_REG_PC];
-    uint32_t hex_flags = 0;
+    uint64_t hex_flags = 0;
 #ifndef CONFIG_USER_ONLY
     HexagonCPU *cpu;
 #endif
 
     if (pc == env->gpr[HEX_REG_SA0]) {
-        hex_flags = FIELD_DP32(hex_flags, TB_FLAGS, IS_TIGHT_LOOP, 1);
+        hex_flags = FIELD_DP64(hex_flags, TB_FLAGS, IS_TIGHT_LOOP, 1);
     }
     if (pc & PCALIGN_MASK) {
         env->cause_code = HEX_CAUSE_PC_NOT_ALIGNED;
@@ -391,18 +391,18 @@ static TCGTBCPUState hexagon_get_tb_cpu_state(CPUState *cs)
 
 #ifndef CONFIG_USER_ONLY
     cpu = env_archcpu(env);
-    hex_flags = FIELD_DP32(hex_flags, TB_FLAGS, MMU_INDEX,
+    hex_flags = FIELD_DP64(hex_flags, TB_FLAGS, MMU_INDEX,
                            cpu_mmu_index(env_cpu(env), false));
-    hex_flags = FIELD_DP32(hex_flags, TB_FLAGS, HVX_COPROC_ENABLED,
+    hex_flags = FIELD_DP64(hex_flags, TB_FLAGS, HVX_COPROC_ENABLED,
                            cpu->hvx_ctx[0] &&
                            GET_SSR_FIELD(SSR_XE, env->t_sreg[HEX_SREG_SSR]));
-    hex_flags = FIELD_DP32(hex_flags, TB_FLAGS, CPU_MODE,
+    hex_flags = FIELD_DP64(hex_flags, TB_FLAGS, CPU_MODE,
                            get_cpu_mode(env));
     /* Single-step applies only to user and guest mode packets */
-    hex_flags = FIELD_DP32(hex_flags, TB_FLAGS, SS_ACTIVE,
+    hex_flags = FIELD_DP64(hex_flags, TB_FLAGS, SS_ACTIVE,
                            GET_SSR_FIELD(SSR_SS, env->t_sreg[HEX_SREG_SSR]) &&
                            get_cpu_mode(env) != HEX_CPU_MODE_MONITOR);
-    hex_flags = FIELD_DP32(hex_flags, TB_FLAGS, HMX_COPROC_ENABLED,
+    hex_flags = FIELD_DP64(hex_flags, TB_FLAGS, HMX_COPROC_ENABLED,
                            cpu->hmx &&
                            GET_SSR_FIELD(SSR_XE2, env->t_sreg[HEX_SREG_SSR]));
     /* Like the MMU index, this runs per TB lookup: read SYSCFG unlocked. */
@@ -411,7 +411,7 @@ static TCGTBCPUState hexagon_get_tb_cpu_state(CPUState *cs)
                                hexagon_globalreg_read_syscfg_unlocked(
                                    cpu->globalregs)));
 #else
-    hex_flags = FIELD_DP32(hex_flags, TB_FLAGS, MMU_INDEX, MMU_USER_IDX);
+    hex_flags = FIELD_DP64(hex_flags, TB_FLAGS, MMU_INDEX, MMU_USER_IDX);
 #endif
 
     return (TCGTBCPUState){ .pc = pc, .flags = hex_flags };
diff --git a/target/hexagon/translate.c b/target/hexagon/translate.c
index e288b769e2..df617befb3 100644
--- a/target/hexagon/translate.c
+++ b/target/hexagon/translate.c
@@ -1720,34 +1720,34 @@ static void hexagon_tr_init_disas_context(DisasContextBase *dcbase,
 {
     DisasContext *ctx = container_of(dcbase, DisasContext, base);
     HexagonCPU *hex_cpu = env_archcpu(cpu_env(cs));
-    uint32_t hex_flags = dcbase->tb->flags;
+    uint64_t hex_flags = dcbase->tb->flags;
 
-    ctx->mem_idx = FIELD_EX32(hex_flags, TB_FLAGS, MMU_INDEX);
+    ctx->mem_idx = FIELD_EX64(hex_flags, TB_FLAGS, MMU_INDEX);
 #ifndef CONFIG_USER_ONLY
     ctx->hlx_coproc_enabled = hex_cpu->hlx != NULL &&
                               hex_cpu->hlx->contexts_bitmap != 0;
     ctx->hlx_check_emitted = false;
 #endif
     ctx->branch_cond = TCG_COND_NEVER;
-    ctx->is_tight_loop = FIELD_EX32(hex_flags, TB_FLAGS, IS_TIGHT_LOOP);
+    ctx->is_tight_loop = FIELD_EX64(hex_flags, TB_FLAGS, IS_TIGHT_LOOP);
     ctx->short_circuit = hex_cpu->cfg.short_circuit;
     ctx->hex_def = HEXAGON_CPU_GET_CLASS(hex_cpu)->hex_def;
     ctx->ieee_fp_extension = hex_cpu->cfg.ieee_fp_extension;
 #ifndef CONFIG_USER_ONLY
     ctx->hvx_coproc_enabled =
-        FIELD_EX32(hex_flags, TB_FLAGS, HVX_COPROC_ENABLED);
+        FIELD_EX64(hex_flags, TB_FLAGS, HVX_COPROC_ENABLED);
     ctx->hvx_check_emitted = false;
-    ctx->pmu_enabled = FIELD_EX32(hex_flags, TB_FLAGS, PMU_ENABLED);
+    ctx->pmu_enabled = FIELD_EX64(hex_flags, TB_FLAGS, PMU_ENABLED);
     memset(&ctx->pmu_pend, 0, sizeof(ctx->pmu_pend));
-    ctx->cpu_mode = FIELD_EX32(hex_flags, TB_FLAGS, CPU_MODE);
-    ctx->ss_active = FIELD_EX32(hex_flags, TB_FLAGS, SS_ACTIVE);
+    ctx->cpu_mode = FIELD_EX64(hex_flags, TB_FLAGS, CPU_MODE);
+    ctx->ss_active = FIELD_EX64(hex_flags, TB_FLAGS, SS_ACTIVE);
     if (ctx->ss_active) {
         /* Step one packet, and let endloop0 branch within the packet */
         ctx->base.max_insns = 1;
         ctx->is_tight_loop = false;
     }
     ctx->hmx_coproc_enabled =
-        FIELD_EX32(hex_flags, TB_FLAGS, HMX_COPROC_ENABLED);
+        FIELD_EX64(hex_flags, TB_FLAGS, HMX_COPROC_ENABLED);
     ctx->hmx_check_emitted = false;
 #endif
 }
-- 
2.53.0


