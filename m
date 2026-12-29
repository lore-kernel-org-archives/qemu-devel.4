Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CCDD606A682
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:54:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HifWPfhB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiVmV-0002zb-VU; Tue, 29 Dec 2026 06:54:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVmU-0002oq-Bb
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:54:18 -0500
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVmS-0000a8-B7
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:54:18 -0500
Received: by mail-dy1-x132a.google.com with SMTP id
 5a478bee46e88-33bf40b0c8bso11015618eec.0
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 03:54:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798545254; x=1799150054; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=MjxQwjAdudyv+Ffcghelfp2vLgabn6F1f8kBppDgpaE=;
 b=HifWPfhBXRithyQk7JFjgkNEI752CstQAsP+/aNV04D8pTK1kbXsYSJf9NVNQrRZOP
 HJ5BblceG5CcbY/tvSrSkkYggSlVqgaoBxSMqk2bTh/7spa4+hiEzRoMNCugSexeSd/z
 x9NKBFaODXreFF6hZjBGOAx64th3rRdjb4fyGPlo5UwXJoHgTD5VWIRXLGtjqhPL4NhV
 QmIhYtWEvKFeg87T90zU2FQpOGnwdlMsXduYppJf+VS6GcfeSnMhNBLXhOkIp41ur+dI
 Sw/Uao/JIxprguBYL4jz2LFDwP2O6z0LCjwgRLKmSiGco3Ur0tTrSxdSUVvVasiGuXMD
 825w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798545254; x=1799150054;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MjxQwjAdudyv+Ffcghelfp2vLgabn6F1f8kBppDgpaE=;
 b=Fw+nWl3Rh74UN0z5tfDoll37Pjg5ducg8F4l4bscQMggmEyaOX+nsJpon4O0S0JuHq
 TifMG71iod+Cb1DkczpBNeoEejvKONnkEQOe+1hjn/bcI2OTrSBs1SZXtbyy8Ayo0uCw
 9GmuLptPD1vA6IaXzDRSgyVxGb+6ZZwUGrJZAnHHkreR/uItU2QuO8Y2YwzrZdcIQuzc
 TZy9H7cFeTUC7KGD+hePodhRLhTO4m2HveSc6gp6UZdLQgD/w/rYeRb9/wXqHL7LS1jX
 OJBYct6cjG9JpMKsOSob1c0rlVgL7ptUQGsE2hh/pTC1XirGns2vBebQETFFlqo0j6IY
 VEfw==
X-Gm-Message-State: AB4q+uEax6hlJtzPO9CT4iZmaa9+WWyqjwPEH3GYY4JzAPzS75vidgYb
 B2uEQI60PGG6E28qgKD9ElZWgf/N04+nUX/794ef6QujkfVRNEw5RjSz7iBHMl6ueM1D+6e6r28
 s23mbtzA=
X-Gm-Gg: AZFdTZeA2OlEG1GaT/mZrjSdjqPcS960c6nD8o3a9bXeqLasvuEUwcM+2VjodVeD84m
 3FJf8RdsgDWFNEd9jpxJL6cOhTrTFWp2DhcujOffmQz0j4eeIyP4/l3lWcuprrH6SNV1OR9AY7U
 zM4XIFfo1X6JBn5vw2+hOhKroilHPm7MOtQBvP8QmappLyEdxBFwMlKFwstG6HPmerCWmgR0JTI
 ELRdtXVj1YOJ4qNsML78N/frKGJGpRx/omBrhy8ZzQVA8rRRT0WDJ9BfLXqjpnni+Gfj1XoKB5k
 3kgabFqVdjy+oM+JSpK4OyQLKWgS2LmAWCcs9OvGuHh81j4xvWvEiCVt1kHRYmIx13PftB5CkS9
 FKPpuEnbfh4h1Lo/+BP0p5kJoHSQJ0ePieWihxrTksDGpWBfd4Hk2PPnduCQD8LudCA+uFoUcpz
 P1ZbbZHOhJSzu9u++az+9KqWGcST7fHq0yHUGwHHoq3G1DzJSmwIbJygi/SUwnAnhnrmk4XtGKI
 /p1vw2VN7vRFyC2kmIDQLoSZOZLmcyPmW1mX82v1ctutqVcV0zYqQIxV0HXyZBB/qejsLoc99G6
 sjGXew0/UwX+0hdcRw17gfq9XAJ88H3yTMx0i+/E6WjSKwUjikqk
X-Received: by 2002:a05:693c:37ca:b0:38a:91d3:194d with SMTP id
 5a478bee46e88-38b2785a78dmr34535305eec.9.1798545253506; 
 Tue, 29 Dec 2026 03:54:13 -0800 (PST)
Received: from stoup ([43.252.115.83]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d38c24c0asm35541513eec.18.2026.12.29.03.54.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 03:54:13 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Anton Johansson <anjo@rev.ng>, Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 21/36] target/riscv: Partially revert use of tb->cs_base
Date: Tue, 29 Dec 2026 22:52:58 +1100
Message-ID: <20261229115314.2458236-23-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229115314.2458236-1-richard.henderson@linaro.org>
References: <20261229115314.2458236-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132a;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132a.google.com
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

Partially revert commit 1c88ab9e77bd ("target/riscv: Use the
tb->cs_base as the extend tb flags"): now that TranslationBlock::flags
is 64-bit, keep only misa_ext in tb->cs_base (as in 55b490b58fbf) and
move the other extended flags (ALTFMT, BIG_ENDIAN, SDEXT_STEP) into
TB_FLAGS at bits 32+.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Reviewed-by: Anton Johansson <anjo@rev.ng>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261223103130.81198-16-philmd@mailo.com>
---
 include/exec/translation-block.h |  2 +-
 target/riscv/cpu.h               |  8 +++-----
 target/riscv/tcg/tcg-cpu.c       | 12 +++++-------
 target/riscv/tcg/translate.c     |  7 +++----
 4 files changed, 12 insertions(+), 17 deletions(-)

diff --git a/include/exec/translation-block.h b/include/exec/translation-block.h
index 5a7a638b08..418ef6f94c 100644
--- a/include/exec/translation-block.h
+++ b/include/exec/translation-block.h
@@ -65,7 +65,7 @@ struct TranslationBlock {
      * arm: an extension of tb->flags,
      * s390x: instruction data for EXECUTE,
      * sparc: the next pc of the instruction queue (for delay slots),
-     * riscv: an extension of tb->flags.
+     * riscv: misa_ext.
      */
     uint64_t cs_base;
 
diff --git a/target/riscv/cpu.h b/target/riscv/cpu.h
index a32e02b726..5bd375a0c3 100644
--- a/target/riscv/cpu.h
+++ b/target/riscv/cpu.h
@@ -784,12 +784,10 @@ FIELD(TB_FLAGS, BCFI_ENABLED, 28, 1)
 /* If pointer masking should be applied and address sign extended */
 FIELD(TB_FLAGS, PM_PMM, 29, 2)
 FIELD(TB_FLAGS, PM_SIGNEXTEND, 31, 1)
-
-FIELD(EXT_TB_FLAGS, MISA_EXT, 0, 32)
-FIELD(EXT_TB_FLAGS, ALTFMT, 32, 1)
-FIELD(EXT_TB_FLAGS, BIG_ENDIAN, 33, 1)
+FIELD(TB_FLAGS, ALTFMT, 32, 1)
+FIELD(TB_FLAGS, BIG_ENDIAN, 33, 1)
 /* sdext single-step needs a TB flag to build 1-insn TBs */
-FIELD(EXT_TB_FLAGS, SDEXT_STEP, 34, 1)
+FIELD(TB_FLAGS, SDEXT_STEP, 34, 1)
 
 #ifdef TARGET_RISCV32
 #define riscv_cpu_mxl(env)  ((void)(env), MXL_RV32)
diff --git a/target/riscv/tcg/tcg-cpu.c b/target/riscv/tcg/tcg-cpu.c
index 590be0d90d..dbc1c12686 100644
--- a/target/riscv/tcg/tcg-cpu.c
+++ b/target/riscv/tcg/tcg-cpu.c
@@ -105,7 +105,6 @@ static TCGTBCPUState riscv_get_tb_cpu_state(CPUState *cs)
     RISCVCPU *cpu = env_archcpu(env);
     RISCVExtStatus fs, vs;
     uint64_t flags = 0;
-    uint64_t ext_flags = 0;
     bool pm_signext = riscv_cpu_virt_mem_enabled(env, false);
 
     if (cpu->cfg.ext_zve32x) {
@@ -136,7 +135,7 @@ static TCGTBCPUState riscv_get_tb_cpu_state(CPUState *cs)
         flags = FIELD_DP64(flags, TB_FLAGS, VMA,
                            FIELD_EX64(env->vtype, VTYPE, VMA));
         flags = FIELD_DP64(flags, TB_FLAGS, VSTART_EQ_ZERO, env->vstart == 0);
-        ext_flags = FIELD_DP64(ext_flags, EXT_TB_FLAGS, ALTFMT, altfmt);
+        flags = FIELD_DP64(flags, TB_FLAGS, ALTFMT, altfmt);
     } else {
         flags = FIELD_DP64(flags, TB_FLAGS, VILL, 1);
     }
@@ -194,19 +193,18 @@ static TCGTBCPUState riscv_get_tb_cpu_state(CPUState *cs)
     flags = FIELD_DP64(flags, TB_FLAGS, PM_PMM, riscv_pm_get_pmm(env));
     flags = FIELD_DP64(flags, TB_FLAGS, PM_SIGNEXTEND, pm_signext);
 
-    ext_flags = FIELD_DP64(ext_flags, EXT_TB_FLAGS, MISA_EXT, env->misa_ext);
-    ext_flags = FIELD_DP64(ext_flags, EXT_TB_FLAGS, BIG_ENDIAN,
-                           mo_endian_env(env) == MO_BE);
+    flags = FIELD_DP64(flags, TB_FLAGS, BIG_ENDIAN,
+                       mo_endian_env(env) == MO_BE);
 #ifndef CONFIG_USER_ONLY
     if (cpu->cfg.ext_sdext && !env->debug_mode && (env->dcsr & DCSR_STEP)) {
-        ext_flags = FIELD_DP64(ext_flags, EXT_TB_FLAGS, SDEXT_STEP, 1);
+        flags = FIELD_DP64(flags, TB_FLAGS, SDEXT_STEP, 1);
     }
 #endif
 
     return (TCGTBCPUState){
         .pc = env->xl == MXL_RV32 ? env->pc & UINT32_MAX : env->pc,
         .flags = flags,
-        .cs_base = ext_flags,
+        .cs_base = env->misa_ext,
     };
 }
 
diff --git a/target/riscv/tcg/translate.c b/target/riscv/tcg/translate.c
index 36f704be65..6cd06441c6 100644
--- a/target/riscv/tcg/translate.c
+++ b/target/riscv/tcg/translate.c
@@ -1326,7 +1326,6 @@ static void riscv_tr_init_disas_context(DisasContextBase *dcbase, CPUState *cs)
     RISCVCPUClass *mcc = RISCV_CPU_GET_CLASS(cs);
     RISCVCPU *cpu = RISCV_CPU(cs);
     uint64_t tb_flags = ctx->base.tb->flags;
-    uint64_t ext_tb_flags = ctx->base.tb->cs_base;
 
     ctx->pc_save = ctx->base.pc_first;
     ctx->priv = FIELD_EX64(tb_flags, TB_FLAGS, PRIV);
@@ -1346,7 +1345,7 @@ static void riscv_tr_init_disas_context(DisasContextBase *dcbase, CPUState *cs)
     ctx->cfg_vta_all_1s = cpu->cfg.rvv_ta_all_1s;
     ctx->vstart_eq_zero = FIELD_EX64(tb_flags, TB_FLAGS, VSTART_EQ_ZERO);
     ctx->vl_eq_vlmax = FIELD_EX64(tb_flags, TB_FLAGS, VL_EQ_VLMAX);
-    ctx->altfmt = FIELD_EX64(ext_tb_flags, EXT_TB_FLAGS, ALTFMT);
+    ctx->altfmt = FIELD_EX64(tb_flags, TB_FLAGS, ALTFMT);
     ctx->misa_mxl_max = mcc->def->misa_mxl_max;
     ctx->xl = FIELD_EX64(tb_flags, TB_FLAGS, XL);
     ctx->address_xl = FIELD_EX64(tb_flags, TB_FLAGS, AXL);
@@ -1364,11 +1363,11 @@ static void riscv_tr_init_disas_context(DisasContextBase *dcbase, CPUState *cs)
     ctx->bcfi_enabled = FIELD_EX64(tb_flags, TB_FLAGS, BCFI_ENABLED);
     ctx->fcfi_lp_expected = FIELD_EX64(tb_flags, TB_FLAGS, FCFI_LP_EXPECTED);
     ctx->fcfi_enabled = FIELD_EX64(tb_flags, TB_FLAGS, FCFI_ENABLED);
-    ctx->sdext_step = FIELD_EX64(ext_tb_flags, EXT_TB_FLAGS, SDEXT_STEP);
+    ctx->sdext_step = FIELD_EX64(tb_flags, TB_FLAGS, SDEXT_STEP);
     ctx->zero = tcg_constant_tl(0);
     ctx->virt_inst_excp = false;
     ctx->decoders = cpu->decoders;
-    ctx->mo_endianness = FIELD_EX64(ext_tb_flags, EXT_TB_FLAGS, BIG_ENDIAN)
+    ctx->mo_endianness = FIELD_EX64(tb_flags, TB_FLAGS, BIG_ENDIAN)
                          ? MO_BE : MO_LE;
 }
 
-- 
2.53.0


