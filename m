Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A08F6606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:50:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p0kA1GAn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgfSQ-0008Nr-93; Thu, 24 Dec 2026 04:49:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xgfSP-0008Lx-0j
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 04:49:57 -0500
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xgfSN-0001Zx-6t
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 04:49:56 -0500
Received: by mail-pl1-x62d.google.com with SMTP id
 d9443c01a7336-2f59c999af7so20942145ad.2
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 01:49:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798105794; x=1798710594; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ca7oqpT8s2m2X8b60oCDLqBK0CTuhyuhk+WMcMMnhX0=;
 b=p0kA1GAnLcHxrrC9jyj74Yy62KOfhRNfnmOfnOfEFL9FVXJy18QpCBuHHzPZJ+eNjh
 H/2K7rFwGMczqKB8fwcSJLYIXdgyzO5XUSV/qdb+9iyxO5Jz+WqCtb309d0msFTGpBSq
 kjy+f+d073ZAl+oxNIcWziYyhTr5TAnWt5xZkPSbb3IiIC717lPj3uCr4jwh+X+68TvR
 EOVaj1OF4ke3t12iRoO76h8WerZIXt/5A4LUvXB61pcJibi7CwxKeX2wVt++hwywbuSV
 xZqAf0MhEh9x9ONTEe5JoyELGnzfECfR4+vJGymyNoa4Tm9N3adkluWrx/1XQjK6+ynU
 p7GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798105794; x=1798710594;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ca7oqpT8s2m2X8b60oCDLqBK0CTuhyuhk+WMcMMnhX0=;
 b=0nHX2nX9mYYxbodO76v1KrPHAkJ1VXnACaa5QR9SSSTcyUB7LOgeTLTfN7jrtgwIfZ
 L0/jembXFV4w5iezxIprqzJsaPrZILPNXdmZPSURzvEDVCYU+Hcrp3Cr1lGuP+qX1iJN
 lg976AtlhaUVr6tIE/N/QkRRVeFrQXG3B2b9shDTWVrlP2QuOSLJVwy81+BioQbJENTx
 rO6qXNwzcxkrDyes2ajX2/SGWICFbpTbrAOXn6j30VTtkYArauaQHE02HzcjyM0vpqfN
 KJpEooHBm1ZeQE5MTU7JNNfskSAr47e6rFKjZPrgZwNNSHiJ2cGU4u8XmngcxukeKWuX
 NgTA==
X-Gm-Message-State: AB4q+uGPjHEW0CUoEakqsuNlO0RpmfMU1/+eOZrOAyHWuKpXqYMMvBhR
 zw0ZPQ5WKzqFSGW9N18hQGy786vDxntZU2Brr6NKmu0UIFfg7yudd1u8
X-Gm-Gg: AZFdTZdkizOWrePdpkA7xwiD7RkrIGItgcp544h/Q2yALpWkJ8OzypeB6TwPS+n8CoL
 4fySZSuD2OM+Y5C5/uZlbIUBxoiiGavTTh9qkTPNipheaTW4c1JIHpYL8DErCzNyRahYJZiFJNA
 OBxvfDvvoqGggRUWZjw+FGRyX4DSF6JvemQ2egt9/Yeft8eb+DVHzrJri/hrYD7sXW9U1a4XmL/
 pzniaERcnqfVV5CXOne6x1sAx27Mp7GmSw0s7GPKxpRv3WCR3QovqzlUlHPDTiTENR5k8WOi+0W
 uvJ+vPbOmpY6QkFKy2aMwG7FWDIskDK9I+f77LjsP/TUagWVjnFiE4Nes06eL5Akae+Rx6eJ68K
 dliZPQX0raSHxi+rmqPs9FV5jbINXKZP9U7cg2cWxzIjgpjLN0c1fZb3mVthOlanYyq/a+x2I2V
 irAU/3N0r5L3HhaxguZifM9UpGE6064ASAhyJoi1avXSwehVIXiQXOi+qDlJzbz3IysBSirA9Qg
 rv8iL7opeesnwN2NAss3bBI61sEtYYpfIj+pmwxGYJfIhCC8R/5RhrhYzBPJ+zzhaHz42aQ5RoU
 zgNb94x8NqT3JViy3S5D3rJkGpAzdElbkuA+hJxBu42NA99QE9SzKKdQOVlJrIiSJXthbUE=
X-Received: by 2002:a17:902:cf12:b0:2f7:2ec9:b3f4 with SMTP id
 d9443c01a7336-2f7722e8920mr73116245ad.20.1798105793865; 
 Thu, 24 Dec 2026 01:49:53 -0800 (PST)
Received: from [127.0.1.1] ([183.6.125.102]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a1a0120sm113122085ad.2.2026.12.24.01.49.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 01:49:53 -0800 (PST)
From: WX Chen <wxchen0913@gmail.com>
Date: Thu, 24 Dec 2026 17:49:27 +0800
Subject: [PATCH v2 3/5] target/riscv: fix release ordering in Zalasr
 gen_load_acquire
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-fix-riscv-memory-ordering-20261211-v2-3-f0d2318dd7fa@gmail.com>
References: <20261224-fix-riscv-memory-ordering-20261211-v2-0-f0d2318dd7fa@gmail.com>
In-Reply-To: <20261224-fix-riscv-memory-ordering-20261211-v2-0-f0d2318dd7fa@gmail.com>
To: qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, 
 Tao Tang <tangtao1634@phytium.com.cn>, qemu-riscv@nongnu.org, 
 WX Chen <wxchen0913@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798105776; l=2284;
 i=wxchen0913@gmail.com; s=20260725; h=from:subject:message-id;
 bh=re2cZdySBZiXBGqjC9YERYNm6wTlShwDxMnp6sB+38s=;
 b=vRK2gywsQdFBJkbr7WX9gObDVbq2AZQzTIuOzRVUzqVKc74Zuke/1IO8I09fj5l2UC1wThCHp
 7lIaVlOPBT9Cb20aYWdmmXc7m0oIGL+D5M3pos8wQGoQ/DyuGQJdJwX
X-Developer-Key: i=wxchen0913@gmail.com; a=ed25519;
 pk=FX63IRxmtz1BCNzHxOOWDPTo8L/D0YUxlIKc1WKi7wo=
Received-SPF: pass client-ip=2607:f8b0:4864:20::62d;
 envelope-from=wxchen0913@gmail.com; helo=mail-pl1-x62d.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RCsc ordering required by RVWMO Rule 7 was fixed in gen_store_release
by commit 1f19e0dea11b.
But in gen_load_acquire, a release ordering of RVWMO Rule 6
is needed for .aqrl instructions provided by Zalasr: lb/lh/lw/ld.aqrl.
Current implementation doesn't provide any memory barrier before the
.aqrl load instruction.

Add a memory barrier before the load instruction to satisfy the required
release ordering.

Also relax the memory barrier after both .aq and .aqrl loads to
enforce only the ordering required by acquire semantics (R->R and
R->W).

Fixes: 26154585c69c ("Add RISCV ZALASR extension")
Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
AI-used-for: code
Signed-off-by: WX Chen <wxchen0913@gmail.com>
---
 target/riscv/tcg/insn_trans/trans_rvzalasr.c.inc | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/target/riscv/tcg/insn_trans/trans_rvzalasr.c.inc b/target/riscv/tcg/insn_trans/trans_rvzalasr.c.inc
index 28d9b13c55ecf48a6fbb3ba3c7f384b5e978659a..9dec4bcb879d79d5f44b706bbc93ef0cd60efdf1 100644
--- a/target/riscv/tcg/insn_trans/trans_rvzalasr.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_rvzalasr.c.inc
@@ -22,7 +22,6 @@ static bool gen_load_acquire(DisasContext *ctx, arg_lb_aqrl *a, MemOp memop)
 
     TCGv addr = get_address(ctx, a->rs1, 0);
     TCGv dest = get_gpr(ctx, a->rd, EXT_NONE);
-    TCGBar bar = (a->rl) ? TCG_BAR_STRL : 0;
 
     /* Check that AQ is set, as this is mandatory */
     if (!a->aq) {
@@ -32,11 +31,16 @@ static bool gen_load_acquire(DisasContext *ctx, arg_lb_aqrl *a, MemOp memop)
     memop |= MO_ALIGN | ctx->mo_endianness;
     memop |= (ctx->cfg_ptr->ext_zama16b) ? MO_ATOM_WITHIN16 : 0;
 
+    /* .aqrl requires release order. */
+    if (a->rl) {
+        tcg_gen_mb(TCG_MO_LD_LD | TCG_MO_ST_LD | TCG_BAR_STRL);
+    }
+
     tcg_gen_qemu_ld_tl(dest, addr, ctx->mem_idx, memop);
     gen_set_gpr(ctx, a->rd, dest);
 
-    /* Add a memory barrier implied by AQ (mandatory) and RL (optional) */
-    tcg_gen_mb(TCG_MO_ALL | TCG_BAR_LDAQ | bar);
+    /* Both .aq and .aqrl order this load before later loads and stores. */
+    tcg_gen_mb(TCG_MO_LD_LD | TCG_MO_LD_ST | TCG_BAR_LDAQ);
 
     return true;
 }

-- 
2.48.1


