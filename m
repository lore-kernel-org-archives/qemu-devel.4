Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFB47606A322
	for <qemu-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:05:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZD4MmgTR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xh1E7-0004sz-Cs; Fri, 25 Dec 2026 04:04:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xh1E6-0004sZ-8j
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 04:04:38 -0500
Received: from mail-pl1-x62b.google.com ([2607:f8b0:4864:20::62b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xh1E2-0001EU-Uc
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 04:04:38 -0500
Received: by mail-pl1-x62b.google.com with SMTP id
 d9443c01a7336-2f71bcc2762so19257825ad.3
 for <qemu-devel@nongnu.org>; Fri, 25 Dec 2026 01:04:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798189473; x=1798794273; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6VKEIDP/QMuzhbZMV/6EBtptc2RC8f9ERkLAPMmeTmQ=;
 b=ZD4MmgTR0gUs2wjJyeUjEbvBwZOeHRF9RsLgVhTahnoFEw3Nx/1xd3FEUa2g3UGF+/
 at5egeuz5kLAv1aZ4H4GAvqSga+Ou3+DY4ysK8zmTkTiMGxVRfpbvpnS10MTvvmq2eV9
 YDPHw+t8XRN42GC1rhfHJAqQtunLiXSlR/eczqD5kDm+HzSGM/flPSB2XlMHIvLnZA4R
 YACGtu6+0DSIx8izbUhXeD83VL7TWLV8sR7JG4ODkBMkKcf8sxs3dD9qE4LhlggJmDDq
 igq/NJkuGH4RYJueaEUmByoUWmog+P/2XKwrV5RUma73Zijl6Y+PMqmP3ymAotmSWTJR
 OWng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798189473; x=1798794273;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6VKEIDP/QMuzhbZMV/6EBtptc2RC8f9ERkLAPMmeTmQ=;
 b=eSJ6jLl5P9ypRxSiEnQKuJW1iGrVK6OthX7jmrRh+iRiJ02niCBxFQNex/x/90EesB
 TTHCeMCNw3fLHvLKVhnbwGYZelK1OK7uHlVlsrfQC0zR5pItAknsnk9VBx4X3I7XK05n
 63DwtYnoK6MkP6dYjJl8qUB2ALe1/uRPaPYBHogNjSnyM47OOgyfDBN4SSxhC2eI12v/
 zY6+0mTVL0NZAGfKF9Q0QJUiiSgsnZPCD1yHQephY7LqLbT9zzG5Ng/K8TjcVYG2TvdI
 +cWwHa4P2fDb/urUnQBJSHHJwmCFJfvDHiTHF1ar9cudMdAh01bvrAu/66888m04ZtQe
 kBgg==
X-Gm-Message-State: AB4q+uE31fNHOnCdoRAqHsUdCwsnvqLcwHjvIf4B4pvv3XjEp56ovgf1
 3Wdk2nrffBK6uYHVsVqAYQmqsqJDfsS1IyOsj46awRRZzOXHCMCxqMZU
X-Gm-Gg: AZFdTZdEzYTE9LVuwmDwHQgL2Oycxe7nP698AQ0wfi/Qqxo2FBr26Q0wm4Sbi+17L7N
 EfYLByX1F4Hdyu0s4wkI+MSkZQUIJbzf/cF27ZiNCKovTkSx3rGmIibq5Oe1DYIbJrHOZ1DV87U
 m6ZlSom9cZ48I3/iz4ELDyoEjshN7x+tVeVcpVGi326vVwVN/q+lYGOZ/quOkNH9Fa+lH6JQAGP
 y9oMeBMRtKAY8v4DykaPDkCdYK/NpLlcZoPd/RUiLWtGjq2ZKD+PgQYm54Snew4Ijx/WlV7paBC
 XeqtwlrFIEX0MD2h+balZE63jbDeJUwPHf8TsaLceKrOlB+LPPfuXeqcUd3EHYWeVV4Fg8HbMVa
 EsxLfPJepSDF7mXwyHYbYTcgUEBWEVaso1kYYmVcb0I8ooJL/eVtfXFjymFSxy5JKFrBEBUtRxA
 qy8tdLkBoqR7XcNafhVRsb/TGYUm6uRy5FfEzgYgW+rCj9UQd7AZ9Ziy4jOLJTneiiAwz/7uDtW
 OVLy4GeDpzcBJ0reHvjmtjf5E2dtYD6UsdJ0xmhJyb70494cCqaMowztjiOExgT7+eS04Ic3/qX
 ySrDpHevm54ekyuhfgtFHBxVJY3Pm7a/C+T/FSuUyAuMm7k=
X-Received: by 2002:a17:903:22c1:b0:2ed:a96:8a03 with SMTP id
 d9443c01a7336-2f7723837a6mr106983755ad.55.1798189473366; 
 Fri, 25 Dec 2026 01:04:33 -0800 (PST)
Received: from [127.0.1.1] ([14.19.20.83]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7323c9782sm104877205ad.57.2026.12.25.01.04.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 01:04:32 -0800 (PST)
From: WX Chen <wxchen0913@gmail.com>
Date: Fri, 25 Dec 2026 17:04:15 +0800
Subject: [PATCH 1/4] tcg: move gvec min/max opcode lists to file scope
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-feat-vmin-vmax-gvec-v1-1-55a147ed3dd2@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798189459; l=6365;
 i=wxchen0913@gmail.com; s=20260725; h=from:subject:message-id;
 bh=8/Fg8ksoe9e2wkjI/DiB38u/zL5wVQsEC1ZgSw3k59M=;
 b=HLeX3Af5nnfNDlKJBYjztezBt4asyliRF2wGt+s7N2xnCLOzdEuci6rp7iz2HaxCU8dIHCyk3
 62pqjqZxR0bBf/4u+JeYEcNtnqxXErKBUaKg5qoL5p8sL7E3PxZbHHb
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

Move the opcode lists for vector-vector min/max operations to file
scope for reuse by the vector-scalar forms.

AI-used-for: code
Signed-off-by: WX Chen <wxchen0913@gmail.com>
---
 tcg/tcg-op-gvec.c | 44 ++++++++++++++++++++++++--------------------
 1 file changed, 24 insertions(+), 20 deletions(-)

diff --git a/tcg/tcg-op-gvec.c b/tcg/tcg-op-gvec.c
index 72abb0a08ecd32b40b7a9150a526ec7213fafee2..51f92d10074c2a58a4e97460e67a56d060ba4d09 100644
--- a/tcg/tcg-op-gvec.c
+++ b/tcg/tcg-op-gvec.c
@@ -2488,30 +2488,31 @@ void tcg_gen_gvec_ussub(unsigned vece, uint32_t dofs, uint32_t aofs,
                           tcg_env, bofs, oprsz, maxsz);
 }
 
+static const TCGOpcode vecop_list_smin[] = { INDEX_op_smin_vec, 0 };
+
 void tcg_gen_gvec_smin_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
                            TCGv_ptr abase, uint32_t aofs,
                            TCGv_ptr bbase, uint32_t bofs,
                            uint32_t oprsz, uint32_t maxsz)
 {
-    static const TCGOpcode vecop_list[] = { INDEX_op_smin_vec, 0 };
     static const GVecGen3 g[4] = {
         { .fniv = tcg_gen_smin_vec,
           .fno = gen_helper_gvec_smin8,
-          .opt_opc = vecop_list,
+          .opt_opc = vecop_list_smin,
           .vece = MO_8 },
         { .fniv = tcg_gen_smin_vec,
           .fno = gen_helper_gvec_smin16,
-          .opt_opc = vecop_list,
+          .opt_opc = vecop_list_smin,
           .vece = MO_16 },
         { .fni4 = tcg_gen_smin_i32,
           .fniv = tcg_gen_smin_vec,
           .fno = gen_helper_gvec_smin32,
-          .opt_opc = vecop_list,
+          .opt_opc = vecop_list_smin,
           .vece = MO_32 },
         { .fni8 = tcg_gen_smin_i64,
           .fniv = tcg_gen_smin_vec,
           .fno = gen_helper_gvec_smin64,
-          .opt_opc = vecop_list,
+          .opt_opc = vecop_list_smin,
           .vece = MO_64 }
     };
     tcg_debug_assert(vece <= MO_64);
@@ -2526,30 +2527,31 @@ void tcg_gen_gvec_smin(unsigned vece, uint32_t dofs, uint32_t aofs,
                           tcg_env, bofs, oprsz, maxsz);
 }
 
+static const TCGOpcode vecop_list_umin[] = { INDEX_op_umin_vec, 0 };
+
 void tcg_gen_gvec_umin_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
                            TCGv_ptr abase, uint32_t aofs,
                            TCGv_ptr bbase, uint32_t bofs,
                            uint32_t oprsz, uint32_t maxsz)
 {
-    static const TCGOpcode vecop_list[] = { INDEX_op_umin_vec, 0 };
     static const GVecGen3 g[4] = {
         { .fniv = tcg_gen_umin_vec,
           .fno = gen_helper_gvec_umin8,
-          .opt_opc = vecop_list,
+          .opt_opc = vecop_list_umin,
           .vece = MO_8 },
         { .fniv = tcg_gen_umin_vec,
           .fno = gen_helper_gvec_umin16,
-          .opt_opc = vecop_list,
+          .opt_opc = vecop_list_umin,
           .vece = MO_16 },
         { .fni4 = tcg_gen_umin_i32,
           .fniv = tcg_gen_umin_vec,
           .fno = gen_helper_gvec_umin32,
-          .opt_opc = vecop_list,
+          .opt_opc = vecop_list_umin,
           .vece = MO_32 },
         { .fni8 = tcg_gen_umin_i64,
           .fniv = tcg_gen_umin_vec,
           .fno = gen_helper_gvec_umin64,
-          .opt_opc = vecop_list,
+          .opt_opc = vecop_list_umin,
           .vece = MO_64 }
     };
     tcg_debug_assert(vece <= MO_64);
@@ -2564,30 +2566,31 @@ void tcg_gen_gvec_umin(unsigned vece, uint32_t dofs, uint32_t aofs,
                           tcg_env, bofs, oprsz, maxsz);
 }
 
+static const TCGOpcode vecop_list_smax[] = { INDEX_op_smax_vec, 0 };
+
 void tcg_gen_gvec_smax_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
                            TCGv_ptr abase, uint32_t aofs,
                            TCGv_ptr bbase, uint32_t bofs,
                            uint32_t oprsz, uint32_t maxsz)
 {
-    static const TCGOpcode vecop_list[] = { INDEX_op_smax_vec, 0 };
     static const GVecGen3 g[4] = {
         { .fniv = tcg_gen_smax_vec,
           .fno = gen_helper_gvec_smax8,
-          .opt_opc = vecop_list,
+          .opt_opc = vecop_list_smax,
           .vece = MO_8 },
         { .fniv = tcg_gen_smax_vec,
           .fno = gen_helper_gvec_smax16,
-          .opt_opc = vecop_list,
+          .opt_opc = vecop_list_smax,
           .vece = MO_16 },
         { .fni4 = tcg_gen_smax_i32,
           .fniv = tcg_gen_smax_vec,
           .fno = gen_helper_gvec_smax32,
-          .opt_opc = vecop_list,
+          .opt_opc = vecop_list_smax,
           .vece = MO_32 },
         { .fni8 = tcg_gen_smax_i64,
           .fniv = tcg_gen_smax_vec,
           .fno = gen_helper_gvec_smax64,
-          .opt_opc = vecop_list,
+          .opt_opc = vecop_list_smax,
           .vece = MO_64 }
     };
     tcg_debug_assert(vece <= MO_64);
@@ -2602,30 +2605,31 @@ void tcg_gen_gvec_smax(unsigned vece, uint32_t dofs, uint32_t aofs,
                           tcg_env, bofs, oprsz, maxsz);
 }
 
+static const TCGOpcode vecop_list_umax[] = { INDEX_op_umax_vec, 0 };
+
 void tcg_gen_gvec_umax_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
                            TCGv_ptr abase, uint32_t aofs,
                            TCGv_ptr bbase, uint32_t bofs,
                            uint32_t oprsz, uint32_t maxsz)
 {
-    static const TCGOpcode vecop_list[] = { INDEX_op_umax_vec, 0 };
     static const GVecGen3 g[4] = {
         { .fniv = tcg_gen_umax_vec,
           .fno = gen_helper_gvec_umax8,
-          .opt_opc = vecop_list,
+          .opt_opc = vecop_list_umax,
           .vece = MO_8 },
         { .fniv = tcg_gen_umax_vec,
           .fno = gen_helper_gvec_umax16,
-          .opt_opc = vecop_list,
+          .opt_opc = vecop_list_umax,
           .vece = MO_16 },
         { .fni4 = tcg_gen_umax_i32,
           .fniv = tcg_gen_umax_vec,
           .fno = gen_helper_gvec_umax32,
-          .opt_opc = vecop_list,
+          .opt_opc = vecop_list_umax,
           .vece = MO_32 },
         { .fni8 = tcg_gen_umax_i64,
           .fniv = tcg_gen_umax_vec,
           .fno = gen_helper_gvec_umax64,
-          .opt_opc = vecop_list,
+          .opt_opc = vecop_list_umax,
           .vece = MO_64 }
     };
     tcg_debug_assert(vece <= MO_64);

-- 
2.48.1


