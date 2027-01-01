Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFECB606A686
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 16:14:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dHV0PTUu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjfFx-0000nE-Qx; Fri, 01 Jan 2027 11:13:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjfFd-0000kC-I2
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 11:13:12 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjfFb-0005zT-G3
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 11:13:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798819986;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Md5HE9mnA8b8uYwr5BNmu7Qybxa4zj8gOehIl2dgi/c=;
 b=dHV0PTUuaG5B4F+Uqf+FzFqS16mTk0xNbiNGxUWe3H0EMnloQKUJ8xyhWrvC6wCF16fgkv
 A4maHVZib36QaeuGizy86kizUk/bequrzl50jKihp9jWRKu7pzoqp9QC/ZDP/08MuieVq7
 EKpECmxuFncZJ01C+mk8SQ+RJ6mO44k=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-648-z8ShB4XcO4mNj9udGqTjCw-1; Fri,
 1 Jan 2027 16:13:04 +0000
X-MC-Unique: z8ShB4XcO4mNj9udGqTjCw-1
X-Mimecast-MFC-AGG-ID: z8ShB4XcO4mNj9udGqTjCw_1798819983
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id E76F5195605A; Fri,  1 Jan 2027 16:13:02 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 04E68300517F; Fri,  1 Jan 2027 16:13:01 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: qemu-devel@nongnu.org
Cc: richard.henderson@linaro.org
Subject: [PATCH 3/5] target/ppc: use tcg_gen_gvec_ternlog for XXEVAL
Date: Fri,  1 Jan 2027 17:12:52 +0100
Message-ID: <20270101161254.2300884-4-pbonzini@redhat.com>
In-Reply-To: <20270101161254.2300884-1-pbonzini@redhat.com>
References: <20270101161254.2300884-1-pbonzini@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.133.124; envelope-from=pbonzini@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -5
X-Spam_score: -0.6
X-Spam_bar: /
X-Spam_report: (-0.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.134,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the existing implementation of XXEVAL with the new
tcg_gen_gvec_ternlog() function, which emits an optimal
sequence of Boolean operations.

AI-used-for: code
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 target/ppc/helper.h                 |   1 -
 target/ppc/int_helper.c             |  41 ------
 target/ppc/translate/vsx-impl.c.inc | 215 ++--------------------------
 3 files changed, 8 insertions(+), 249 deletions(-)

diff --git a/target/ppc/helper.h b/target/ppc/helper.h
index 80d6616bab4..a3d7590223f 100644
--- a/target/ppc/helper.h
+++ b/target/ppc/helper.h
@@ -554,7 +554,6 @@ DEF_HELPER_FLAGS_3(XXEXTRACTUW, TCG_CALL_NO_RWG, void, vsr, vsr, i32)
 DEF_HELPER_FLAGS_5(XXPERMX, TCG_CALL_NO_RWG, void, vsr, vsr, vsr, vsr, tl)
 DEF_HELPER_FLAGS_3(XXINSERTW, TCG_CALL_NO_RWG, void, vsr, vsr, i32)
 DEF_HELPER_FLAGS_2(XVXSIGSP, TCG_CALL_NO_RWG, void, vsr, vsr)
-DEF_HELPER_FLAGS_5(XXEVAL, TCG_CALL_NO_RWG, void, vsr, vsr, vsr, vsr, i32)
 DEF_HELPER_FLAGS_5(XXBLENDVB, TCG_CALL_NO_RWG, void, vsr, vsr, vsr, vsr, i32)
 DEF_HELPER_FLAGS_5(XXBLENDVH, TCG_CALL_NO_RWG, void, vsr, vsr, vsr, vsr, i32)
 DEF_HELPER_FLAGS_5(XXBLENDVW, TCG_CALL_NO_RWG, void, vsr, vsr, vsr, vsr, i32)
diff --git a/target/ppc/int_helper.c b/target/ppc/int_helper.c
index 7d01be9d5fb..855225424ae 100644
--- a/target/ppc/int_helper.c
+++ b/target/ppc/int_helper.c
@@ -1839,47 +1839,6 @@ void HELPER(XXINSERTW)(ppc_vsr_t *xt, ppc_vsr_t *xb, uint32_t index)
     *xt = t;
 }
 
-void HELPER(XXEVAL)(ppc_avr_t *t, ppc_avr_t *a, ppc_avr_t *b, ppc_avr_t *c,
-                   uint32_t desc)
-{
-    /*
-     * Instead of processing imm bit-by-bit, we'll skip the computation of
-     * conjunctions whose corresponding bit is unset.
-     */
-    int bit, imm = simd_data(desc);
-    Int128 conj, disj = int128_zero();
-
-    /* Iterate over set bits from the least to the most significant bit */
-    while (imm) {
-        /*
-         * Get the next bit to be processed with ctz64. Invert the result of
-         * ctz64 to match the indexing used by PowerISA.
-         */
-        bit = 7 - ctzl(imm);
-        if (bit & 0x4) {
-            conj = a->s128;
-        } else {
-            conj = int128_not(a->s128);
-        }
-        if (bit & 0x2) {
-            conj = int128_and(conj, b->s128);
-        } else {
-            conj = int128_and(conj, int128_not(b->s128));
-        }
-        if (bit & 0x1) {
-            conj = int128_and(conj, c->s128);
-        } else {
-            conj = int128_and(conj, int128_not(c->s128));
-        }
-        disj = int128_or(disj, conj);
-
-        /* Unset the least significant bit that is set */
-        imm &= imm - 1;
-    }
-
-    t->s128 = disj;
-}
-
 #define XXBLEND(name, sz) \
 void glue(HELPER(XXBLENDV), name)(ppc_avr_t *t, ppc_avr_t *a, ppc_avr_t *b, \
                                  ppc_avr_t *c, uint32_t desc)               \
diff --git a/target/ppc/translate/vsx-impl.c.inc b/target/ppc/translate/vsx-impl.c.inc
index 95003be99b2..6641a1e0e7a 100644
--- a/target/ppc/translate/vsx-impl.c.inc
+++ b/target/ppc/translate/vsx-impl.c.inc
@@ -2390,218 +2390,19 @@ TRANS_FLAGS2(ISA310, STXVRHX, do_lstrm, DEF_MEMOP(MO_UW), true)
 TRANS_FLAGS2(ISA310, STXVRWX, do_lstrm, DEF_MEMOP(MO_UL), true)
 TRANS_FLAGS2(ISA310, STXVRDX, do_lstrm, DEF_MEMOP(MO_UQ), true)
 
-static void gen_xxeval_i64(TCGv_i64 t, TCGv_i64 a, TCGv_i64 b, TCGv_i64 c,
-                           int64_t imm)
-{
-    /*
-     * Instead of processing imm bit-by-bit, we'll skip the computation of
-     * conjunctions whose corresponding bit is unset.
-     */
-    int bit;
-    TCGv_i64 conj, disj;
-
-    conj = tcg_temp_new_i64();
-    disj = tcg_temp_new_i64();
-    tcg_gen_movi_i64(disj, 0);
-
-    /* Iterate over set bits from the least to the most significant bit */
-    while (imm) {
-        /*
-         * Get the next bit to be processed with ctz64. Invert the result of
-         * ctz64 to match the indexing used by PowerISA.
-         */
-        bit = 7 - ctz64(imm);
-        if (bit & 0x4) {
-            tcg_gen_mov_i64(conj, a);
-        } else {
-            tcg_gen_not_i64(conj, a);
-        }
-        if (bit & 0x2) {
-            tcg_gen_and_i64(conj, conj, b);
-        } else {
-            tcg_gen_andc_i64(conj, conj, b);
-        }
-        if (bit & 0x1) {
-            tcg_gen_and_i64(conj, conj, c);
-        } else {
-            tcg_gen_andc_i64(conj, conj, c);
-        }
-        tcg_gen_or_i64(disj, disj, conj);
-
-        /* Unset the least significant bit that is set */
-        imm &= imm - 1;
-    }
-
-    tcg_gen_mov_i64(t, disj);
-}
-
-static void gen_xxeval_vec(unsigned vece, TCGv_vec t, TCGv_vec a, TCGv_vec b,
-                           TCGv_vec c, int64_t imm)
-{
-    /*
-     * Instead of processing imm bit-by-bit, we'll skip the computation of
-     * conjunctions whose corresponding bit is unset.
-     */
-    int bit;
-    TCGv_vec disj, conj;
-
-    conj = tcg_temp_new_vec_matching(t);
-    disj = tcg_temp_new_vec_matching(t);
-    tcg_gen_dupi_vec(vece, disj, 0);
-
-    /* Iterate over set bits from the least to the most significant bit */
-    while (imm) {
-        /*
-         * Get the next bit to be processed with ctz64. Invert the result of
-         * ctz64 to match the indexing used by PowerISA.
-         */
-        bit = 7 - ctz64(imm);
-        if (bit & 0x4) {
-            tcg_gen_mov_vec(conj, a);
-        } else {
-            tcg_gen_not_vec(vece, conj, a);
-        }
-        if (bit & 0x2) {
-            tcg_gen_and_vec(vece, conj, conj, b);
-        } else {
-            tcg_gen_andc_vec(vece, conj, conj, b);
-        }
-        if (bit & 0x1) {
-            tcg_gen_and_vec(vece, conj, conj, c);
-        } else {
-            tcg_gen_andc_vec(vece, conj, conj, c);
-        }
-        tcg_gen_or_vec(vece, disj, disj, conj);
-
-        /* Unset the least significant bit that is set */
-        imm &= imm - 1;
-    }
-
-    tcg_gen_mov_vec(t, disj);
-}
-
 static bool trans_XXEVAL(DisasContext *ctx, arg_8RR_XX4_imm *a)
 {
-    static const TCGOpcode vecop_list[] = {
-        INDEX_op_andc_vec, 0
-    };
-    static const GVecGen4i op = {
-        .fniv = gen_xxeval_vec,
-        .fno = gen_helper_XXEVAL,
-        .fni8 = gen_xxeval_i64,
-        .opt_opc = vecop_list,
-        .vece = MO_64
-    };
-    int xt = vsr_full_offset(a->xt), xa = vsr_full_offset(a->xa),
-        xb = vsr_full_offset(a->xb), xc = vsr_full_offset(a->xc);
-
     REQUIRE_INSNS_FLAGS2(ctx, ISA310);
     REQUIRE_VSX(ctx);
 
-    /* Equivalent functions that can be implemented with a single gen_gvec */
-    switch (a->imm) {
-    case 0b00000000: /* false */
-        set_cpu_vsr(a->xt, tcg_constant_i64(0), true);
-        set_cpu_vsr(a->xt, tcg_constant_i64(0), false);
-        break;
-    case 0b00000011: /* and(B,A) */
-        tcg_gen_gvec_and(MO_64, xt, xb, xa, 16, 16);
-        break;
-    case 0b00000101: /* and(C,A) */
-        tcg_gen_gvec_and(MO_64, xt, xc, xa, 16, 16);
-        break;
-    case 0b00001111: /* A */
-        tcg_gen_gvec_mov(MO_64, xt, xa, 16, 16);
-        break;
-    case 0b00010001: /* and(C,B) */
-        tcg_gen_gvec_and(MO_64, xt, xc, xb, 16, 16);
-        break;
-    case 0b00011011: /* C?B:A */
-        tcg_gen_gvec_bitsel(MO_64, xt, xc, xb, xa, 16, 16);
-        break;
-    case 0b00011101: /* B?C:A */
-        tcg_gen_gvec_bitsel(MO_64, xt, xb, xc, xa, 16, 16);
-        break;
-    case 0b00100111: /* C?A:B */
-        tcg_gen_gvec_bitsel(MO_64, xt, xc, xa, xb, 16, 16);
-        break;
-    case 0b00110011: /* B */
-        tcg_gen_gvec_mov(MO_64, xt, xb, 16, 16);
-        break;
-    case 0b00110101: /* A?C:B */
-        tcg_gen_gvec_bitsel(MO_64, xt, xa, xc, xb, 16, 16);
-        break;
-    case 0b00111100: /* xor(B,A) */
-        tcg_gen_gvec_xor(MO_64, xt, xb, xa, 16, 16);
-        break;
-    case 0b00111111: /* or(B,A) */
-        tcg_gen_gvec_or(MO_64, xt, xb, xa, 16, 16);
-        break;
-    case 0b01000111: /* B?A:C */
-        tcg_gen_gvec_bitsel(MO_64, xt, xb, xa, xc, 16, 16);
-        break;
-    case 0b01010011: /* A?B:C */
-        tcg_gen_gvec_bitsel(MO_64, xt, xa, xb, xc, 16, 16);
-        break;
-    case 0b01010101: /* C */
-        tcg_gen_gvec_mov(MO_64, xt, xc, 16, 16);
-        break;
-    case 0b01011010: /* xor(C,A) */
-        tcg_gen_gvec_xor(MO_64, xt, xc, xa, 16, 16);
-        break;
-    case 0b01011111: /* or(C,A) */
-        tcg_gen_gvec_or(MO_64, xt, xc, xa, 16, 16);
-        break;
-    case 0b01100110: /* xor(C,B) */
-        tcg_gen_gvec_xor(MO_64, xt, xc, xb, 16, 16);
-        break;
-    case 0b01110111: /* or(C,B) */
-        tcg_gen_gvec_or(MO_64, xt, xc, xb, 16, 16);
-        break;
-    case 0b10001000: /* nor(C,B) */
-        tcg_gen_gvec_nor(MO_64, xt, xc, xb, 16, 16);
-        break;
-    case 0b10011001: /* eqv(C,B) */
-        tcg_gen_gvec_eqv(MO_64, xt, xc, xb, 16, 16);
-        break;
-    case 0b10100000: /* nor(C,A) */
-        tcg_gen_gvec_nor(MO_64, xt, xc, xa, 16, 16);
-        break;
-    case 0b10100101: /* eqv(C,A) */
-        tcg_gen_gvec_eqv(MO_64, xt, xc, xa, 16, 16);
-        break;
-    case 0b10101010: /* not(C) */
-        tcg_gen_gvec_not(MO_64, xt, xc, 16, 16);
-        break;
-    case 0b11000000: /* nor(B,A) */
-        tcg_gen_gvec_nor(MO_64, xt,  xb, xa, 16, 16);
-        break;
-    case 0b11000011: /* eqv(B,A) */
-        tcg_gen_gvec_eqv(MO_64, xt,  xb, xa, 16, 16);
-        break;
-    case 0b11001100: /* not(B) */
-        tcg_gen_gvec_not(MO_64, xt, xb, 16, 16);
-        break;
-    case 0b11101110: /* nand(C,B) */
-        tcg_gen_gvec_nand(MO_64, xt, xc, xb, 16, 16);
-        break;
-    case 0b11110000: /* not(A) */
-        tcg_gen_gvec_not(MO_64, xt, xa, 16, 16);
-        break;
-    case 0b11111010: /* nand(C,A) */
-        tcg_gen_gvec_nand(MO_64, xt, xc, xa, 16, 16);
-        break;
-    case 0b11111100: /* nand(B,A) */
-        tcg_gen_gvec_nand(MO_64, xt, xb, xa, 16, 16);
-        break;
-    case 0b11111111: /* true */
-        set_cpu_vsr(a->xt, tcg_constant_i64(-1), true);
-        set_cpu_vsr(a->xt, tcg_constant_i64(-1), false);
-        break;
-    default:
-        /* Fallback to compute all conjunctions/disjunctions */
-        tcg_gen_gvec_4i(xt, xa, xb, xc, 16, 16, a->imm, &op);
-    }
+    /*
+     * PowerISA numbers the bits of IMM from the most significant one, with
+     * index 0 for A = B = C = 0.  tcg_gen_gvec_ternlog's immediate has the
+     * opposite order.
+     */
+    tcg_gen_gvec_ternlog(vsr_full_offset(a->xt), vsr_full_offset(a->xa),
+                         vsr_full_offset(a->xb), vsr_full_offset(a->xc),
+                         16, 16, revbit8(a->imm));
 
     return true;
 }
-- 
2.98.0



