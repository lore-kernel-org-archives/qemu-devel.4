Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5A92606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:51:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H1Uk4Jcg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgfSK-0008L6-PL; Thu, 24 Dec 2026 04:49:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xgfSI-0008KH-Q8
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 04:49:50 -0500
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xgfSG-0000Wp-Tp
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 04:49:50 -0500
Received: by mail-pl1-x630.google.com with SMTP id
 d9443c01a7336-2f738ca2c22so17809185ad.2
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 01:49:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798105786; x=1798710586; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oVWVMvcRtHm4798yXf8p55hY02LHVx6AtVImsoaNt2I=;
 b=H1Uk4JcgNDuED1/Btp6OyKTZ6YNQH5ryxoxThLATtaB1sVq0PaQ5SaJzBqfZWl1eJl
 DmHh5SyDaSsKBRsQ9JDIX3Chuz3IU8xHIoJUP2pNz1ebvfwMktSnj5St6jipcQeSGdRK
 EeaAmE/E9SflnL7wZ2DCAMof+wb/AyvOe0XAUInZqQWS4H5pU0LIxA7n5JjsdooaHQIi
 V1Sq4QdVELdyv6ZRrvso8pa0mMXEQt9IO4M+v+p03zn2Vfk1HXeMutNt45Swfh9OpvCC
 92s9hzR5Zuh5n5CllQvBIVQmEzLITMeUXoOM8ryzsQxlIW+86WrkcpPvlyGyUmGy8ya+
 1lXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798105786; x=1798710586;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=oVWVMvcRtHm4798yXf8p55hY02LHVx6AtVImsoaNt2I=;
 b=qixtiinQPG3c0httJ9Crhiywy1I4rstmzsQyzI/HqJR5sp4cYAlz6CtgTuVsqCqTaS
 TMeI9sMp+pO5YvCjR+RB/nANm5izCI6IGEb6S2TbuwFDL7Hbvh4yZbHwSOBR+S9/PI0N
 5AqimJrBVjhZvLYtuROg8gjQQfaC1LE7+9iz5U5G3Vca3PIbzYuK2Ho7O3xmT/2CYTa1
 qj8tF51mfda04juCpJDdQ7caQXtHmy+vINlIXpxFqdZgotEEuOzouFuaNGXIZj2m4zMp
 LaRUcXOUPvNlrIhG1ZGv4X2246EqihcTkDFEjJPQxN7gbYa6kW82iOAz0MahS6yRzBNO
 d1Gg==
X-Gm-Message-State: AB4q+uHEezXDgdilg/lyXscQo+Z6QYJPyFOxj9BJXs4VQqovAdCpsY9C
 RkgnbP80JvWhCSZCQXxIqg+eleSj7XKEZwtdKdDm7ne5HOm/UNuQlOtJ
X-Gm-Gg: AZFdTZfkLcnMxjxO3VMfM1sfayHguSPOrA/6CPl7a7o/ruwmUqm+WAapwkWjNsrRSvW
 DSZlHY9mVG7N8mAIGEE4Ib5nrTbJaXJ0W29/epQgvmf5IoYjvRroZ0yyCPcxvMm/b38/ocT3bmC
 gmsPmka2Cz/S44M/lnDkcBnZ9g8ZGS/LVifnapiWVuRWL4PMMCRU3d7KknEYeFM7gxyAHqjZ+uP
 TwCPHZfQ45OhxE5MYg9gJggf4VBjVnaB4iJz923lIPDLXmoSWoI5Fxrvdo2+LTZqs9efBekrRH9
 /fBxlNTYoKcvMT191gTXZfbubiQQbhKf304W8t7kWDbkeBBhrN1tCBlb/+vrXV9SQT5r8mguDa2
 Z1IoemoL3CedMLcTa/BkDgDKWqPQko9ziMw9c1O3lYXlew5QZJXzf2Ae5YRcwn4whw2VQGcBgHb
 FlCy7q6B3T8xtSfnzOw6EPURRzaqAOm5YrOLDvN3qanoZ66BgbpsapSLn79wxvMIVylX/xghcwL
 u5pa5pMTqWhHfQ9O1vt+AZVPL13PbcVLG2HjDFgIqqesNRijPXU8TihJWsb5FPnuj99F5CY9r8G
 XuZ+bnaWJko4bZ16QM80HrVv3D2PVL7TX+njW1rBBfxkNGLG8w==
X-Received: by 2002:a17:903:986:b0:2e8:93b1:49cc with SMTP id
 d9443c01a7336-2f772325d6fmr78560715ad.35.1798105786266; 
 Thu, 24 Dec 2026 01:49:46 -0800 (PST)
Received: from [127.0.1.1] ([183.6.125.102]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a1a0120sm113122085ad.2.2026.12.24.01.49.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 01:49:45 -0800 (PST)
From: WX Chen <wxchen0913@gmail.com>
Date: Thu, 24 Dec 2026 17:49:25 +0800
Subject: [PATCH v2 1/5] target/riscv: add RVTSO memory ordering for
 floating-point memory accesses
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-fix-riscv-memory-ordering-20261211-v2-1-f0d2318dd7fa@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798105776; l=3713;
 i=wxchen0913@gmail.com; s=20260725; h=from:subject:message-id;
 bh=UIVy3Yke+Conl1UNPoVL+MB107jT07pQumtN7sRPTLg=;
 b=QMeiPF0MFsv8Z6HsCRr1L53Z8T+IV8xnpQWGVHsCXramaoQjeZBrJsKW3cc8y89+ws1ipIWWg
 mkL/frEpnQiCzG8WQkGiFmoVovG7srp2s4Kyw2YEr768xS0I+NG/w35
X-Developer-Key: i=wxchen0913@gmail.com; a=ed25519;
 pk=FX63IRxmtz1BCNzHxOOWDPTo8L/D0YUxlIKc1WKi7wo=
Received-SPF: pass client-ip=2607:f8b0:4864:20::630;
 envelope-from=wxchen0913@gmail.com; helo=mail-pl1-x630.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RISC-V Ztso extension provides default memory ordering of:
    R -> R,  R -> W,  W -> W,  without W -> R,
but trans_flw, trans_fsw, trans_fld, trans_fsd, trans_flh and trans_fsh
currently lack the ordering listed above. This may not satisfy the guest
requirements on hosts with weak memory ordering.
This patch adds the above ordering in these functions.

Fixes: 09c4e887595a ("RISC-V: Add support for Ztso")
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: WX Chen <wxchen0913@gmail.com>
---
 target/riscv/tcg/insn_trans/trans_rvd.c.inc   |  9 +++++++++
 target/riscv/tcg/insn_trans/trans_rvf.c.inc   | 10 ++++++++++
 target/riscv/tcg/insn_trans/trans_rvzfh.c.inc |  8 ++++++++
 3 files changed, 27 insertions(+)

diff --git a/target/riscv/tcg/insn_trans/trans_rvd.c.inc b/target/riscv/tcg/insn_trans/trans_rvd.c.inc
index 1be2bee9465d9d0cdc5195bf0ca37d7c542d09ed..462169002d29e4f3614772f479c6500ec0b78748 100644
--- a/target/riscv/tcg/insn_trans/trans_rvd.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_rvd.c.inc
@@ -69,6 +69,10 @@ static bool trans_fld(DisasContext *ctx, arg_fld *a)
     addr = get_address(ctx, a->rs1, a->imm);
     tcg_gen_qemu_ld_i64(cpu_fpr[a->rd], addr, ctx->mem_idx, memop);
 
+    if (ctx->ztso) {
+        tcg_gen_mb(TCG_MO_LD_LD | TCG_MO_LD_ST | TCG_BAR_LDAQ);
+    }
+
     mark_fs_dirty(ctx);
     return true;
 }
@@ -95,6 +99,11 @@ static bool trans_fsd(DisasContext *ctx, arg_fsd *a)
 
     decode_save_opc(ctx, 0);
     addr = get_address(ctx, a->rs1, a->imm);
+
+    if (ctx->ztso) {
+        tcg_gen_mb(TCG_MO_LD_ST | TCG_MO_ST_ST | TCG_BAR_STRL);
+    }
+
     tcg_gen_qemu_st_i64(cpu_fpr[a->rs2], addr, ctx->mem_idx, memop);
     return true;
 }
diff --git a/target/riscv/tcg/insn_trans/trans_rvf.c.inc b/target/riscv/tcg/insn_trans/trans_rvf.c.inc
index 636dec1664dea9a80d88d9c1c78f55339c517eb8..45563c624b4a14308687207947596f96233e7738 100644
--- a/target/riscv/tcg/insn_trans/trans_rvf.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_rvf.c.inc
@@ -60,6 +60,11 @@ static bool trans_flw(DisasContext *ctx, arg_flw *a)
     addr = get_address(ctx, a->rs1, a->imm);
     dest = cpu_fpr[a->rd];
     tcg_gen_qemu_ld_i64(dest, addr, ctx->mem_idx, memop);
+
+    if (ctx->ztso) {
+        tcg_gen_mb(TCG_MO_LD_LD | TCG_MO_LD_ST | TCG_BAR_LDAQ);
+    }
+
     gen_nanbox_s(dest, dest);
 
     mark_fs_dirty(ctx);
@@ -84,6 +89,11 @@ static bool trans_fsw(DisasContext *ctx, arg_fsw *a)
 
     decode_save_opc(ctx, 0);
     addr = get_address(ctx, a->rs1, a->imm);
+
+    if (ctx->ztso) {
+        tcg_gen_mb(TCG_MO_LD_ST | TCG_MO_ST_ST | TCG_BAR_STRL);
+    }
+
     tcg_gen_qemu_st_i64(cpu_fpr[a->rs2], addr, ctx->mem_idx, memop);
     return true;
 }
diff --git a/target/riscv/tcg/insn_trans/trans_rvzfh.c.inc b/target/riscv/tcg/insn_trans/trans_rvzfh.c.inc
index 4af717ce54caefa1c0fe4e148d781f2990b74d85..88a94d74c970c898dab910c7edc4e21bdad09564 100644
--- a/target/riscv/tcg/insn_trans/trans_rvzfh.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_rvzfh.c.inc
@@ -65,6 +65,10 @@ static bool trans_flh(DisasContext *ctx, arg_flh *a)
     tcg_gen_qemu_ld_i64(dest, t0, ctx->mem_idx, memop);
     gen_nanbox_h(dest, dest);
 
+    if (ctx->ztso) {
+        tcg_gen_mb(TCG_MO_LD_LD | TCG_MO_LD_ST | TCG_BAR_LDAQ);
+    }
+
     mark_fs_dirty(ctx);
     return true;
 }
@@ -89,6 +93,10 @@ static bool trans_fsh(DisasContext *ctx, arg_fsh *a)
         t0 = temp;
     }
 
+    if (ctx->ztso) {
+        tcg_gen_mb(TCG_MO_LD_ST | TCG_MO_ST_ST | TCG_BAR_STRL);
+    }
+
     tcg_gen_qemu_st_i64(cpu_fpr[a->rs2], t0, ctx->mem_idx, memop);
 
     return true;

-- 
2.48.1


