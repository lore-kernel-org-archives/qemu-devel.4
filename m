Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEC92606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:55:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=F8R9vmGa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiVmY-0003AR-W5; Tue, 29 Dec 2026 06:54:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVmV-0002z5-Oa
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:54:19 -0500
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVmT-0000pQ-Vj
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:54:19 -0500
Received: by mail-dy1-x132d.google.com with SMTP id
 5a478bee46e88-38a3a7cb097so11581506eec.0
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 03:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798545256; x=1799150056; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=wh4aLqRRvLvxnsijQsxpAFAGNqbtWXeAAllPvQETTnI=;
 b=F8R9vmGand3WI4bbsx85KmwuE7VgLm5OVM9Ald0maVIUdJCKm9Z4qqzTUYGM3/4TWm
 S7mqN1MNKYCav7Q+loO34g5s7YIe9y8ncI3uFO7/aGDL6xtaI6er+HdQbPx5U1KKLUDF
 cjNNq5wlYUAJ2m9pmr/tbQ4LTp9/zx+UXTWYsa1S10a76L3sNOoAG7pejLAxC6BTabgF
 Pa3YFIj1eBW1EjvznLp9FqoiotNFYsVdLvIgg77nsApuvlN6883S6nnlhC6/U2qOWUbN
 T+ol4+ROuod7sPcGxmbN+XCYvCoobEGRPWG94FfIFTRDlBb3Zrc9bjzP+JKK/bWerUNr
 suKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798545256; x=1799150056;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wh4aLqRRvLvxnsijQsxpAFAGNqbtWXeAAllPvQETTnI=;
 b=otPWFU2X20KOuFAu2oz59tBXjF6CGoERvVJUHhSIyQY9b6dEW1Lx2rkVp55MTzbVCw
 x7q32JoNHlSXst4RWsulvRr13+08q7yzq8PeXuRPDsG2EByiAQ5JzGqecx6Y7r6cyjDW
 y5Pqkv2qQt9s08JuJ9ikBeKqyGAIo3Qy7huJi0KIWGGDWNkzn4UpudAthNT7LtCvjdQX
 DTAEuHqUKOty6yF1FQSrIwYJW0bwZj2DBGOBrnk8Vky2HdjdVEClCVlhmnGPjnOCHjrv
 CpJUd6qecQHTYszFS8vmj5qBtrYvlVSjc2lrPedQKkKgoMEHrOzkSvQosoqL5Dnxhw/9
 034w==
X-Gm-Message-State: AB4q+uFnEcJfVrw30yGGRaInfv67ou1twB8vDLjUuHAc/RX68/Mf1eka
 i/igXim2cGEaML8J03dRPUC7whMMcHooErG/yPBGLqrwW0ZGKjOJE2nxzjSUEErxums4YuB3Wrb
 goFwnJgw=
X-Gm-Gg: AZFdTZf0zRxlBZ09Of3GgQ78IUhgfjyJ9qMFWwo5tdKer58prks3l0R+VyH8pXVeUVt
 tM/hLZ13Hq1DeknHjtKtR2qcuV8PpxBzAe+299PpflxPbinwdGEfhRkftBIlkg7iSkMln61nyYB
 dAHI1aAKtNyHLRwqIxiZZWofrVnIj71gA1peidnGfKdSPspkTbUW5ZNAXHCkgeFZn5DyT2fr1Te
 Utcfh2Y7x1jYCKmIBa2VLry7fHIJYCv8sZxL3SA619+BpbVTqYC+G6vrR5r3SI3U3P+hOQu82jj
 0GDo6nT2i0DYAMp24NcTFtK14/oSVkBYmB8AYuYzjjTv8x4GoZrnrx4pMNMzLqEwx1EEI45HC8H
 ZhZ4RlwopCvYjzHPumjs+Le1MvE6rPxlLJXOJ99ixtQZhJBMflczYO6q1OmkQzyUxzCvpP/TYWF
 Hkl4MQr1UkWfdzgLnRfmwYxnkcUFdELzKGmrl++SdlG7WrEnsl18yBNA2C0NtimUbCNdAZcaJIJ
 thyD7ru99xLkoD9rcRUhjiOiWky2CrBZo017yU2VUzKTzJZ6f+DNKGINYyhizYVZPFAoJbUURP1
 zCdsy3Ktx09UjoM2XRspuu8k2JKaOQCJyb5iyIkLEiRsVIJNgsXk
X-Received: by 2002:a05:7300:fe0b:b0:38a:a795:b881 with SMTP id
 5a478bee46e88-38b278b2660mr32058559eec.14.1798545256375; 
 Tue, 29 Dec 2026 03:54:16 -0800 (PST)
Received: from stoup ([43.252.115.83]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d38c24c0asm35541513eec.18.2026.12.29.03.54.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 03:54:16 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Anton Johansson <anjo@rev.ng>, Yoshinori Sato <yoshinori.sato@nifty.com>
Subject: [PULL 22/36] target/rx: Use 64-bit TB flags
Date: Tue, 29 Dec 2026 22:52:59 +1100
Message-ID: <20261229115314.2458236-24-richard.henderson@linaro.org>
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
Reviewed-by: Anton Johansson <anjo@rev.ng>
Reviewed-by: Yoshinori Sato <yoshinori.sato@nifty.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261223103130.81198-17-philmd@mailo.com>
---
 target/rx/cpu.c       |  6 +++---
 target/rx/translate.c | 16 ++++++++--------
 2 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/target/rx/cpu.c b/target/rx/cpu.c
index 72bd7fe7f8..8fba419945 100644
--- a/target/rx/cpu.c
+++ b/target/rx/cpu.c
@@ -47,10 +47,10 @@ static vaddr rx_cpu_get_pc(CPUState *cs)
 static TCGTBCPUState rx_get_tb_cpu_state(CPUState *cs)
 {
     CPURXState *env = cpu_env(cs);
-    uint32_t flags = 0;
+    uint64_t flags = 0;
 
-    flags = FIELD_DP32(flags, PSW, PM, env->psw_pm);
-    flags = FIELD_DP32(flags, PSW, U, env->psw_u);
+    flags = FIELD_DP64(flags, PSW, PM, env->psw_pm);
+    flags = FIELD_DP64(flags, PSW, U, env->psw_u);
 
     return (TCGTBCPUState){ .pc = env->pc, .flags = flags };
 }
diff --git a/target/rx/translate.c b/target/rx/translate.c
index 1bacc7adf9..69547c83cc 100644
--- a/target/rx/translate.c
+++ b/target/rx/translate.c
@@ -36,7 +36,7 @@ typedef struct DisasContext {
     DisasContextBase base;
     CPURXState *env;
     uint32_t pc;
-    uint32_t tb_flags;
+    uint64_t tb_flags;
 } DisasContext;
 
 typedef struct DisasCompare {
@@ -243,7 +243,7 @@ static TCGv_i32 rx_load_source(DisasContext *ctx, TCGv_i32 mem,
 /* Processor mode check */
 static int is_privileged(DisasContext *ctx, int is_exception)
 {
-    if (FIELD_EX32(ctx->tb_flags, PSW, PM)) {
+    if (FIELD_EX64(ctx->tb_flags, PSW, PM)) {
         if (is_exception) {
             gen_helper_raise_privilege_violation(tcg_env);
         }
@@ -332,7 +332,7 @@ static void move_from_cr(DisasContext *ctx, TCGv_i32 ret, int cr, uint32_t pc)
         tcg_gen_movi_i32(ret, pc);
         break;
     case 2:     /* USP */
-        if (FIELD_EX32(ctx->tb_flags, PSW, U)) {
+        if (FIELD_EX64(ctx->tb_flags, PSW, U)) {
             tcg_gen_mov_i32(ret, cpu_sp);
         } else {
             tcg_gen_mov_i32(ret, cpu_usp);
@@ -348,7 +348,7 @@ static void move_from_cr(DisasContext *ctx, TCGv_i32 ret, int cr, uint32_t pc)
         tcg_gen_mov_i32(ret, cpu_bpc);
         break;
     case 10:    /* ISP */
-        if (FIELD_EX32(ctx->tb_flags, PSW, U)) {
+        if (FIELD_EX64(ctx->tb_flags, PSW, U)) {
             tcg_gen_mov_i32(ret, cpu_isp);
         } else {
             tcg_gen_mov_i32(ret, cpu_sp);
@@ -386,7 +386,7 @@ static void move_to_cr(DisasContext *ctx, TCGv_i32 val, int cr)
         break;
     /* case 1: to PC not supported */
     case 2:     /* USP */
-        if (FIELD_EX32(ctx->tb_flags, PSW, U)) {
+        if (FIELD_EX64(ctx->tb_flags, PSW, U)) {
             tcg_gen_mov_i32(cpu_sp, val);
         } else {
             tcg_gen_mov_i32(cpu_usp, val);
@@ -402,7 +402,7 @@ static void move_to_cr(DisasContext *ctx, TCGv_i32 val, int cr)
         tcg_gen_mov_i32(cpu_bpc, val);
         break;
     case 10:    /* ISP */
-        if (FIELD_EX32(ctx->tb_flags, PSW, U)) {
+        if (FIELD_EX64(ctx->tb_flags, PSW, U)) {
             tcg_gen_mov_i32(cpu_isp, val);
         } else {
             tcg_gen_mov_i32(cpu_sp, val);
@@ -2080,8 +2080,8 @@ static void clrsetpsw(DisasContext *ctx, int cb, int val)
             ctx->base.is_jmp = DISAS_UPDATE;
             break;
         case PSW_U:
-            if (FIELD_EX32(ctx->tb_flags, PSW, U) != val) {
-                ctx->tb_flags = FIELD_DP32(ctx->tb_flags, PSW, U, val);
+            if (FIELD_EX64(ctx->tb_flags, PSW, U) != val) {
+                ctx->tb_flags = FIELD_DP64(ctx->tb_flags, PSW, U, val);
                 tcg_gen_movi_i32(cpu_psw_u, val);
                 tcg_gen_mov_i32(val ? cpu_isp : cpu_usp, cpu_sp);
                 tcg_gen_mov_i32(cpu_sp, val ? cpu_usp : cpu_isp);
-- 
2.53.0


