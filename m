Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22E42606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:54:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fVahst8H
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiVlo-00017s-Eg; Tue, 29 Dec 2026 06:53:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVlm-00017X-9I
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:53:34 -0500
Received: from mail-dl1-x1234.google.com ([2607:f8b0:4864:20::1234])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVlk-0003hl-7d
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:53:34 -0500
Received: by mail-dl1-x1234.google.com with SMTP id
 a92af1059eb24-1b5ade5e0c1so9048745c88.1
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 03:53:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798545210; x=1799150010; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1Fk6jBXRD+hZHRXeF+2eSyWHA1aT73WGpn7xOnMVlYA=;
 b=fVahst8HfGUgsyzwx63bllVYaZFwcvu4VyiQB3zS5Bq8pg4BEFcXQ+WB21MImHIRJB
 Tz9EukQxm6jry3L6i8PzQPPKosXdoUjuqV6vyQ4mte7upq5smL/q1ZSPz0Pessv7x4TN
 g4IEZVfmhQ7T+ZRvqC7b3i1sBPtd6MuuE79V0AdpxYYKOIX2QYmP3ayxfXpP8meW/lEo
 U7vrJ86ozL8iCsMKbskGTJV0R32Wq8J0VKepz5yVjEkmCNloqPlUR23XOxWrWQS8ibdi
 GyQNIETqPoNGcmc3qNRHtEoiXw1OhIMrUCqO9USZe8yBp7TDzZKq0fdfMeX+Uq62ymyD
 Giuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798545210; x=1799150010;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1Fk6jBXRD+hZHRXeF+2eSyWHA1aT73WGpn7xOnMVlYA=;
 b=k4B9wJJaHWyL8M03bdFJO+WwkXHbVoE8pzgsy/SIzSpqSeQ15Wit7yfS6r7xcGkYT6
 LjEnXbHxLiI1zBgAqaXcJK3uHmgXUHSJTE46+AwRwtL2DWWuTkCljGILSJDinTh+ywyk
 7rS49qwPB2mzf0X8UxUtbn3zrPp2qCmOkphpo4SOtmp28X8Rfuq6OUdiFJ/hua9PSfkQ
 9+anqrWJl0bARDm8IP7L8Xq54jlW0Mka/A751s83t9Ko0zl4Bm15tuelwdnJ/Sj++Glv
 SMWNFw/lzzavis0eF7lPGJtCSDFU/0m3bXsConU8IVxrgNFeqNpP2GI1WBFnQm+3YIlv
 Rmeg==
X-Gm-Message-State: AB4q+uE5iH6Bj84cFzJde/8H58Zm0dy9sA2P7PtgMPX+drgtWeEAjc0O
 CFiGZL2/+86ro2xNHxrnus3BcyJFPjcPAiLftMN2Q1qroycCeFBspDUm5YYuM/q+XM5Jpwmu5Tr
 itWGyPdM=
X-Gm-Gg: AZFdTZf06K0FxpUZzZAFkEpICQeStKprLO/A1IzmgiAUpTPuPkTadQQrXh65ncf+Tji
 +2XbcYs6HbrDOsmuf4vg+o/v1RRqxeO7ceoBPj06BwyLAFptUgl7yPgeY0VcvoilgEx35MAYGQA
 ec46/iFEN1KegjFwMcyGZtD/cCL4PP1fFHfiGhFvtzGndRuaBYEaQPCr/2UHIeODmp5WSIYD2s0
 rDc5f7ZCnYLvv9tff/Xv3XJ9PbZThImgS/OurKJKQeZZZFlw3YfJAQb9WeovY9K+Y4pX7yXYdJy
 5X0SwhkgFZrb2+ksQAFbsV5mj07wlXt9oGA0D92+Mq8+FFmqNqvbyUiNy+vDQ8UnCwx1Tuu4mAT
 tjqmplSnHiEMl8E+IVYG6RHLDX+bGq72YTC+V7vSKqElRqrn+q7YjLCjkwEXjCKYMrmiSAJ7mKs
 x0f+X7Tq+L2n/t3lf2SgmXpk89UFesXMLIzfHryfaWsRVHzXr5K/BdcEORJbl00FjpyuXznH8nT
 2H9bE133uBUeGNJ1ZpNgIXZGk8BIeMLf3L7kslR/3twzADZFlrSOzUwYiXT7hrlqea3mJE17U6N
 4x/+zcyUYF9knB8zGu/CEqWYpSHNjaxKOw2nyrY1Ro8gKl8Umj0zBHl8IS70duYUAJvcb5oMXQ=
 =
X-Received: by 2002:a05:7301:1e90:b0:38d:3bb6:c2e9 with SMTP id
 5a478bee46e88-38d3bb6c67dmr14085608eec.16.1798545210411; 
 Tue, 29 Dec 2026 03:53:30 -0800 (PST)
Received: from stoup ([43.252.115.83]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d38c24c0asm35541513eec.18.2026.12.29.03.53.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 03:53:30 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: WX Chen <wxchen0913@gmail.com>
Subject: [PULL 04/36] tcg: introduce signed and unsigned vector-scalar min
 operations in gvec
Date: Tue, 29 Dec 2026 22:52:41 +1100
Message-ID: <20261229115314.2458236-6-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229115314.2458236-1-richard.henderson@linaro.org>
References: <20261229115314.2458236-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1234;
 envelope-from=richard.henderson@linaro.org; helo=mail-dl1-x1234.google.com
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

From: WX Chen <wxchen0913@gmail.com>

Introduce signed and unsigned vector-scalar min operations in the
common gvec layer.

Other targets could reuse these operations for instructions with
immediate operands, such as Arm SVE SMIN and UMIN or LoongArch LSX
VMINI and LASX XVMINI. As in tcg_gen_gvec_addi(), a wrapper could
pass tcg_constant_i64(imm) as the scalar operand.

Signed-off-by: WX Chen <wxchen0913@gmail.com>
Reviewed-by: Richard Henderson <richard.henderson@linaro.org>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261225-feat-vmin-vmax-gvec-v1-2-55a147ed3dd2@gmail.com>
---
 accel/tcg/tcg-runtime.h          | 10 +++++
 include/tcg/tcg-op-gvec-common.h |  5 +++
 accel/tcg/tcg-runtime-gvec.c     | 24 +++++++++++
 tcg/tcg-op-gvec.c                | 74 ++++++++++++++++++++++++++++++++
 4 files changed, 113 insertions(+)

diff --git a/accel/tcg/tcg-runtime.h b/accel/tcg/tcg-runtime.h
index 003c963bc7..f4e248eb70 100644
--- a/accel/tcg/tcg-runtime.h
+++ b/accel/tcg/tcg-runtime.h
@@ -176,6 +176,16 @@ DEF_HELPER_FLAGS_4(gvec_umax16, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
 DEF_HELPER_FLAGS_4(gvec_umax32, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
 DEF_HELPER_FLAGS_4(gvec_umax64, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
 
+DEF_HELPER_FLAGS_4(gvec_smins8, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
+DEF_HELPER_FLAGS_4(gvec_smins16, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
+DEF_HELPER_FLAGS_4(gvec_smins32, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
+DEF_HELPER_FLAGS_4(gvec_smins64, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
+
+DEF_HELPER_FLAGS_4(gvec_umins8, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
+DEF_HELPER_FLAGS_4(gvec_umins16, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
+DEF_HELPER_FLAGS_4(gvec_umins32, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
+DEF_HELPER_FLAGS_4(gvec_umins64, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
+
 DEF_HELPER_FLAGS_3(gvec_neg8, TCG_CALL_NO_RWG, void, ptr, ptr, i32)
 DEF_HELPER_FLAGS_3(gvec_neg16, TCG_CALL_NO_RWG, void, ptr, ptr, i32)
 DEF_HELPER_FLAGS_3(gvec_neg32, TCG_CALL_NO_RWG, void, ptr, ptr, i32)
diff --git a/include/tcg/tcg-op-gvec-common.h b/include/tcg/tcg-op-gvec-common.h
index 6d3c2bae57..901ad439eb 100644
--- a/include/tcg/tcg-op-gvec-common.h
+++ b/include/tcg/tcg-op-gvec-common.h
@@ -397,6 +397,11 @@ void tcg_gen_gvec_smax(unsigned vece, uint32_t dofs, uint32_t aofs,
 void tcg_gen_gvec_umax(unsigned vece, uint32_t dofs, uint32_t aofs,
                        uint32_t bofs, uint32_t oprsz, uint32_t maxsz);
 
+void tcg_gen_gvec_smins(unsigned vece, uint32_t dofs, uint32_t aofs,
+                        TCGv_i64 scalar, uint32_t oprsz, uint32_t maxsz);
+void tcg_gen_gvec_umins(unsigned vece, uint32_t dofs, uint32_t aofs,
+                        TCGv_i64 scalar, uint32_t oprsz, uint32_t maxsz);
+
 void tcg_gen_gvec_and_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
                           TCGv_ptr abase, uint32_t aofs,
                           TCGv_ptr bbase, uint32_t bofs,
diff --git a/accel/tcg/tcg-runtime-gvec.c b/accel/tcg/tcg-runtime-gvec.c
index 67a741e45e..3857707e7c 100644
--- a/accel/tcg/tcg-runtime-gvec.c
+++ b/accel/tcg/tcg-runtime-gvec.c
@@ -1543,6 +1543,30 @@ void HELPER(gvec_umax64)(void *d, void *a, void *b, uint32_t desc)
     clear_high(d, oprsz, desc);
 }
 
+#define DO_MINMAXS(NAME, TYPE, OP)                                         \
+void HELPER(NAME)(void *d, void *a, uint64_t b64, uint32_t desc)           \
+{                                                                          \
+    intptr_t oprsz = simd_oprsz(desc);                                     \
+    TYPE b = b64;                                                          \
+    for (intptr_t i = 0; i < oprsz; i += sizeof(TYPE)) {                   \
+        TYPE val = *(TYPE *)(a + i);                                       \
+        *(TYPE *)(d + i) = OP(val, b);                                     \
+    }                                                                      \
+    clear_high(d, oprsz, desc);                                            \
+}
+
+DO_MINMAXS(gvec_smins8,  int8_t,   MIN)
+DO_MINMAXS(gvec_smins16, int16_t,  MIN)
+DO_MINMAXS(gvec_smins32, int32_t,  MIN)
+DO_MINMAXS(gvec_smins64, int64_t,  MIN)
+
+DO_MINMAXS(gvec_umins8,  uint8_t,  MIN)
+DO_MINMAXS(gvec_umins16, uint16_t, MIN)
+DO_MINMAXS(gvec_umins32, uint32_t, MIN)
+DO_MINMAXS(gvec_umins64, uint64_t, MIN)
+
+#undef DO_MINMAXS
+
 void HELPER(gvec_bitsel)(void *d, void *a, void *b, void *c, uint32_t desc)
 {
     intptr_t oprsz = simd_oprsz(desc);
diff --git a/tcg/tcg-op-gvec.c b/tcg/tcg-op-gvec.c
index 51f92d1007..3a9c43c1b2 100644
--- a/tcg/tcg-op-gvec.c
+++ b/tcg/tcg-op-gvec.c
@@ -2527,6 +2527,43 @@ void tcg_gen_gvec_smin(unsigned vece, uint32_t dofs, uint32_t aofs,
                           tcg_env, bofs, oprsz, maxsz);
 }
 
+void tcg_gen_gvec_smins(unsigned vece, uint32_t dofs, uint32_t aofs,
+                        TCGv_i64 scalar, uint32_t oprsz, uint32_t maxsz)
+{
+    static const GVecGen2s op[4] = {
+        {
+            .fniv = tcg_gen_smin_vec,
+            .fno = gen_helper_gvec_smins8,
+            .opt_opc = vecop_list_smin,
+            .vece = MO_8,
+        },
+        {
+            .fniv = tcg_gen_smin_vec,
+            .fno = gen_helper_gvec_smins16,
+            .opt_opc = vecop_list_smin,
+            .vece = MO_16,
+        },
+        {
+            .fni4 = tcg_gen_smin_i32,
+            .fniv = tcg_gen_smin_vec,
+            .fno = gen_helper_gvec_smins32,
+            .opt_opc = vecop_list_smin,
+            .vece = MO_32,
+        },
+        {
+            .fni8 = tcg_gen_smin_i64,
+            .fniv = tcg_gen_smin_vec,
+            .fno = gen_helper_gvec_smins64,
+            .opt_opc = vecop_list_smin,
+            .prefer_i64 = true,
+            .vece = MO_64,
+        },
+    };
+
+    tcg_debug_assert(vece <= MO_64);
+    tcg_gen_gvec_2s(dofs, aofs, oprsz, maxsz, scalar, &op[vece]);
+}
+
 static const TCGOpcode vecop_list_umin[] = { INDEX_op_umin_vec, 0 };
 
 void tcg_gen_gvec_umin_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
@@ -2566,6 +2603,43 @@ void tcg_gen_gvec_umin(unsigned vece, uint32_t dofs, uint32_t aofs,
                           tcg_env, bofs, oprsz, maxsz);
 }
 
+void tcg_gen_gvec_umins(unsigned vece, uint32_t dofs, uint32_t aofs,
+                        TCGv_i64 scalar, uint32_t oprsz, uint32_t maxsz)
+{
+    static const GVecGen2s op[4] = {
+        {
+            .fniv = tcg_gen_umin_vec,
+            .fno = gen_helper_gvec_umins8,
+            .opt_opc = vecop_list_umin,
+            .vece = MO_8,
+        },
+        {
+            .fniv = tcg_gen_umin_vec,
+            .fno = gen_helper_gvec_umins16,
+            .opt_opc = vecop_list_umin,
+            .vece = MO_16,
+        },
+        {
+            .fni4 = tcg_gen_umin_i32,
+            .fniv = tcg_gen_umin_vec,
+            .fno = gen_helper_gvec_umins32,
+            .opt_opc = vecop_list_umin,
+            .vece = MO_32,
+        },
+        {
+            .fni8 = tcg_gen_umin_i64,
+            .fniv = tcg_gen_umin_vec,
+            .fno = gen_helper_gvec_umins64,
+            .opt_opc = vecop_list_umin,
+            .prefer_i64 = true,
+            .vece = MO_64,
+        },
+    };
+
+    tcg_debug_assert(vece <= MO_64);
+    tcg_gen_gvec_2s(dofs, aofs, oprsz, maxsz, scalar, &op[vece]);
+}
+
 static const TCGOpcode vecop_list_smax[] = { INDEX_op_smax_vec, 0 };
 
 void tcg_gen_gvec_smax_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
-- 
2.53.0


