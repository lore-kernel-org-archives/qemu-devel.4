Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79223606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:00:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Udvky266
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgegL-00079V-06; Thu, 24 Dec 2026 04:00:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iush.wrk@gmail.com>)
 id 1xgegH-00078y-7e
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 04:00:14 -0500
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <iush.wrk@gmail.com>)
 id 1xgegE-0006c2-Nh
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 04:00:12 -0500
Received: by mail-pl1-x630.google.com with SMTP id
 d9443c01a7336-2f7c08fa3bdso474705ad.0
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 01:00:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798102809; x=1798707609; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Dzfo9INignrrvAHmTh4z3mTvmx8g+2GDHXcRbAdnAvw=;
 b=Udvky266aQPUazST7vqBtRWkQ8Q5FUP8FM0IL4hhZMI2xHcPaohnrKgkZ55ge9dyL5
 7vROEwHLiT0TyGr1fOYn1e1S5CK+Q11DXlLYktzuzi1bZi0oeOTx5ERixETwth9TdFYH
 q/Yq2TjsMEhUvS+pjKQJFMpIq1roV6jC1IwsNWoN+LkGYZBnochz/9eo/mBizeOEM1Hk
 kKPUVkixga0uWfgnMdhmqU+RcYzODQXc2CGRmP+i5g45TnM9ta41aRlj9rmpUvN3RrjK
 FA4iF3JvmMsxrbbzjCLU40E70VQHJv+DPQVmEONLXgB9YM/BpzmMzJzuB+ackHBD+fu3
 jjZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798102809; x=1798707609;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Dzfo9INignrrvAHmTh4z3mTvmx8g+2GDHXcRbAdnAvw=;
 b=npagkcGBms71OjVZbfaOwl8LBuc4FAcC8LqIBUUNZCRWlM70EQFmuObV1Ctu/kLXt8
 hEDureVNJVsru7uguPB5aZFe0MKR3Q+Op+z34BVK5ptJL9xb84fD+pvBRZtVhat1nfkf
 icPf7cqSzViC6D//vSYCVVGoPPWoItTddpTuJevQ+VeM38yakMRm/0br8EwLTDERJ1sv
 ke5Sj5Dbt/EHSlT/G0SWhdxfa80TwICO/nLBcQXpOQRgmfYaXn1VbhGjZgfjrAxKv6Sp
 j9QEDMYUZc4SQ1H81/uw8/lA4H1MzQqtxbxJSBCsCrt7Hao1hY4mc2yRm6CUyWAAL3qF
 9hPw==
X-Gm-Message-State: AB4q+uHuhV3c7V7zf+Xvt1tBdAGiv6kQKxMk8lSjpvOhaCozQqFssO12
 ZZr1NiXESJw7qBiTfEWpt8EpJU5rmcsQTBwJrxr3SGz9kXf5rxG7snQr+iOz7A==
X-Gm-Gg: AZFdTZfhbtxYIHCmn9P+5EQKck/wRNDEwAQfGgBTkpEx2lth7rs1vEWabQlEEVWNqWe
 AHzcbCyamIUWSE702Pd+pw7DbCkkOqCGws2J55ZKcP+mGhE8TDRiTCcHFZjaUH9VAME22vid6mG
 sVKSnyoGeRE2YM6/6aMUAJxLyfRSyqJr5CUHmZX6TGuAgeeaK2TQM9DfDdPqaLoWCory55qLHFY
 uR6KnU3n4cJtVfETURKJvF7n5+CMOZckQoUfDB7sNX5EdFwkGC3JdXNKp3jXeHQoDWPh4DKgzRm
 69sEDGgGnQIe0cDx/zWEsI4fES2hEU/9RFncaUas26kP0cE1Iu2Mehj1QVFu8KEbnQ8JJkJAkGy
 pDs+5nPTnDXxpZRzBumf8uAwCJpbiTsjO8tLNbh2nVsHekBYzRP9waBZWK60VaShwCJcLNm5veK
 +3vvmU39I1qqZhD3F+r3EJFtfM2EUdZcL92jjACpxd8oHc3k6y4EpMlBIoaCFzjSTVjurzRhhtw
 I6dRYRAmnJx2L4n28DORkzk/gCPBm8j+pQgIcoBCgUKtce5QpHbVluaMk37Krnr+xaoAZ64GrQE
 9NeZcSaMq7B9rvpyddXdFf48X/tmlIbtyGwUhtAli/E/Mq2yWwNMw65DdRhbx2okjB2MbT0V5Fx
 unZ6xtYhOesQvisiEgGmhKEOIITXLk+C19kEw5Ac7B4RqBziSIAyEgUvhSmJY2aWr53aTvQ==
X-Received: by 2002:a17:90b:3b4b:b0:3bb:6edc:fdb4 with SMTP id
 98e67ed59e1d1-3bbbaf8e837mr6535316a91.2.1798102808686; 
 Thu, 24 Dec 2026 01:00:08 -0800 (PST)
Received: from t14.dsi.edu.net ([106.51.251.74])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9a6a30cf5sm28385437a91.2.2026.12.24.01.00.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 01:00:08 -0800 (PST)
From: ahhyoushh <iush.wrk@gmail.com>
To: qemu-devel@nongnu.org
Cc: richard.henderson@linaro.org, mark.cave-ayland@ilande.co.uk,
 atar4qemu@gmail.com, pbonzini@redhat.com, marcandre.lureau@redhat.com,
 berrange@redhat.com, pierrick.bouvier@oss.qualcomm.com,
 alex.bennee@linaro.org, ahhyoushh <iush.wrk@gmail.com>
Subject: [PATCH v2 1/2] target/sparc: Fix directed rounding in FNADD and FNHADD
Date: Thu, 24 Dec 2026 14:29:06 +0530
Message-ID: <20261224085907.3257824-2-iush.wrk@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224085907.3257824-1-iush.wrk@gmail.com>
References: <20261224085907.3257824-1-iush.wrk@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::630;
 envelope-from=iush.wrk@gmail.com; helo=mail-pl1-x630.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

FNADD rounds the sum before negating it. FNHADD does the same
since SoftFloat changed float_muladd_negate_result to negate
after rounding. This gives the wrong result when rounding toward
positive or negative infinity.

Reuse the FMA helpers for FNADD with a multiplier of one. For both
FNADD and FNHADD, use float_muladd_negate_product and
float_muladd_negate_c to negate the product and addend before
rounding. FNHADD also halves the exact sum before rounding.

Negating the rounded result would also flip the sign of zero on
exact cancellation. Table 8-3 specifies +0 except when rounding
toward negative infinity, when the result is -0. Table 8-8 for
FNMADD specifies the same cancellation behaviour.

Oracle SPARC Architecture 2015, section 8.5.2, Table 8-3:
https://www.oracle.com/technetwork/server-storage/sun-sparc-enterprise/documentation/sparc-architecture-2015-2868130.pdf#page=412

I discovered the issue while testing SPARC instructions in Rizin:
https://github.com/rizinorg/rizin/pull/7507

Fixes: 3d50b7287e3c ("target/sparc: Implement FHADD, FHSUB, FNHADD, FNADD, FNMUL")
Fixes: abbeb42c1762 ("fpu: Process float_muladd_negate_result after rounding")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5232

Signed-off-by: ahhyoushh <iush.wrk@gmail.com>
---
 target/sparc/fop_helper.c | 30 ------------------------------
 target/sparc/helper.h     |  2 --
 target/sparc/translate.c  | 35 ++++++++++++++++++++++++++++++-----
 3 files changed, 30 insertions(+), 37 deletions(-)

diff --git a/target/sparc/fop_helper.c b/target/sparc/fop_helper.c
index 90aa93f24d..0393324b37 100644
--- a/target/sparc/fop_helper.c
+++ b/target/sparc/fop_helper.c
@@ -358,21 +358,6 @@ float64 HELPER(fmaddd)(CPUSPARCState *env, float64 s1,
     return ret;
 }
 
-float32 HELPER(fnadds)(CPUSPARCState *env, float32 src1, float32 src2)
-{
-    float32 ret = float32_add(src1, src2, &env->fp_status);
-
-    /*
-     * NaN inputs or result do not get a sign change.
-     * Nor, apparently, does zero: on hardware, -(x + -x) yields +0.
-     */
-    if (!float32_is_any_nan(ret) && !float32_is_zero(ret)) {
-        ret = float32_chs(ret);
-    }
-    check_ieee_exceptions(env, GETPC());
-    return ret;
-}
-
 float32 HELPER(fnmuls)(CPUSPARCState *env, float32 src1, float32 src2)
 {
     float32 ret = float32_mul(src1, src2, &env->fp_status);
@@ -385,21 +370,6 @@ float32 HELPER(fnmuls)(CPUSPARCState *env, float32 src1, float32 src2)
     return ret;
 }
 
-float64 HELPER(fnaddd)(CPUSPARCState *env, float64 src1, float64 src2)
-{
-    float64 ret = float64_add(src1, src2, &env->fp_status);
-
-    /*
-     * NaN inputs or result do not get a sign change.
-     * Nor, apparently, does zero: on hardware, -(x + -x) yields +0.
-     */
-    if (!float64_is_any_nan(ret) && !float64_is_zero(ret)) {
-        ret = float64_chs(ret);
-    }
-    check_ieee_exceptions(env, GETPC());
-    return ret;
-}
-
 float64 HELPER(fnmuld)(CPUSPARCState *env, float64 src1, float64 src2)
 {
     float64 ret = float64_mul(src1, src2, &env->fp_status);
diff --git a/target/sparc/helper.h b/target/sparc/helper.h
index fd280c426f..9ddd0f3179 100644
--- a/target/sparc/helper.h
+++ b/target/sparc/helper.h
@@ -60,7 +60,6 @@ DEF_HELPER_FLAGS_3(fsubd, TCG_CALL_NO_WG, f64, env, f64, f64)
 DEF_HELPER_FLAGS_3(fmuld, TCG_CALL_NO_WG, f64, env, f64, f64)
 DEF_HELPER_FLAGS_3(fdivd, TCG_CALL_NO_WG, f64, env, f64, f64)
 DEF_HELPER_FLAGS_6(fmaddd, TCG_CALL_NO_WG, f64, env, f64, f64, f64, s32, i32)
-DEF_HELPER_FLAGS_3(fnaddd, TCG_CALL_NO_WG, f64, env, f64, f64)
 DEF_HELPER_FLAGS_3(fnmuld, TCG_CALL_NO_WG, f64, env, f64, f64)
 
 DEF_HELPER_FLAGS_3(faddq, TCG_CALL_NO_WG, i128, env, i128, i128)
@@ -73,7 +72,6 @@ DEF_HELPER_FLAGS_3(fsubs, TCG_CALL_NO_WG, f32, env, f32, f32)
 DEF_HELPER_FLAGS_3(fmuls, TCG_CALL_NO_WG, f32, env, f32, f32)
 DEF_HELPER_FLAGS_3(fdivs, TCG_CALL_NO_WG, f32, env, f32, f32)
 DEF_HELPER_FLAGS_6(fmadds, TCG_CALL_NO_WG, f32, env, f32, f32, f32, s32, i32)
-DEF_HELPER_FLAGS_3(fnadds, TCG_CALL_NO_WG, f32, env, f32, f32)
 DEF_HELPER_FLAGS_3(fnmuls, TCG_CALL_NO_WG, f32, env, f32, f32)
 
 DEF_HELPER_FLAGS_3(fsmuld, TCG_CALL_NO_WG, f64, env, f32, f32)
diff --git a/target/sparc/translate.c b/target/sparc/translate.c
index 416625c6dc..eadc62c91e 100644
--- a/target/sparc/translate.c
+++ b/target/sparc/translate.c
@@ -1460,12 +1460,36 @@ static void gen_op_fhsubd(TCGv_i64 d, TCGv_i64 s1, TCGv_i64 s2)
     gen_helper_fmaddd(d, tcg_env, fone, s1, s2, mone, op);
 }
 
-/* Use muladd to compute -((1 * src1) + src2 / 2) with one rounding. */
+/*
+ * FNADD and FNHADD negate the exact sum before rounding. Use the
+ * equivalent -(1 * src1) - src2, scaling by 2^-1 for FNHADD.
+ * float_muladd_negate_result would negate after rounding and flip
+ * the sign of zero on exact cancellation (OSA 2015, Table 8-3).
+ */
+static void gen_op_fnadds(TCGv_i32 d, TCGv_i32 s1, TCGv_i32 s2)
+{
+    TCGv_i32 fone = tcg_constant_i32(float32_one);
+    TCGv_i32 zero = tcg_constant_i32(0);
+    TCGv_i32 op = tcg_constant_i32(float_muladd_negate_product |
+                                   float_muladd_negate_c);
+    gen_helper_fmadds(d, tcg_env, fone, s1, s2, zero, op);
+}
+
+static void gen_op_fnaddd(TCGv_i64 d, TCGv_i64 s1, TCGv_i64 s2)
+{
+    TCGv_i64 fone = tcg_constant_i64(float64_one);
+    TCGv_i32 zero = tcg_constant_i32(0);
+    TCGv_i32 op = tcg_constant_i32(float_muladd_negate_product |
+                                   float_muladd_negate_c);
+    gen_helper_fmaddd(d, tcg_env, fone, s1, s2, zero, op);
+}
+
 static void gen_op_fnhadds(TCGv_i32 d, TCGv_i32 s1, TCGv_i32 s2)
 {
     TCGv_i32 fone = tcg_constant_i32(float32_one);
     TCGv_i32 mone = tcg_constant_i32(-1);
-    TCGv_i32 op = tcg_constant_i32(float_muladd_negate_result);
+    TCGv_i32 op = tcg_constant_i32(float_muladd_negate_product |
+                                   float_muladd_negate_c);
     gen_helper_fmadds(d, tcg_env, fone, s1, s2, mone, op);
 }
 
@@ -1473,7 +1497,8 @@ static void gen_op_fnhaddd(TCGv_i64 d, TCGv_i64 s1, TCGv_i64 s2)
 {
     TCGv_i64 fone = tcg_constant_i64(float64_one);
     TCGv_i32 mone = tcg_constant_i32(-1);
-    TCGv_i32 op = tcg_constant_i32(float_muladd_negate_result);
+    TCGv_i32 op = tcg_constant_i32(float_muladd_negate_product |
+                                   float_muladd_negate_c);
     gen_helper_fmaddd(d, tcg_env, fone, s1, s2, mone, op);
 }
 
@@ -5145,6 +5170,7 @@ TRANS(FORs, VIS1, do_fff, a, tcg_gen_or_i32)
 
 TRANS(FHADDs, VIS3, do_fff, a, gen_op_fhadds)
 TRANS(FHSUBs, VIS3, do_fff, a, gen_op_fhsubs)
+TRANS(FNADDs, VIS3, do_fff, a, gen_op_fnadds)
 TRANS(FNHADDs, VIS3, do_fff, a, gen_op_fnhadds)
 
 TRANS(FPADDS16s, VIS3, do_fff, a, gen_op_fpadds16s)
@@ -5172,7 +5198,6 @@ TRANS(FADDs, ALL, do_env_fff, a, gen_helper_fadds)
 TRANS(FSUBs, ALL, do_env_fff, a, gen_helper_fsubs)
 TRANS(FMULs, ALL, do_env_fff, a, gen_helper_fmuls)
 TRANS(FDIVs, ALL, do_env_fff, a, gen_helper_fdivs)
-TRANS(FNADDs, VIS3, do_env_fff, a, gen_helper_fnadds)
 TRANS(FNMULs, VIS3, do_env_fff, a, gen_helper_fnmuls)
 
 static bool do_dff(DisasContext *dc, arg_r_r_r *a,
@@ -5311,6 +5336,7 @@ TRANS(BSHUFFLE, VIS2, do_ddd, a, gen_op_bshuffle)
 
 TRANS(FHADDd, VIS3, do_ddd, a, gen_op_fhaddd)
 TRANS(FHSUBd, VIS3, do_ddd, a, gen_op_fhsubd)
+TRANS(FNADDd, VIS3, do_ddd, a, gen_op_fnaddd)
 TRANS(FNHADDd, VIS3, do_ddd, a, gen_op_fnhaddd)
 
 TRANS(FPADD64, VIS3B, do_ddd, a, tcg_gen_add_i64)
@@ -5382,7 +5408,6 @@ TRANS(FADDd, ALL, do_env_ddd, a, gen_helper_faddd)
 TRANS(FSUBd, ALL, do_env_ddd, a, gen_helper_fsubd)
 TRANS(FMULd, ALL, do_env_ddd, a, gen_helper_fmuld)
 TRANS(FDIVd, ALL, do_env_ddd, a, gen_helper_fdivd)
-TRANS(FNADDd, VIS3, do_env_ddd, a, gen_helper_fnaddd)
 TRANS(FNMULd, VIS3, do_env_ddd, a, gen_helper_fnmuld)
 
 static bool trans_FsMULd(DisasContext *dc, arg_r_r_r *a)
-- 
2.56.1


