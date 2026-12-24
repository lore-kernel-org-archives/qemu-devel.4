Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B970606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:50:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=srGaB7eJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgfSO-0008Lv-L2; Thu, 24 Dec 2026 04:49:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xgfSM-0008LU-Uj
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 04:49:54 -0500
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xgfSK-00013C-5e
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 04:49:54 -0500
Received: by mail-pl1-x62d.google.com with SMTP id
 d9443c01a7336-2f596345d15so14602255ad.1
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 01:49:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798105790; x=1798710590; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=y0rGJwrrzegSeUm+Gnn8WBtc2YpHaOvpEtKOQTb/PSg=;
 b=srGaB7eJLKlbbPWdXidgsRFEnaAURTryUN+w9h9L2UMcifzWpp2MTW47ivjyOsAtLe
 B5JmnsIWrxyVoni6CLzEUAAN3t3P52vmG4NJGG0Xc5on7BNKvd2EHgEqg3r4tgjnRsnt
 gVtrGPPTQ9WzRjdXrRAnBe7oYhPaACtWVjcSIdgMZUl/DkEm+ve0HhRQTtrAZBfeEV18
 204Vl3OewkZkXXKq/W3XxTuaXUSLBqKlKmH8Kg1UgxhfF2dneHi97lsrvmcYYDRPYrp6
 aeEA68dVG++oX6fC620muj9wn+r3KT0ydBdht0R5gQIP2lEc3c9la6coj/CInzUBdgpn
 STqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798105790; x=1798710590;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=y0rGJwrrzegSeUm+Gnn8WBtc2YpHaOvpEtKOQTb/PSg=;
 b=TF3sMMrCtNHt5/Gj73E5D6R0b4s8zDIy4Frq7b9UBk76iNVCLb+BqTYhFk4gqDjxH3
 nbb7cKCsA1yzdmzTlW2VExoTCvFzFftIo2wiykliuWiPPa03niOsPntWyGJws5eCefTb
 LqQOaSr/RA9z1qEcWkYhn7g6vn68IqYWISuVwXWNi51HTSjYbmP7xECXKiS21TFHVwWI
 wXhxDia5cELvsMtsPZWSmnwk3KXlQJImZE5uiD7Gi+BecIJ6pTPx/xxSOB64yRXQvqlI
 oGAs8buAcmibwTJLvnCgroyIdSzKxZRZHnv4GCEmasHkRc6UWAm83fl9163iYIhVnOq6
 HPZw==
X-Gm-Message-State: AB4q+uG+jXCohzcqvPtXRiDM41z0V+wq/uQEVyUOl3Klqs1YeCiXXJxn
 aAGEF+IzyAXjaE19FR1CKo8fBF9P8uW3m/++QrUrRB9IP3Py463QmIFg/ZyjMF48
X-Gm-Gg: AZFdTZdeKBesbocW0EZ3oFi1L5p1y3wjsO+aDxGs+0/pfpcKNxLzV5k/1/xe4L2ikEO
 KI+ZBFEWNSR+zOUsD/78FutOuTspPswcjjwBR3BFJP799zYA7w+5e3EUbgy2AUn0gyx13ft0p0Z
 72NKrFYEEaiLjTFieE+o330LjGLRGbbFJ/b42uv0am/LtahrqUZSPv5y7Af6S9qA8K9+2Pj9gYq
 hKchJNq0SMra+vzWtpKVS8BYJ2A0Vlxtvm+871THjcJJd0IC02j37sKM2KFlr9f71XLKBhAmAts
 Xl5YhChxvnl77wHgPi25JMi2nWbNAB1M8M2YMjWKgNr6T+iEW6plyUzfepzyeIrwzH/hfAOKnpE
 stFjONlpFAGv/naDylbA5AGUSCjVJic5Jo30yyegvKxvWoZPY9RZJNo3z+iCVacaQnzYRIqX2kR
 lVVW583xWr+GelpCHPqkb47wJ/Fb05yN22d/Hll6i8EA1LEYhMiN5rkzV4sZnqHF00youHG4uyh
 lqXNUhWtuR+rwx1fe5O6QWkGRj8hJe9GacsBq4BIX6vgsv8H8nXvaHLQVNikEpphoBtx6tARS+u
 jqmBlUbLq608l36QpwZFjHBUp4TfCC3rgJnAILQK78hY3bPIfg==
X-Received: by 2002:a17:902:ccca:b0:2e9:787c:8e68 with SMTP id
 d9443c01a7336-2f771b058c6mr66311615ad.0.1798105790473; 
 Thu, 24 Dec 2026 01:49:50 -0800 (PST)
Received: from [127.0.1.1] ([183.6.125.102]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a1a0120sm113122085ad.2.2026.12.24.01.49.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 01:49:50 -0800 (PST)
From: WX Chen <wxchen0913@gmail.com>
Date: Thu, 24 Dec 2026 17:49:26 +0800
Subject: [PATCH v2 2/5] target/riscv: add RVTSO memory ordering for vector
 memory accesses
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-fix-riscv-memory-ordering-20261211-v2-2-f0d2318dd7fa@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798105776; l=6203;
 i=wxchen0913@gmail.com; s=20260725; h=from:subject:message-id;
 bh=2PD4P/NzcLEu4AyxTBZg6xiX2Q7PROZRUwqeq6/R20Y=;
 b=HKz1mWXke4I7ctcexyvmx8ySjOaJDuQpQRjtkUQuVXnzSliC9nW6dQ0X2BSv1rVB5WDGMAVjO
 DH5Jp0F2YTVBGtYjdTSG2+YiDHsgNGQnvxVRsCOv79S7csRN+spVHH+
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RISC-V Ztso extension provides default memory ordering of:
    R -> R,  R -> W,  W -> W,  without W -> R,
but ldst_stride_trans, ldst_index_trans, ldff_trans and ldst_whole_trans
currently lack the ordering listed above. This may not satisfy the guest
requirements on hosts with weak memory ordering.
This patch adds the above ordering in these functions.

Fixes: 09c4e887595a ("RISC-V: Add support for Ztso")
Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Signed-off-by: WX Chen <wxchen0913@gmail.com>
---
 target/riscv/tcg/insn_trans/trans_rvv.c.inc | 56 +++++++++++++++++++++++++----
 1 file changed, 50 insertions(+), 6 deletions(-)

diff --git a/target/riscv/tcg/insn_trans/trans_rvv.c.inc b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
index 7e1295f33e7d4b7a2ff26cbf428f6b5d9eb682ff..0949884b426b7d0995c76d11c1fde9445a9dcac9 100644
--- a/target/riscv/tcg/insn_trans/trans_rvv.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
@@ -880,7 +880,7 @@ typedef void gen_helper_ldst_stride(TCGv_ptr, TCGv_ptr, TCGv,
 
 static bool ldst_stride_trans(uint32_t vd, uint32_t rs1, uint32_t rs2,
                               uint32_t data, gen_helper_ldst_stride *fn,
-                              DisasContext *s)
+                              DisasContext *s, bool is_store)
 {
     TCGv_ptr dest, mask;
     TCGv base, stride;
@@ -896,10 +896,22 @@ static bool ldst_stride_trans(uint32_t vd, uint32_t rs1, uint32_t rs2,
     tcg_gen_addi_ptr(dest, tcg_env, vreg_ofs(s, vd));
     tcg_gen_addi_ptr(mask, tcg_env, vreg_ofs(s, 0));
 
+    /*
+     * See ztso comment in ldst_us_trans for more info on why
+     * the barriers are put around the loop.
+     */
+    if (is_store && s->ztso) {
+        tcg_gen_mb(TCG_MO_LD_ST | TCG_MO_ST_ST | TCG_BAR_STRL);
+    }
+
     mark_vs_dirty(s);
 
     fn(dest, mask, base, stride, tcg_env, desc);
 
+    if (!is_store && s->ztso) {
+        tcg_gen_mb(TCG_MO_LD_LD | TCG_MO_LD_ST | TCG_BAR_LDAQ);
+    }
+
     finalize_rvv_inst(s);
     return true;
 }
@@ -924,7 +936,7 @@ static bool ld_stride_op(DisasContext *s, arg_rnfvm *a, uint8_t eew)
     data = FIELD_DP32(data, VDATA, NF, a->nf);
     data = FIELD_DP32(data, VDATA, VTA, s->vta);
     data = FIELD_DP32(data, VDATA, VMA, s->vma);
-    return ldst_stride_trans(a->rd, a->rs1, a->rs2, data, fn, s);
+    return ldst_stride_trans(a->rd, a->rs1, a->rs2, data, fn, s, false);
 }
 
 static bool ld_stride_check(DisasContext *s, arg_rnfvm* a, uint8_t eew)
@@ -958,7 +970,7 @@ static bool st_stride_op(DisasContext *s, arg_rnfvm *a, uint8_t eew)
         return false;
     }
 
-    return ldst_stride_trans(a->rd, a->rs1, a->rs2, data, fn, s);
+    return ldst_stride_trans(a->rd, a->rs1, a->rs2, data, fn, s, true);
 }
 
 static bool st_stride_check(DisasContext *s, arg_rnfvm* a, uint8_t eew)
@@ -981,7 +993,7 @@ typedef void gen_helper_ldst_index(TCGv_ptr, TCGv_ptr, TCGv,
 
 static bool ldst_index_trans(uint32_t vd, uint32_t rs1, uint32_t vs2,
                              uint32_t data, gen_helper_ldst_index *fn,
-                             DisasContext *s)
+                             DisasContext *s, bool is_store)
 {
     TCGv_ptr dest, mask, index;
     TCGv base;
@@ -998,10 +1010,22 @@ static bool ldst_index_trans(uint32_t vd, uint32_t rs1, uint32_t vs2,
     tcg_gen_addi_ptr(index, tcg_env, vreg_ofs(s, vs2));
     tcg_gen_addi_ptr(mask, tcg_env, vreg_ofs(s, 0));
 
+    /*
+     * See ztso comment in ldst_us_trans for more info on why
+     * the barriers are put around the loop.
+     */
+    if (is_store && s->ztso) {
+        tcg_gen_mb(TCG_MO_LD_ST | TCG_MO_ST_ST | TCG_BAR_STRL);
+    }
+
     mark_vs_dirty(s);
 
     fn(dest, mask, base, index, tcg_env, desc);
 
+    if (!is_store && s->ztso) {
+        tcg_gen_mb(TCG_MO_LD_LD | TCG_MO_LD_ST | TCG_BAR_LDAQ);
+    }
+
     finalize_rvv_inst(s);
     return true;
 }
@@ -1045,7 +1069,7 @@ static bool ld_index_op(DisasContext *s, arg_rnfvm *a, uint8_t eew)
     data = FIELD_DP32(data, VDATA, NF, a->nf);
     data = FIELD_DP32(data, VDATA, VTA, s->vta);
     data = FIELD_DP32(data, VDATA, VMA, s->vma);
-    return ldst_index_trans(a->rd, a->rs1, a->rs2, data, fn, s);
+    return ldst_index_trans(a->rd, a->rs1, a->rs2, data, fn, s, false);
 }
 
 static bool ld_index_check(DisasContext *s, arg_rnfvm* a, uint8_t eew)
@@ -1098,7 +1122,7 @@ static bool st_index_op(DisasContext *s, arg_rnfvm *a, uint8_t eew)
     data = FIELD_DP32(data, VDATA, VM, a->vm);
     data = FIELD_DP32(data, VDATA, LMUL, emul);
     data = FIELD_DP32(data, VDATA, NF, a->nf);
-    return ldst_index_trans(a->rd, a->rs1, a->rs2, data, fn, s);
+    return ldst_index_trans(a->rd, a->rs1, a->rs2, data, fn, s, true);
 }
 
 static bool st_index_check(DisasContext *s, arg_rnfvm* a, uint8_t eew)
@@ -1135,6 +1159,14 @@ static bool ldff_trans(uint32_t vd, uint32_t rs1, uint32_t data,
 
     fn(dest, mask, base, tcg_env, desc);
 
+    /*
+     * See ztso comment in ldst_us_trans for more info on why
+     * the barriers are put around the loop.
+     */
+    if (s->ztso) {
+        tcg_gen_mb(TCG_MO_LD_LD | TCG_MO_LD_ST | TCG_BAR_LDAQ);
+    }
+
     finalize_rvv_inst(s);
 
     /* vector unit-stride fault-only-first load may modify vl CSR */
@@ -1193,6 +1225,14 @@ static bool ldst_whole_trans(uint32_t vd, uint32_t rs1, uint32_t nf,
      */
     bool use_helper_fn = !s->vstart_eq_zero;
 
+    /*
+     * See ztso comment in ldst_us_trans for more info on why
+     * the barriers are put around the loop.
+     */
+    if (!is_load && s->ztso) {
+        tcg_gen_mb(TCG_MO_LD_ST | TCG_MO_ST_ST | TCG_BAR_STRL);
+    }
+
     if (!use_helper_fn) {
         uint32_t size = s->cfg_ptr->vlenb * nf;
         TCGv_i64 t8 = tcg_temp_new_i64();
@@ -1244,6 +1284,10 @@ static bool ldst_whole_trans(uint32_t vd, uint32_t rs1, uint32_t nf,
         fn(dest, base, tcg_env, desc);
     }
 
+    if (is_load && s->ztso) {
+        tcg_gen_mb(TCG_MO_LD_LD | TCG_MO_LD_ST | TCG_BAR_LDAQ);
+    }
+
     finalize_rvv_inst(s);
     return true;
 }

-- 
2.48.1


