Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D55D5606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:54:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lsBS8Veg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiVlq-00018h-Gf; Tue, 29 Dec 2026 06:53:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVlo-00017r-Cm
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:53:36 -0500
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVlm-00044k-C2
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:53:36 -0500
Received: by mail-dy1-x1335.google.com with SMTP id
 5a478bee46e88-386bd881d39so9810141eec.1
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 03:53:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798545213; x=1799150013; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=naPWiNeZvfhbVUo3KYPvDsn46oa/3QIHE3vwykFXpPc=;
 b=lsBS8Veg6rW88jof6Cv/HLtzDAY5er7iK8Kk01ntmVMlRAsh3IEjA6s0n1FX6msjeo
 RGetQXlRhrzlRLai3AOE4BlIc11b8Z5ZE3MDdaRVuHIwKj1N/JprBXrjLsz4IpQItaW0
 B0Jqkw6evTtCa5nzW2C1MmWhMPld7kh4kdh60BHjONx79rcBdXKCR6ijs7HKUzOHxh0d
 NExa5luuNWfKrhYTEYOqxkyaqPAweN3LX00h0wE4NioKZPCbgFduN49FyebaDAlQmT4p
 kJYbvo+GjQdpYWC+e1iUajAYsCSQmqfk7inxLBJL+0cvKEdiTeUiaoTE8UNGZT19eQjC
 kK+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798545213; x=1799150013;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=naPWiNeZvfhbVUo3KYPvDsn46oa/3QIHE3vwykFXpPc=;
 b=V+hOtp/wCkTKOhiiL6Z7o39ry0q3jM5Qqtwf+YD5XIuf9/pF91XRE1GZr5dXw11gJm
 FWbUk92kdURgAXLfgzLvc04fR8Vsbg43QFNGt63CNE5wK3J6HfvWdizX2wSER3OO4Av1
 0iYGJVtdVj209sb9fHPaYIP1380wLk7OcsUnFeOyq1HQ8zlHSvCLCzdXk+hzAkCicjBP
 V5KuKt0LMZ/fIY8rEEJayU3ZVOOr7HGmF1YG8esZPvoSo/i8hOsKAG3mfNrYcKPd4Gys
 QB9pQeIHnHox/zP4ZIew++1Mf7Cc7VFoDceWsuwEiOecfteouk01eoqsmW7TYi/5DxLE
 hUhw==
X-Gm-Message-State: AB4q+uH0CQKA7/byiygKXPwKM3mFQaQkozPNmgZhL4tkhKfg1qihXxFo
 xXjnxYIHQVHp498yuhDQ/BE5QESshRR/ErhzMVxGMnTfUU0CLftjWOJpWjxiRobmsd8sgphLi34
 LKdnaNOY=
X-Gm-Gg: AZFdTZfCTQOr4zi4jlEJfkda//p7fLrlD/uZy/T4eGrcd6rnHtUsNJ3KwE6jfu+BgpQ
 KGFmy5S76CZHE1TRXopBymu7EUgQRYPDa4eC+Hq+KcSk6EgpQpRAU+KZPQ2szoD3v97fEy7HFHb
 hxw0XW1NMHiDaBKB35UPGoeal1dhZwkO5rz5widvdVfafHDqzPP5bqKDHxGYNuPTNavoaPS6Sy2
 4hIFvzCmxaSBogUV40x6klCB2zYPjGPQAssm1++FQiyQqN6E4eZuTZ+w+33IlD+VnONEF22412F
 JjSW5B/djcTlfud5CyEbq6uevrgTiHUcS53tZFhAv4rcvzq6eB22Z1CHbHbnAxZJYcrpOJii+r2
 vOsa/oj5d0WuhoU5aRyFwYwnh/nOq0r1TO8G8Ny4/inLU5H4MNmXl/jmpqAcVbwnT5q65tF9qLX
 6g3JyL0Ygt/MENiQsNuoRbi0XkmjsPS+lgmHHIG6LFfAB43EoYSkIUAVqMMapF7WynitMpz2XMH
 +iB1D3Amh0WTXXJnCePI/zNbvKtsOtd2JS9AXCPewIy+sB84HbX8YhY8eWS0yUAlhZnkJbq4FrO
 Ldlacn7nLcRdWIcjzXheL5a1Fs51nI64wrXZZ5hzSFFkWuYKo3YBGR4jqy5jA83mIJUm4ajobA=
 =
X-Received: by 2002:a05:7300:3084:b0:386:b3e6:e741 with SMTP id
 5a478bee46e88-38b27906c26mr34892475eec.26.1798545212598; 
 Tue, 29 Dec 2026 03:53:32 -0800 (PST)
Received: from stoup ([43.252.115.83]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d38c24c0asm35541513eec.18.2026.12.29.03.53.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 03:53:32 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: WX Chen <wxchen0913@gmail.com>
Subject: [PULL 05/36] tcg: introduce signed and unsigned vector-scalar max
 operations in gvec
Date: Tue, 29 Dec 2026 22:52:42 +1100
Message-ID: <20261229115314.2458236-7-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229115314.2458236-1-richard.henderson@linaro.org>
References: <20261229115314.2458236-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1335;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1335.google.com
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

Introduce signed and unsigned vector-scalar max operations in the
common gvec layer.

Other targets could reuse these operations for instructions with
immediate operands, such as Arm SVE SMAX and UMAX or LoongArch LSX
VMAXI and LASX XVMAXI. As in tcg_gen_gvec_addi(), a wrapper could
pass tcg_constant_i64(imm) as the scalar operand.

Signed-off-by: WX Chen <wxchen0913@gmail.com>
Reviewed-by: Richard Henderson <richard.henderson@linaro.org>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261225-feat-vmin-vmax-gvec-v1-3-55a147ed3dd2@gmail.com>
---
 accel/tcg/tcg-runtime.h          | 10 +++++
 include/tcg/tcg-op-gvec-common.h |  4 ++
 accel/tcg/tcg-runtime-gvec.c     | 10 +++++
 tcg/tcg-op-gvec.c                | 74 ++++++++++++++++++++++++++++++++
 4 files changed, 98 insertions(+)

diff --git a/accel/tcg/tcg-runtime.h b/accel/tcg/tcg-runtime.h
index f4e248eb70..04de0096d2 100644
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
index 901ad439eb..c0b7bf3066 100644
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
diff --git a/accel/tcg/tcg-runtime-gvec.c b/accel/tcg/tcg-runtime-gvec.c
index 3857707e7c..45446bf977 100644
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
diff --git a/tcg/tcg-op-gvec.c b/tcg/tcg-op-gvec.c
index 3a9c43c1b2..f1d796608b 100644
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
2.53.0


