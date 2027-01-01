Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFC00606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 20:56:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RHeTCRGW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjjey-0007mb-PT; Fri, 01 Jan 2027 15:55:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjjeq-0007jI-3m
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:55:29 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjjen-0001e1-PS
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:55:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798836925;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=RM4RtEyUTcby6r21w7X0Z94sUPb3SDZW1tjQ2YyDXhY=;
 b=RHeTCRGWzZTmKCQ2hmU0Q/cx5P9BAePEgbrukDfItlKp6slugkV4g7CIt1WO2O5hRdW51b
 GU7OujGHNxraRdd53Z20gvr3BUmZO9IuQB+4u1FTc714KYaLmhuX0kYlceOuyofrU2uucb
 /y1dOLFEwefPtvYbiywCEw6+f7NZXX4=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-631-GJdYuKVrPSy5nruiqsPVgQ-1; Fri,
 1 Jan 2027 20:55:22 +0000
X-MC-Unique: GJdYuKVrPSy5nruiqsPVgQ-1
X-Mimecast-MFC-AGG-ID: GJdYuKVrPSy5nruiqsPVgQ_1798836922
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 094FF195608A
 for <qemu-devel@nongnu.org>; Fri,  1 Jan 2027 20:55:22 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 544E51956088
 for <qemu-devel@nongnu.org>; Fri,  1 Jan 2027 20:55:21 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: qemu-devel@nongnu.org
Subject: [PULL 04/29] target/i386/tcg: move operand extensions to decoding
Date: Fri,  1 Jan 2027 21:54:48 +0100
Message-ID: <20270101205514.2322866-5-pbonzini@redhat.com>
In-Reply-To: <20270101205514.2322866-1-pbonzini@redhat.com>
References: <20270101205514.2322866-1-pbonzini@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.129.124; envelope-from=pbonzini@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -5
X-Spam_score: -0.6
X-Spam_bar: /
X-Spam_report: (-0.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.134,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

This was recently enabled in the decoder.  For IMUL3 it removes the
special case where 2op is used for T1 instead of T0, for everything else
it is a cleanup and a minor optimization.

Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 target/i386/tcg/decode-new.c.inc | 44 +++++++++++++-------------------
 target/i386/tcg/emit.c.inc       | 32 ++++-------------------
 2 files changed, 23 insertions(+), 53 deletions(-)

diff --git a/target/i386/tcg/decode-new.c.inc b/target/i386/tcg/decode-new.c.inc
index a10641995e0..2273312f1f1 100644
--- a/target/i386/tcg/decode-new.c.inc
+++ b/target/i386/tcg/decode-new.c.inc
@@ -934,15 +934,15 @@ static const X86OpEntry opcodes_0F38_F0toFF[16][4] = {
         {},
     },
     [5] = {
-        X86_OP_ENTRY3(BZHI, G,y, E,y, B,y, vex13 cpuid(BMI1)),
+        X86_OP_ENTRY3(BZHI, G,y, E,y, B,b, vex13 zextT1 cpuid(BMI1)),
         {},
         X86_OP_ENTRY3(PEXT, G,y, B,y, E,y, vex13 zextT0 chk(nf0) cpuid(BMI2)),
         X86_OP_ENTRY3(PDEP, G,y, B,y, E,y, vex13 zextT0 chk(nf0) cpuid(BMI2)),
     },
     [6] = {
         {},
-        X86_OP_ENTRY2(ADCX, G,y, E,y, cpuid(ADX)),
-        X86_OP_ENTRY2(ADOX, G,y, E,y, cpuid(ADX)),
+        X86_OP_ENTRY2(ADCX, G,y, E,y, zextT0 zextT1 cpuid(ADX)),
+        X86_OP_ENTRY2(ADOX, G,y, E,y, zextT0 zextT1 cpuid(ADX)),
         X86_OP_ENTRY3(MULX, /* B,y, */ G,y, E,y, 2,y, vex13 chk(nf0) cpuid(BMI2)),
     },
     [7] = {
@@ -1519,11 +1519,7 @@ static const X86OpEntry opcodes_0F[256] = {
     [0xac] = X86_OP_ENTRY4(SHRD,   E,v, 2op,v, G,v),
     [0xad] = X86_OP_ENTRY3(SHRD,   E,v, 2op,v, G,v),
     [0xae] = X86_OP_GROUP0(group15),
-    /*
-     * It's slightly more efficient to put Ev operand in T0 and allow gen_IMUL3
-     * to assume sextT0.  Multiplication is commutative anyway.
-     */
-    [0xaf] = X86_OP_ENTRY3(IMUL3,  G,v, E,v, 2op,v, sextT0),
+    [0xaf] = X86_OP_ENTRY2(IMUL3,  G,v, E,v, sextT0 sextT1),
 
     [0xb8] = X86_OP_GROUP0(0FB8),
     /* decoded as modrm, which is visible as a difference between page fault and #UD */
@@ -1649,8 +1645,8 @@ static void decode_group3(DisasContext *s, CPUX86State *env, X86OpEntry *entry,
         [0x01] = X86_OP_ENTRYrr(TEST, E,b, I,b, evex_apx_cmp p_00),
         [0x02] = X86_OP_ENTRYwr(NOT,  B,b, E,b, evex_apx p_00 chk(nf0) lock),
         [0x03] = X86_OP_ENTRYwr(NEG,  B,b, E,b, evex_apx p_00 lock),
-        [0x04] = X86_OP_ENTRYrr(MUL,  E,b, 0,b, evex_apx p_00 zextT0),
-        [0x05] = X86_OP_ENTRYrr(IMUL, E,b, 0,b, evex_apx p_00 sextT0),
+        [0x04] = X86_OP_ENTRYrr(MUL,  E,b, 0,b, evex_apx p_00 zextT0 zextT1),
+        [0x05] = X86_OP_ENTRYrr(IMUL, E,b, 0,b, evex_apx p_00 sextT0 sextT1),
         [0x06] = X86_OP_ENTRYr(DIV,   E,b,      evex_apx p_00),
         [0x07] = X86_OP_ENTRYr(IDIV,  E,b,      evex_apx p_00),
 
@@ -1659,8 +1655,8 @@ static void decode_group3(DisasContext *s, CPUX86State *env, X86OpEntry *entry,
         [0x09] = X86_OP_ENTRYrr(TEST, E,v, I,z, evex_apx_cmp p_00_66),
         [0x0a] = X86_OP_ENTRYwr(NOT,  B,v, E,v, evex_apx p_00_66 chk(nf0) lock),
         [0x0b] = X86_OP_ENTRYwr(NEG,  B,v, E,v, evex_apx p_00_66 lock),
-        [0x0c] = X86_OP_ENTRYrr(MUL,  E,v, 0,v, evex_apx p_00_66 zextT0),
-        [0x0d] = X86_OP_ENTRYrr(IMUL, E,v, 0,v, evex_apx p_00_66 sextT0),
+        [0x0c] = X86_OP_ENTRYrr(MUL,  E,v, 0,v, evex_apx p_00_66 zextT0 zextT1),
+        [0x0d] = X86_OP_ENTRYrr(IMUL, E,v, 0,v, evex_apx p_00_66 sextT0 sextT1),
         [0x0e] = X86_OP_ENTRYr(DIV,   E,v,      evex_apx p_00_66),
         [0x0f] = X86_OP_ENTRYr(IDIV,  E,v,      evex_apx p_00_66),
     };
@@ -1920,10 +1916,10 @@ static const X86OpEntry opcodes_root[256] = {
     [0x69] = X86_OP_ENTRY3(IMUL3, G,v, E,v, I,z, sextT0),
     [0x6A] = X86_OP_ENTRYr(PUSH, I,b),
     [0x6B] = X86_OP_ENTRY3(IMUL3, G,v, E,v, I,b, sextT0),
-    [0x6C] = X86_OP_ENTRYr(INS, 2,w), /* DX */
-    [0x6D] = X86_OP_ENTRYr(INS, 2,w), /* DX */
-    [0x6E] = X86_OP_ENTRYr(OUTS, 2,w), /* DX */
-    [0x6F] = X86_OP_ENTRYr(OUTS, 2,w), /* DX */
+    [0x6C] = X86_OP_ENTRYr(INS, 2,w,             zextT0), /* DX */
+    [0x6D] = X86_OP_ENTRYr(INS, 2,w,             zextT0), /* DX */
+    [0x6E] = X86_OP_ENTRYr(OUTS, 2,w,            zextT0), /* DX */
+    [0x6F] = X86_OP_ENTRYr(OUTS, 2,w,            zextT0), /* DX */
 
     [0x78] = X86_OP_ENTRYr(Jcc, J,b),
     [0x79] = X86_OP_ENTRYr(Jcc, J,b),
@@ -1998,10 +1994,10 @@ static const X86OpEntry opcodes_root[256] = {
     [0xE9] = X86_OP_ENTRYr(JMP,    J,z_f64),
     [0xEA] = X86_OP_ENTRYrr(JMPF,  I_unsigned,p, I_unsigned,w, chk(i64)),
     [0xEB] = X86_OP_ENTRYr(JMP,    J,b),
-    [0xEC] = X86_OP_ENTRYwr(IN,    0,b, 2,w), /* AL, DX */
-    [0xED] = X86_OP_ENTRYwr(IN,    0,z, 2,w), /* AX/EAX, DX */
-    [0xEE] = X86_OP_ENTRYrr(OUT,   0,b, 2,w), /* DX, AL */
-    [0xEF] = X86_OP_ENTRYrr(OUT,   0,z, 2,w), /* DX, AX/EAX */
+    [0xEC] = X86_OP_ENTRYwr(IN,    0,b, 2,w,  zextT0), /* AL, DX */
+    [0xED] = X86_OP_ENTRYwr(IN,    0,z, 2,w,  zextT0), /* AX/EAX, DX */
+    [0xEE] = X86_OP_ENTRYrr(OUT,   0,b, 2,w,  zextT1), /* DX, AL */
+    [0xEF] = X86_OP_ENTRYrr(OUT,   0,z, 2,w,  zextT1), /* DX, AX/EAX */
 
     [0xF8] = X86_OP_ENTRY0(CLC),
     [0xF9] = X86_OP_ENTRY0(STC),
@@ -2222,7 +2218,7 @@ static const X86OpEntry opcodes_EVEX_map4[256] = {
 
     [0x60] = X86_OP_GROUPwr(EVEX4_MOVBE,  G,v, E,v,     evex_apx cpuid(MOVBE) chk(nf0) p_00_66),
     [0x61] = X86_OP_GROUPwr(EVEX4_MOVBE,  E,v, G,v,     evex_apx cpuid(MOVBE) chk(nf0) p_00_66),
-    [0x66] = X86_OP_GROUP3(EVEX4_66, B,y, G,y, E,y,     evex_apx cpuid(ADX) chk(nf0) p_66_f3),
+    [0x66] = X86_OP_GROUP3(EVEX4_66, B,y, G,y, E,y,     evex_apx zextT0 zextT1 cpuid(ADX) chk(nf0) p_66_f3),
     [0x69] = X86_OP_ENTRY3(IMUL3, G,v, E,v, I,z,        evex_apx_zu sextT0 p_00_66),
     [0x6B] = X86_OP_ENTRY3(IMUL3, G,v, E,v, I,b,        evex_apx_zu sextT0 p_00_66),
 
@@ -2238,11 +2234,7 @@ static const X86OpEntry opcodes_EVEX_map4[256] = {
     [0xA5] = X86_OP_ENTRY3(SHLD,     B,v, E,v, G,v,     evex_apx p_00_66),
     [0xAC] = X86_OP_ENTRY4(SHRD,     B,v, E,v, G,v,     evex_apx p_00_66),
     [0xAD] = X86_OP_ENTRY3(SHRD,     B,v, E,v, G,v,     evex_apx p_00_66),
-    /*
-     * Note that unlike the non-APX version this cannot place the Ev
-     * operand in T0, because Bv rewrites op1 to OP_TYPE_2op if NDD=0.
-     */
-    [0xAF] = X86_OP_ENTRY3(IMUL3,    B,v, G,v, E,v,     evex_apx sextT0 p_00_66),
+    [0xAF] = X86_OP_ENTRY3(IMUL3,    B,v, G,v, E,v,     evex_apx sextT0 sextT1 p_00_66),
 
     [0xC0] = X86_OP_GROUP3(group2,   B,b, E,b, I,b,     evex_apx p_00),
     [0xC1] = X86_OP_GROUP3(group2,   B,v, E,v, I,b,     evex_apx p_00_66),
diff --git a/target/i386/tcg/emit.c.inc b/target/i386/tcg/emit.c.inc
index 0473f9180ef..a48c5e0d741 100644
--- a/target/i386/tcg/emit.c.inc
+++ b/target/i386/tcg/emit.c.inc
@@ -1243,8 +1243,6 @@ static void gen_ADCOX(DisasContext *s, X86DecodedInsn *decode, int cc_op)
     case MO_32:
 #ifdef TARGET_X86_64
         /* If TL is 64-bit just do everything in 64-bit arithmetic.  */
-        tcg_gen_ext32u_tl(s->T0, s->T0);
-        tcg_gen_ext32u_tl(s->T1, s->T1);
         tcg_gen_add_i64(s->T0, s->T0, s->T1);
         tcg_gen_add_i64(s->T0, s->T0, carry_in);
         tcg_gen_shri_i64(*carry_out, s->T0, 32);
@@ -1557,8 +1555,7 @@ static void gen_BZHI(DisasContext *s, X86DecodedInsn *decode)
     TCGv zero = tcg_constant_tl(0);
     TCGv mone = tcg_constant_tl(-1);
 
-    tcg_gen_ext8u_tl(s->T1, s->T1);
-
+    /* T1 already zero-extended */
     tcg_gen_shl_tl(s->A0, mone, s->T1);
     tcg_gen_movcond_tl(TCG_COND_LEU, s->A0, s->T1, bound, s->A0, zero);
     tcg_gen_andc_tl(s->T0, s->T0, s->A0);
@@ -2264,10 +2261,9 @@ static void gen_IMUL3(DisasContext *s, X86DecodedInsn *decode)
     MemOp ot = decode->op[0].ot;
     TCGv cc_src_rhs;
 
+    /* T0 and T1 are already sign-extended.  */
     switch (ot) {
     case MO_16:
-        /* s->T0 already sign-extended */
-        tcg_gen_ext16s_tl(s->T1, s->T1);
         tcg_gen_mul_tl(s->T0, s->T0, s->T1);
         /* Compare the full result to the extension of the truncated result.  */
         tcg_gen_ext16s_tl(s->T1, s->T0);
@@ -2276,11 +2272,7 @@ static void gen_IMUL3(DisasContext *s, X86DecodedInsn *decode)
 
     case MO_32:
 #ifdef TARGET_X86_64
-        /*
-         * This produces fewer TCG ops, and better code if flags are needed.
-         * s->T0 is already sign-extended.
-         */
-        tcg_gen_ext32s_tl(s->T1, s->T1);
+        /* This produces fewer TCG ops, and better code if flags are needed.  */
         tcg_gen_mul_tl(s->T0, s->T0, s->T1);
         /* Compare the full result to the extension of the truncated result.  */
         tcg_gen_ext32s_tl(s->T1, s->T0);
@@ -2308,10 +2300,9 @@ static void gen_IMUL(DisasContext *s, X86DecodedInsn *decode)
     MemOp ot = decode->op[1].ot;
     TCGv cc_src_rhs;
 
+    /* T0 and T1 already sign-extended */
     switch (ot) {
     case MO_8:
-        /* s->T0 already sign-extended */
-        tcg_gen_ext8s_tl(s->T1, s->T1);
         tcg_gen_mul_tl(s->T0, s->T0, s->T1);
         gen_op_mov_reg_v(s, MO_16, R_EAX, s->T0);
         /* Compare the full result to the extension of the truncated result.  */
@@ -2320,8 +2311,6 @@ static void gen_IMUL(DisasContext *s, X86DecodedInsn *decode)
         break;
 
     case MO_16:
-        /* s->T0 already sign-extended */
-        tcg_gen_ext16s_tl(s->T1, s->T1);
         tcg_gen_mul_tl(s->T0, s->T0, s->T1);
         gen_op_mov_reg_v(s, MO_16, R_EAX, s->T0);
         tcg_gen_shri_tl(s->T1, s->T0, 16);
@@ -2333,8 +2322,6 @@ static void gen_IMUL(DisasContext *s, X86DecodedInsn *decode)
 
     case MO_32:
 #ifdef TARGET_X86_64
-        /* s->T0 already sign-extended */
-        tcg_gen_ext32s_tl(s->T1, s->T1);
         tcg_gen_mul_tl(s->T0, s->T0, s->T1);
         tcg_gen_ext32u_tl(cpu_regs[R_EAX], s->T0);
         tcg_gen_shri_tl(cpu_regs[R_EDX], s->T0, 32);
@@ -2367,7 +2354,6 @@ static void gen_IN(DisasContext *s, X86DecodedInsn *decode)
     TCGv_i32 port = tcg_temp_new_i32();
 
     tcg_gen_trunc_tl_i32(port, s->T0);
-    tcg_gen_ext16u_i32(port, port);
     if (!gen_check_io(s, ot, port, SVM_IOIO_TYPE_MASK)) {
         return;
     }
@@ -2397,7 +2383,6 @@ static void gen_INS(DisasContext *s, X86DecodedInsn *decode)
     TCGv_i32 port = tcg_temp_new_i32();
 
     tcg_gen_trunc_tl_i32(port, s->T0);
-    tcg_gen_ext16u_i32(port, port);
     if (!gen_check_io(s, ot, port,
                       SVM_IOIO_TYPE_MASK | SVM_IOIO_STR_MASK)) {
         return;
@@ -2816,10 +2801,9 @@ static void gen_MUL(DisasContext *s, X86DecodedInsn *decode)
 {
     MemOp ot = decode->op[1].ot;
 
+    /* T0 and T1 already zero-extended */
     switch (ot) {
     case MO_8:
-        /* s->T0 already zero-extended */
-        tcg_gen_ext8u_tl(s->T1, s->T1);
         tcg_gen_mul_tl(s->T0, s->T0, s->T1);
         gen_op_mov_reg_v(s, MO_16, R_EAX, s->T0);
         tcg_gen_andi_tl(s->T1, s->T0, 0xff00);
@@ -2828,8 +2812,6 @@ static void gen_MUL(DisasContext *s, X86DecodedInsn *decode)
         break;
 
     case MO_16:
-        /* s->T0 already zero-extended */
-        tcg_gen_ext16u_tl(s->T1, s->T1);
         tcg_gen_mul_tl(s->T0, s->T0, s->T1);
         gen_op_mov_reg_v(s, MO_16, R_EAX, s->T0);
         tcg_gen_shri_tl(s->T1, s->T0, 16);
@@ -2840,8 +2822,6 @@ static void gen_MUL(DisasContext *s, X86DecodedInsn *decode)
 
     case MO_32:
 #ifdef TARGET_X86_64
-        /* s->T0 already zero-extended */
-        tcg_gen_ext32u_tl(s->T1, s->T1);
         tcg_gen_mul_tl(s->T0, s->T0, s->T1);
         tcg_gen_ext32u_tl(cpu_regs[R_EAX], s->T0);
         tcg_gen_shri_tl(cpu_regs[R_EDX], s->T0, 32);
@@ -2953,7 +2933,6 @@ static void gen_OUT(DisasContext *s, X86DecodedInsn *decode)
     TCGv_i32 value = tcg_temp_new_i32();
 
     tcg_gen_trunc_tl_i32(port, s->T1);
-    tcg_gen_ext16u_i32(port, port);
     if (!gen_check_io(s, ot, port, 0)) {
         return;
     }
@@ -2969,7 +2948,6 @@ static void gen_OUTS(DisasContext *s, X86DecodedInsn *decode)
     TCGv_i32 port = tcg_temp_new_i32();
 
     tcg_gen_trunc_tl_i32(port, s->T0);
-    tcg_gen_ext16u_i32(port, port);
     if (!gen_check_io(s, ot, port, SVM_IOIO_STR_MASK)) {
         return;
     }
-- 
2.98.0



