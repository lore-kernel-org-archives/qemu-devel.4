Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D445F606A31F
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 14:50:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=10xengineers.ai header.i=@10xengineers.ai header.a=rsa-sha256 header.s=google header.b=O44Yy8aO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiC2b-0008Fq-I2; Mon, 28 Dec 2026 09:49:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xiC2a-0008FP-6g
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 09:49:36 -0500
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xiC2Y-0001m4-24
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 09:49:35 -0500
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bce42696e3so49949615e9.0
 for <qemu-devel@nongnu.org>; Mon, 28 Dec 2026 06:49:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=10xengineers.ai; s=google; t=1798469371; x=1799074171; darn=nongnu.org;
 h=message-id:date:cc:to:subject:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FycXLuh1IddBMdzX/VHaWp0CZ66sHz1O+JhyVjWoae4=;
 b=O44Yy8aOo1etO+awjHXvverjEVFBpd1DPRmjp8h3S7XoyuyBHOq46iTiOBrfHJtdD/
 b+1fOdEhZG8UyQ+/Q7MoUhyC+Kc6hk4+5+xRuQ56TkxuGsAgcWvOhbR6eNKSEJHA2D8W
 rjCNCDyUjVicDvOJ6+Ipt3PtROz1BIJlvl+N0hSt5dZ9llWDGw8Het4SXMtYAR1wyfiQ
 Y+qa1MjUrsOCuXyMARp4oBBZA5Z7xjaZ0hNMee1WsEFiKKLzJBb7H6r23feqdAe9tIKc
 HqIravbrWTLZUOJIvQ8t4B65IwAGJfjpd6WhF1zgSBSY7kUkpV7pGcf9UH+ZSgwa4I+K
 j7HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798469371; x=1799074171;
 h=message-id:date:cc:to:subject:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=FycXLuh1IddBMdzX/VHaWp0CZ66sHz1O+JhyVjWoae4=;
 b=wOztGBoqZkfFAmdbTJAlVwaNWHx931+xC1HbijEwXkGhWLA6ORmyosRF+3I51E+s1p
 dbKRVcFTk/nSD69j42rvqSYtOaiKhn6oLdytRhuUYnvYEWfdZ6Ag2+aOR8+9BaaXN/Zy
 GL1LEfrHILIjWlwydjR4E7aS6hE+1NtxMTLHvOx5LvavHYbjOXyUmslR8LnFjEZkiFOo
 DoXlRFoeMRL8Ste4OBDwhG1gZBGGbK5kRfxMyNK2Vidcx3x8b1OKvFN0//I1fWtCcFHc
 H4qCwqPbsb2dBG+qnDAbdiWvzTOrtHCz+utXtRyimgGnJc2IAUv4BKlrC35E8FqOZMyQ
 JnXA==
X-Gm-Message-State: AB4q+uHOdVIfcHwZ3UDRKKDJAprL39AzFIk10kXyaReTbDNj8Oz2QfZb
 8Ix5IqsA5Vfr/kEh90HrBjei1Y3hJco3gHunXvZox0iYcnrK8anCBd/Xw41Gcp4f9DrtqtgkTBi
 Zde8hX7c=
X-Gm-Gg: AZFdTZflpkCiM2pewxl6h1NQkskeN68XUrA+Dn6EX/ixWJyVbnjQEVB8AioZKuiVGAg
 axAJ4w0pb3j+KeruEQHqJjKdNdRsHjj7IZZhsfVkomvzEMI8IeBh/weX/YpjfnZnKDkTdjmIsLY
 BRsH8yvaxz3/kK2T7C/+T9GPbizpBz72IX5LnTIe7g8UJJVhd5UkbWoPjlGoBUNZdGA8kG9C612
 0XLBsYSQmAE+wLgAL6LSa57HNc8e9MNTyzt8rSYcemtCE5kIES1mAyIv+Lknqjg87Z1YmFXUxjI
 TXhjd5NfGYUe/TlGGp8ZnUlLSjEwVXXErtB4YP7ULUrSKTKHmGZDxwKhSUJz9xJo+0k5kpi8o8X
 bb17GBONbPVjN9Mh7nccODot9/NzlEcpvQyCZI61rOrxFjVdaPVdw07WKMYwtxbNAweUST+d43s
 fTYsc9wZImP/7MVPzUHHRPIk9XowTBiCwxmzoIt0RrLmt6Lo8eHlf5hFOafVwYuqbwyqdKxaaXV
 U1+hbOyyrVlv2yhJZk/ne5WdEdQycs9LOKGa4Fe7Z+AAz4coeLWlw3RnTQk/34BZF7eCGqUNqwB
 m/JERFJ9fLQG1X3aVMYS6qqA6w/sbFM5ETgz8CdohgiI+cdVAQSYER1Z4Clq
X-Received: by 2002:a05:600c:46c9:b0:4bb:5f43:23bb with SMTP id
 5b1f17b1804b1-4bdcf8c5864mr304851445e9.33.1798469371623; 
 Mon, 28 Dec 2026 06:49:31 -0800 (PST)
Received: from [192.168.100.150] ([182.180.105.19])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcec99e9asm415397095e9.10.2026.12.28.06.49.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 06:49:31 -0800 (PST)
From: BilalAli10x <bilal.ali@10xengineers.ai>
Subject: [PATCH] target/riscv: zero-extend rs1 for vclmul.vx and vclmulh.vx
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
Date: Mon, 28 Dec 2026 19:49:28 +0500
Message-ID: <179846936839.1086697.10536346900533047019@10xengineers.ai>
Received-SPF: pass client-ip=2a00:1450:4864:20::32f;
 envelope-from=bilal.ali@10xengineers.ai; helo=mail-wm1-x32f.google.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The Zvbc spec says for vclmul.vx and vclmulh.vx: "If XLEN < SEW, the
value in rs1 is zero-extended to SEW bits." This is different from
the other .vx instructions, which sign-extend rs1.

QEMU sign-extends it in two places: opivx_trans() reads rs1 with
EXT_SIGN, and the OPIVX2 helper casts the target_long value to
uint64_t. So on RV32 with SEW=64, rs1 = 0x80000000 is used as
0xffffffff80000000 instead of 0x0000000080000000.

Add opivx_trans_ext() so the extension can be chosen, use EXT_ZERO
for vclmul.vx and vclmulh.vx, and read the scalar as target_ulong in
their helpers. Nothing changes for RV64, where XLEN = SEW.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5283
Fixes: e13c7d3b5bfd ("target/riscv: Add Zvbc ISA extension support")
Signed-off-by: BilalAli10x <bilal.ali@10xengineers.ai>
---
 target/riscv/tcg/insn_trans/trans_rvv.c.inc  | 13 ++++++++++---
 target/riscv/tcg/insn_trans/trans_rvvk.c.inc | 16 ++++++++++++++--
 target/riscv/tcg/vcrypto_helper.c            |  7 +++++--
 3 files changed, 29 insertions(+), 7 deletions(-)

diff --git a/target/riscv/tcg/insn_trans/trans_rvv.c.inc b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
index 98573492..a02bca09 100644
--- a/target/riscv/tcg/insn_trans/trans_rvv.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
@@ -1377,8 +1377,9 @@ GEN_OPIVV_GVEC_TRANS(vsub_vv, sub)
 typedef void gen_helper_opivx(TCGv_ptr, TCGv_ptr, TCGv, TCGv_ptr,
                               TCGv_env, TCGv_i32);
 
-static bool opivx_trans(uint32_t vd, uint32_t rs1, uint32_t vs2, uint32_t vm,
-                        gen_helper_opivx *fn, DisasContext *s)
+static bool opivx_trans_ext(uint32_t vd, uint32_t rs1, uint32_t vs2,
+                            uint32_t vm, gen_helper_opivx *fn,
+                            DisasContext *s, DisasExtend ext)
 {
     TCGv_ptr dest, src2, mask;
     TCGv src1;
@@ -1388,7 +1389,7 @@ static bool opivx_trans(uint32_t vd, uint32_t rs1, uint32_t vs2, uint32_t vm,
     dest = tcg_temp_new_ptr();
     mask = tcg_temp_new_ptr();
     src2 = tcg_temp_new_ptr();
-    src1 = get_gpr(s, rs1, EXT_SIGN);
+    src1 = get_gpr(s, rs1, ext);
 
     data = FIELD_DP32(data, VDATA, VM, vm);
     data = FIELD_DP32(data, VDATA, LMUL, s->lmul);
@@ -1408,6 +1409,12 @@ static bool opivx_trans(uint32_t vd, uint32_t rs1, uint32_t vs2, uint32_t vm,
     return true;
 }
 
+static bool opivx_trans(uint32_t vd, uint32_t rs1, uint32_t vs2, uint32_t vm,
+                        gen_helper_opivx *fn, DisasContext *s)
+{
+    return opivx_trans_ext(vd, rs1, vs2, vm, fn, s, EXT_SIGN);
+}
+
 static bool opivx_check(DisasContext *s, arg_rmrr *a)
 {
     return require_rvv(s) &&
diff --git a/target/riscv/tcg/insn_trans/trans_rvvk.c.inc b/target/riscv/tcg/insn_trans/trans_rvvk.c.inc
index 32255d3a..d86ddda8 100644
--- a/target/riscv/tcg/insn_trans/trans_rvvk.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_rvvk.c.inc
@@ -58,8 +58,20 @@ static bool vclmul_vx_check(DisasContext *s, arg_rmrr *a)
            s->sew == MO_64;
 }
 
-GEN_VX_MASKED_TRANS(vclmul_vx, vclmul_vx_check)
-GEN_VX_MASKED_TRANS(vclmulh_vx, vclmul_vx_check)
+/* If XLEN < SEW, the value in rs1 is zero-extended to SEW bits. */
+#define GEN_VX_ZEXT_MASKED_TRANS(NAME, CHECK)                    \
+    static bool trans_##NAME(DisasContext *s, arg_rmrr *a)       \
+    {                                                            \
+        if (CHECK(s, a)) {                                       \
+            return opivx_trans_ext(a->rd, a->rs1, a->rs2, a->vm, \
+                                   gen_helper_##NAME, s,         \
+                                   EXT_ZERO);                    \
+        }                                                        \
+        return false;                                            \
+    }
+
+GEN_VX_ZEXT_MASKED_TRANS(vclmul_vx, vclmul_vx_check)
+GEN_VX_ZEXT_MASKED_TRANS(vclmulh_vx, vclmul_vx_check)
 
 /*
  * Zvbb
diff --git a/target/riscv/tcg/vcrypto_helper.c b/target/riscv/tcg/vcrypto_helper.c
index 9a0d9b4f..967a1e7f 100644
--- a/target/riscv/tcg/vcrypto_helper.c
+++ b/target/riscv/tcg/vcrypto_helper.c
@@ -52,13 +52,16 @@ static uint64_t clmulh64(uint64_t y, uint64_t x)
     return result;
 }
 
+/* rs1 is zero-extended to SEW, so read it as target_ulong. */
+#define OP_UZU_D uint64_t, target_ulong, uint64_t, uint64_t, uint64_t
+
 RVVCALL(OPIVV2, vclmul_vv, OP_UUU_D, H8, H8, H8, clmul64)
 GEN_VEXT_VV(vclmul_vv, 8)
-RVVCALL(OPIVX2, vclmul_vx, OP_UUU_D, H8, H8, clmul64)
+RVVCALL(OPIVX2, vclmul_vx, OP_UZU_D, H8, H8, clmul64)
 GEN_VEXT_VX(vclmul_vx, 8)
 RVVCALL(OPIVV2, vclmulh_vv, OP_UUU_D, H8, H8, H8, clmulh64)
 GEN_VEXT_VV(vclmulh_vv, 8)
-RVVCALL(OPIVX2, vclmulh_vx, OP_UUU_D, H8, H8, clmulh64)
+RVVCALL(OPIVX2, vclmulh_vx, OP_UZU_D, H8, H8, clmulh64)
 GEN_VEXT_VX(vclmulh_vx, 8)
 
 RVVCALL(OPIVV2, vror_vv_b, OP_UUU_B, H1, H1, H1, ror8)
-- 
2.43.7


