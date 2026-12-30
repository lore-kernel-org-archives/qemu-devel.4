Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A771E606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 13:33:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=10xengineers.ai header.i=@10xengineers.ai header.a=rsa-sha256 header.s=google header.b=hyrXxttH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xitnV-0002yA-Cn; Wed, 30 Dec 2026 08:32:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xitnT-0002xq-Q0
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 08:32:55 -0500
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xitnR-0002uR-UJ
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 08:32:55 -0500
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bf3a271d7aso21948385e9.3
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 05:32:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=10xengineers.ai; s=google; t=1798637572; x=1799242372; darn=nongnu.org;
 h=references:in-reply-to:message-id:date:cc:to:subject:from:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=8qdByY61tuTUpHuFIuuXuuwFg6n7/uzDybEodefPips=;
 b=hyrXxttHQTJ56/fGTDInec21nBaSr04IdLNRkTKV7CEWBidkCsV/b8goY8CAV8VPRf
 lNJJA34YMpNM4PIkRTrRon4oEIcYCtO5F7rEWmbRGa0Fab/Ih/txXfpAt7rx3/XzvOW/
 Yu8rYPyDPqdKm9x7INu6NvOVJ21Mopp7PP+wnYpp78+LPtYTrjUM3/oSP2Hqf2MeCUCk
 OYDRIzYyGW4QkG9F6j6Fqu9ON3OPWGnSFvaWhi+5VZk/BcB+NBj1IB4kBFqj2KTxx8wK
 nUfBmE0KNpE0ab6wkZ1QZE+dORdP/uJ78J5jihcRd6tbN9lZYTI81Ys7GZkiod+MsvHy
 3UZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798637572; x=1799242372;
 h=references:in-reply-to:message-id:date:cc:to:subject:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8qdByY61tuTUpHuFIuuXuuwFg6n7/uzDybEodefPips=;
 b=E9q/FdZnGtxn0QDQQi9Pae60Wf3n5LA/lRyqNfMjyxhKIv/2Y/Mr4rpYP6F7CHqEDb
 tWnKQjSzszdJKXWjpwntYfIRhJ/rd3OsUPJ1JTa0JtLwwYZ7F3jjbGYuW2/4AVVIUGO0
 K55MkxuC9oOQkq72+wbfhO+2txs99hxl29tz5i/I9uikEzhLwqGVTmXhivTzwWx8zIGr
 ZTfKGwhykx1fcvIFWEZ7RDJ0x5QR5m1WseKUGGJfcBfvz2UjCwAHWBvz/JJUqEx5Kqhx
 amHhvu3ki4OFnd+ZQcEdoASB0kPhq+2KeJ9Yuotn2BsZ/UuaulX17xEWObKWEbj4Jkje
 dGDw==
X-Gm-Message-State: AB4q+uGn5QQxX58UmuJmDXj0VYzmI1B7iR+FQHK4fzkaNcO34HUhz6ZW
 cf5oZ2eNdQRqttBKiLtBTmAOJtr9A15TfN1nO7t8yzF3zHISqIA8iBkP7ay6+jfytK/7n4ODbXU
 GEiyZ
X-Gm-Gg: AZFdTZdQur4I8G1l0nOvmOV1kSrlrjZjD95SfPFmGGxOt018hopnPwKnaeQsTACPcWT
 A5A57n0YFn3vmzYLYpH9ovceb3hHaDIf4/ue4BDUO2rX3mq0hZ148sVmK2+DvBXRfHv2XuFfNN/
 lzSe6L/am/fWeLKbgI8yscynfhrr50IoJEfJE6D/p1nGut3tNdrEjjoA1rVHjLmg02GK/uyo/zr
 1+kN1KbZjIHVDrYqmfcpg/kjpyf48aDiU4yffB9FcLOz6U/knYVhEOz0gNxF/3mH/thYhou8dB5
 lN+kpOjEbMcKPwZNWtlT5iZZdhGIZxrFbPkDpipWmSEg2/uMWYFQhmshfcQADyq20OsZeu78yYp
 x9g7qU2GrWenxzx4mE26MBzUXFUvFpK8EbwIBWBGAiKQKLJqZCPgVmUO1TmCJYWAF57rFAWTfmr
 tNZVjGvoCqQicS5Dsh9MMJ4GlMlSIPTo8XmZNG4bT8Ox3tdFNhuMdRKE5ZInEay7nugyWtaX1RQ
 w6Giu/cOpshEjg0/ho0KKwCGDfbSrrDvKX1vjCQi8w6g2ZDZm0t5sZPBSzJXWKQULNq/unrovK6
 D/m5nUVbn5MRMQtK6c+PZSB2A7rXT/a8ObfwDID3cHyQC96uF5BRp7qcRqlg
X-Received: by 2002:a05:600c:474a:b0:4bd:c09f:8d95 with SMTP id
 5b1f17b1804b1-4bdcf891592mr454610155e9.8.1798637571698; 
 Wed, 30 Dec 2026 05:32:51 -0800 (PST)
Received: from [192.168.100.150] ([182.180.105.19])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f135d086desm49894741f8f.32.2026.12.30.05.32.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 05:32:51 -0800 (PST)
From: BilalAli10x <bilal.ali@10xengineers.ai>
Subject: [PATCH 1/2] target/riscv: read sp with get_gpr() in cm.push and cm.pop
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
Date: Wed, 30 Dec 2026 18:32:48 +0500
Message-ID: <179863756839.2253480.13948169520580941934@10xengineers.ai>
In-Reply-To: <179863545110.2173482.14206466289824852366@10xengineers.ai>
References: <179863545110.2173482.14206466289824852366@10xengineers.ai>
Received-SPF: pass client-ip=2a00:1450:4864:20::333;
 envelope-from=bilal.ali@10xengineers.ai; helo=mail-wm1-x333.google.com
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

cm.push and cm.pop get sp with dest_gpr() and then read from it.
dest_gpr() is for the destination of an instruction: when the
effective XLEN is smaller than TARGET_LONG_BITS, for example an RV32
CPU on qemu-system-riscv64 or U-mode with UXL = 32, it returns a new
temporary instead of cpu_gpr[xSP]. The value read is then undefined
and TCG aborts with "temp_load: code should not be reached".

Read the old sp with get_gpr() and keep dest_gpr() for the new value.

Sebastian Hesselbarth reported this in the issue and suggested reading
sp with get_gpr().

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/3979
Fixes: 193eb522e408 ("target/riscv: add support for Zcmp extension")
Signed-off-by: BilalAli10x <bilal.ali@10xengineers.ai>
---
 target/riscv/tcg/insn_trans/trans_rvzce.c.inc | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/target/riscv/tcg/insn_trans/trans_rvzce.c.inc b/target/riscv/tcg/insn_trans/trans_rvzce.c.inc
index 71b4ca54..5270b071 100644
--- a/target/riscv/tcg/insn_trans/trans_rvzce.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_rvzce.c.inc
@@ -179,11 +179,12 @@ static bool gen_pop(DisasContext *ctx, arg_cmpp *a, bool ret, bool ret_val)
     int reg_size = memop_size(memop);
     target_ulong stack_adj = ROUND_UP(ctpop32(reg_bitmap) * reg_size, 16) +
                              a->spimm;
+    TCGv old_sp = get_gpr(ctx, xSP, EXT_NONE);
     TCGv sp = dest_gpr(ctx, xSP);
     TCGv addr = tcg_temp_new();
     int i;
 
-    tcg_gen_addi_tl(addr, sp, stack_adj - reg_size);
+    tcg_gen_addi_tl(addr, old_sp, stack_adj - reg_size);
 
     memop |= ctx->mo_endianness;
     for (i = X_Sn + 11; i >= 0; i--) {
@@ -195,7 +196,7 @@ static bool gen_pop(DisasContext *ctx, arg_cmpp *a, bool ret, bool ret_val)
         }
     }
 
-    tcg_gen_addi_tl(sp, sp, stack_adj);
+    tcg_gen_addi_tl(sp, old_sp, stack_adj);
     gen_set_gpr(ctx, xSP, sp);
 
     if (ret_val) {
@@ -233,11 +234,12 @@ static bool trans_cm_push(DisasContext *ctx, arg_cm_push *a)
     int reg_size = memop_size(memop);
     target_ulong stack_adj = ROUND_UP(ctpop32(reg_bitmap) * reg_size, 16) +
                              a->spimm;
+    TCGv old_sp = get_gpr(ctx, xSP, EXT_NONE);
     TCGv sp = dest_gpr(ctx, xSP);
     TCGv addr = tcg_temp_new();
     int i;
 
-    tcg_gen_subi_tl(addr, sp, reg_size);
+    tcg_gen_subi_tl(addr, old_sp, reg_size);
 
     memop |= ctx->mo_endianness;
     for (i = X_Sn + 11; i >= 0; i--) {
@@ -248,7 +250,7 @@ static bool trans_cm_push(DisasContext *ctx, arg_cm_push *a)
         }
     }
 
-    tcg_gen_subi_tl(sp, sp, stack_adj);
+    tcg_gen_subi_tl(sp, old_sp, stack_adj);
     gen_set_gpr(ctx, xSP, sp);
 
     return true;
-- 
2.43.7


