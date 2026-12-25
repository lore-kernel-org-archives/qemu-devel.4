Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46E70606A31F
	for <qemu-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:05:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e9TWTSOs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xh1EI-0004vX-4A; Fri, 25 Dec 2026 04:04:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xh1EG-0004ul-3L
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 04:04:48 -0500
Received: from mail-pl1-x62b.google.com ([2607:f8b0:4864:20::62b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xh1EE-0002Ow-3w
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 04:04:47 -0500
Received: by mail-pl1-x62b.google.com with SMTP id
 d9443c01a7336-2f47a869962so14723245ad.3
 for <qemu-devel@nongnu.org>; Fri, 25 Dec 2026 01:04:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798189485; x=1798794285; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=76df5ZseuD7SVf3PymfDHzhB4M1cks+2/zR7sMpJIWk=;
 b=e9TWTSOs1Jv83xqAtB1JC+DkBpdr6iZhsm6XA+qmCZU7tExao7ALDY+un56btBiP62
 ZzBDE0vLfH8GAvTjuCefdqwk1l/1GSFXwbcJsYFk45U6yHME9Kt9P6pfgU1haCLe368E
 QHzfhGKFxvLXj7CpN3s4TK9viz2AhCqVm16BY4qIYhxqDcrj0Qp6RTbDy6NwkiseR6RM
 fdemhAyejayo1xPkPknXfJz3pEr+A7GVk3VnjbIPg5h8zbVCL1ik/XfEfvM4rI/tcrMJ
 Vb2Ytuo41cOTgiqZjuwbhewBoJje54MfOlGuwiWwbUj/09uSU+0lD28ksV1neVRs4mgY
 Wz1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798189485; x=1798794285;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=76df5ZseuD7SVf3PymfDHzhB4M1cks+2/zR7sMpJIWk=;
 b=kFUfwGQH4xfFcw4vxnXoHAUlye/BSgcG/56Sa4oFLb65MNutsVEizGJYmKVwaNpGKd
 7d7fw5FegQdUH/u61I0QKSL+oYf/NwHQiFN0WYt8hnvENAKCAqx7tSOJ8svtsdeJNe/D
 gMFAf31Rptc2UB7lJScPwG8+zEr0HqBVEmN0cbx9T5vsS4XXFsMYwzGmeWOwsPh0ijOU
 IweIcPx9+jGk4vkVP+GtUUL5d8CbtNTCRnEY2iVKDwJM7da90u+Du87VRn2UM3SXfAMs
 1LitJ3+uKERJ/ncAIkMt2rWVSu0GKOmBpEtFYuV+FRK/RpvicdXGOu+EFyqvHK4JIvjr
 OvWQ==
X-Gm-Message-State: AB4q+uEfjJTpMH1A0/9CTDRpg9OSNNBgM7RzLWB5k7lG+4DZLBkarzJ4
 IZuzhTcUvjKOpube2lYKK4ibVm6GJPdqXMnCRhThQJXqdQlMm9tpw8ET
X-Gm-Gg: AZFdTZcalbhghID9cqGgEde0WF5REyRXSFRRy05GWFLLne2IGgmMyhbR7S6ivRTKg3h
 uPzdCq2ypij0I6WsJbbV2QxeT+19aVCFRaKxycvmrv2nHRvYGcwPc1WYYFaJBhylBI+Ze9aZcHW
 aHLiAH2G7sbRQV1erpZRjLnCUcx5di4gj4mkdj+sWQ5itVcgxoVjUJ/era9ZSW7fRRBhilvx6Qr
 8XkgV8H6YTIIV6ZXXzkzdLrgyKiMhqRNHshqectYDEOiR45AfU2EMQMSTG8e15OPjA+OmhCYbro
 7+pRrCvZ22Ftsozavf7VGszr2Zflbk0dXkoYVEDHjRqOfYINpnwWkyOOFKs5Rsp1D3AnZtL1oEK
 aggbP7MCKBYDz9ix7avgF62tn8XoYh7ZqCVq8JEU0Ei8iUT2coeA5HRjwdg200xqSa5/NkgUGgZ
 /NwcksrQGnMOQY3vyLZcMAbIPdET3cPFvTnyNEc4lcdT7GEU8Hsyg5EmUSVfbYbhq2xhxoCnLPk
 cdZnuynscZRDE4zpQtxpvf/PcexIgS0arTFkriXGvqnafSfytTcoAEuk7yFcdsM/Xca/hMJPghD
 WnVlSLD2Gz7YrYsb95UNj44aqVOwrNNPgwemBZrQ3vxmUlc=
X-Received: by 2002:a17:903:3783:b0:2f7:77e7:aae3 with SMTP id
 d9443c01a7336-2f777e7ab1bmr131474405ad.51.1798189484655; 
 Fri, 25 Dec 2026 01:04:44 -0800 (PST)
Received: from [127.0.1.1] ([14.19.20.83]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7323c9782sm104877205ad.57.2026.12.25.01.04.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 01:04:43 -0800 (PST)
From: WX Chen <wxchen0913@gmail.com>
Date: Fri, 25 Dec 2026 17:04:17 +0800
Subject: [PATCH 3/4] tcg: introduce signed and unsigned vector-scalar max
 operations in gvec
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-feat-vmin-vmax-gvec-v1-3-55a147ed3dd2@gmail.com>
References: <20261225-feat-vmin-vmax-gvec-v1-0-55a147ed3dd2@gmail.com>
In-Reply-To: <20261225-feat-vmin-vmax-gvec-v1-0-55a147ed3dd2@gmail.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>, 
 Paolo Bonzini <pbonzini@redhat.com>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org, 
 WX Chen <wxchen0913@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798189459; l=7281;
 i=wxchen0913@gmail.com; s=20260725; h=from:subject:message-id;
 bh=4mcLWlPWIMvxaJG0r4FA8lMvcQ3H9Y25AuLtn2o5xPQ=;
 b=h6T1eQleFfxONkDITXm6LEggJmYVdbqD9g6INwqmRC8izImVIy5Nmcp6qJTd7na8hir/dqS4V
 WOWMkqobcc1Bk5amC0/+mazSz4Jv0NyAebQ67ZGXvPTnk0uRTuTRKPc
X-Developer-Key: i=wxchen0913@gmail.com; a=ed25519;
 pk=FX63IRxmtz1BCNzHxOOWDPTo8L/D0YUxlIKc1WKi7wo=
Received-SPF: pass client-ip=2607:f8b0:4864:20::62b;
 envelope-from=wxchen0913@gmail.com; helo=mail-pl1-x62b.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Introduce signed and unsigned vector-scalar max operations in the
common gvec layer.

Other targets could reuse these operations for instructions with
immediate operands, such as Arm SVE SMAX and UMAX or LoongArch LSX
VMAXI and LASX XVMAXI. As in tcg_gen_gvec_addi(), a wrapper could
pass tcg_constant_i64(imm) as the scalar operand.

Signed-off-by: WX Chen <wxchen0913@gmail.com>
---
 accel/tcg/tcg-runtime-gvec.c     | 10 ++++++
 accel/tcg/tcg-runtime.h          | 10 ++++++
 include/tcg/tcg-op-gvec-common.h |  4 +++
 tcg/tcg-op-gvec.c                | 74 ++++++++++++++++++++++++++++++++++++++++
 4 files changed, 98 insertions(+)

diff --git a/accel/tcg/tcg-runtime-gvec.c b/accel/tcg/tcg-runtime-gvec.c
index 3857707e7c9f592971a4fa58413e48d4b2b225e0..45446bf977661a0f4c217189457e4b11134200a8 100644
--- a/accel/tcg/tcg-runtime-gvec.c
+++ b/accel/tcg/tcg-runtime-gvec.c
@@ -1565,6 +1565,16 @@ DO_MINMAXS(gvec_umins16, uint16_t, MIN)
 DO_MINMAXS(gvec_umins32, uint32_t, MIN)
 DO_MINMAXS(gvec_umins64, uint64_t, MIN)
 
+DO_MINMAXS(gvec_smaxs8,  int8_t,   MAX)
+DO_MINMAXS(gvec_smaxs16, int16_t,  MAX)
+DO_MINMAXS(gvec_smaxs32, int32_t,  MAX)
+DO_MINMAXS(gvec_smaxs64, int64_t,  MAX)
+
+DO_MINMAXS(gvec_umaxs8,  uint8_t,  MAX)
+DO_MINMAXS(gvec_umaxs16, uint16_t, MAX)
+DO_MINMAXS(gvec_umaxs32, uint32_t, MAX)
+DO_MINMAXS(gvec_umaxs64, uint64_t, MAX)
+
 #undef DO_MINMAXS
 
 void HELPER(gvec_bitsel)(void *d, void *a, void *b, void *c, uint32_t desc)
diff --git a/accel/tcg/tcg-runtime.h b/accel/tcg/tcg-runtime.h
index f4e248eb7097c926ac6944649569ca92ffffcd61..04de0096d2a7c55ebcdce2578c0ef2e6bad4f7a2 100644
--- a/accel/tcg/tcg-runtime.h
+++ b/accel/tcg/tcg-runtime.h
@@ -181,11 +181,21 @@ DEF_HELPER_FLAGS_4(gvec_smins16, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
 DEF_HELPER_FLAGS_4(gvec_smins32, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
 DEF_HELPER_FLAGS_4(gvec_smins64, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
 
+DEF_HELPER_FLAGS_4(gvec_smaxs8, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
+DEF_HELPER_FLAGS_4(gvec_smaxs16, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
+DEF_HELPER_FLAGS_4(gvec_smaxs32, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
+DEF_HELPER_FLAGS_4(gvec_smaxs64, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
+
 DEF_HELPER_FLAGS_4(gvec_umins8, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
 DEF_HELPER_FLAGS_4(gvec_umins16, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
 DEF_HELPER_FLAGS_4(gvec_umins32, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
 DEF_HELPER_FLAGS_4(gvec_umins64, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
 
+DEF_HELPER_FLAGS_4(gvec_umaxs8, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
+DEF_HELPER_FLAGS_4(gvec_umaxs16, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
+DEF_HELPER_FLAGS_4(gvec_umaxs32, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
+DEF_HELPER_FLAGS_4(gvec_umaxs64, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
+
 DEF_HELPER_FLAGS_3(gvec_neg8, TCG_CALL_NO_RWG, void, ptr, ptr, i32)
 DEF_HELPER_FLAGS_3(gvec_neg16, TCG_CALL_NO_RWG, void, ptr, ptr, i32)
 DEF_HELPER_FLAGS_3(gvec_neg32, TCG_CALL_NO_RWG, void, ptr, ptr, i32)
diff --git a/include/tcg/tcg-op-gvec-common.h b/include/tcg/tcg-op-gvec-common.h
index 901ad439eb1d8a8d227eb92fd6f0eacb504c974c..c0b7bf30669ac6e2d2283f9dfdf8ce7adb21972c 100644
--- a/include/tcg/tcg-op-gvec-common.h
+++ b/include/tcg/tcg-op-gvec-common.h
@@ -401,6 +401,10 @@ void tcg_gen_gvec_smins(unsigned vece, uint32_t dofs, uint32_t aofs,
                         TCGv_i64 scalar, uint32_t oprsz, uint32_t maxsz);
 void tcg_gen_gvec_umins(unsigned vece, uint32_t dofs, uint32_t aofs,
                         TCGv_i64 scalar, uint32_t oprsz, uint32_t maxsz);
+void tcg_gen_gvec_smaxs(unsigned vece, uint32_t dofs, uint32_t aofs,
+                        TCGv_i64 scalar, uint32_t oprsz, uint32_t maxsz);
+void tcg_gen_gvec_umaxs(unsigned vece, uint32_t dofs, uint32_t aofs,
+                        TCGv_i64 scalar, uint32_t oprsz, uint32_t maxsz);
 
 void tcg_gen_gvec_and_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
                           TCGv_ptr abase, uint32_t aofs,
diff --git a/tcg/tcg-op-gvec.c b/tcg/tcg-op-gvec.c
index 3a9c43c1b2d26a113aa3cd6e5f9fd83c7bd5f159..f1d796608b761c870e482ace74549ce6d9420271 100644
--- a/tcg/tcg-op-gvec.c
+++ b/tcg/tcg-op-gvec.c
@@ -2679,6 +2679,43 @@ void tcg_gen_gvec_smax(unsigned vece, uint32_t dofs, uint32_t aofs,
                           tcg_env, bofs, oprsz, maxsz);
 }
 
+void tcg_gen_gvec_smaxs(unsigned vece, uint32_t dofs, uint32_t aofs,
+                        TCGv_i64 scalar, uint32_t oprsz, uint32_t maxsz)
+{
+    static const GVecGen2s op[4] = {
+        {
+            .fniv = tcg_gen_smax_vec,
+            .fno = gen_helper_gvec_smaxs8,
+            .opt_opc = vecop_list_smax,
+            .vece = MO_8,
+        },
+        {
+            .fniv = tcg_gen_smax_vec,
+            .fno = gen_helper_gvec_smaxs16,
+            .opt_opc = vecop_list_smax,
+            .vece = MO_16,
+        },
+        {
+            .fni4 = tcg_gen_smax_i32,
+            .fniv = tcg_gen_smax_vec,
+            .fno = gen_helper_gvec_smaxs32,
+            .opt_opc = vecop_list_smax,
+            .vece = MO_32,
+        },
+        {
+            .fni8 = tcg_gen_smax_i64,
+            .fniv = tcg_gen_smax_vec,
+            .fno = gen_helper_gvec_smaxs64,
+            .opt_opc = vecop_list_smax,
+            .prefer_i64 = true,
+            .vece = MO_64,
+        },
+    };
+
+    tcg_debug_assert(vece <= MO_64);
+    tcg_gen_gvec_2s(dofs, aofs, oprsz, maxsz, scalar, &op[vece]);
+}
+
 static const TCGOpcode vecop_list_umax[] = { INDEX_op_umax_vec, 0 };
 
 void tcg_gen_gvec_umax_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
@@ -2718,6 +2755,43 @@ void tcg_gen_gvec_umax(unsigned vece, uint32_t dofs, uint32_t aofs,
                           tcg_env, bofs, oprsz, maxsz);
 }
 
+void tcg_gen_gvec_umaxs(unsigned vece, uint32_t dofs, uint32_t aofs,
+                        TCGv_i64 scalar, uint32_t oprsz, uint32_t maxsz)
+{
+    static const GVecGen2s op[4] = {
+        {
+            .fniv = tcg_gen_umax_vec,
+            .fno = gen_helper_gvec_umaxs8,
+            .opt_opc = vecop_list_umax,
+            .vece = MO_8,
+        },
+        {
+            .fniv = tcg_gen_umax_vec,
+            .fno = gen_helper_gvec_umaxs16,
+            .opt_opc = vecop_list_umax,
+            .vece = MO_16,
+        },
+        {
+            .fni4 = tcg_gen_umax_i32,
+            .fniv = tcg_gen_umax_vec,
+            .fno = gen_helper_gvec_umaxs32,
+            .opt_opc = vecop_list_umax,
+            .vece = MO_32,
+        },
+        {
+            .fni8 = tcg_gen_umax_i64,
+            .fniv = tcg_gen_umax_vec,
+            .fno = gen_helper_gvec_umaxs64,
+            .opt_opc = vecop_list_umax,
+            .prefer_i64 = true,
+            .vece = MO_64,
+        },
+    };
+
+    tcg_debug_assert(vece <= MO_64);
+    tcg_gen_gvec_2s(dofs, aofs, oprsz, maxsz, scalar, &op[vece]);
+}
+
 /* Perform a vector negation using normal negation and a mask.
    Compare gen_subv_mask above.  */
 static void gen_negv_mask(TCGv_i64 d, TCGv_i64 b, TCGv_i64 m)

-- 
2.48.1


