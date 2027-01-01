Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF900606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 16:13:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aNfVBxvn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjfFq-0000lW-Fm; Fri, 01 Jan 2027 11:13:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjfFf-0000kE-My
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 11:13:12 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjfFd-0006LE-T9
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 11:13:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798819989;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Kl7bwnH+CdubShLdMXYRIi3kNvTMxQT9jfhsvJcxUfE=;
 b=aNfVBxvn4+EXD2vlzG9cqqpBxSIK3I/jljKLZWm35aPKLPGSK7fw/Ach1A1aCS4iloWRa3
 bm4dnbeGm2jqJneW1U74G4P7rL53Y+mty60/UFJE0WauVutG9XdhtIUR3BYMbqWWYvJKEn
 m/XfR64zxzveNdB5nmOfpD22cfEWls8=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-653-76tvb9_dPLydg84UahCfCw-1; Fri,
 1 Jan 2027 16:13:07 +0000
X-MC-Unique: 76tvb9_dPLydg84UahCfCw-1
X-Mimecast-MFC-AGG-ID: 76tvb9_dPLydg84UahCfCw_1798819986
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id E749F180054E; Fri,  1 Jan 2027 16:13:05 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 0A4DF300517F; Fri,  1 Jan 2027 16:13:04 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: qemu-devel@nongnu.org
Cc: richard.henderson@linaro.org
Subject: [PATCH 5/5] tcg/i386: implement ternlog_vec
Date: Fri,  1 Jan 2027 17:12:54 +0100
Message-ID: <20270101161254.2300884-6-pbonzini@redhat.com>
In-Reply-To: <20270101161254.2300884-1-pbonzini@redhat.com>
References: <20270101161254.2300884-1-pbonzini@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.129.124; envelope-from=pbonzini@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -38
X-Spam_score: -3.9
X-Spam_bar: ---
X-Spam_report: (-3.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.134,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

Lower the new ternlog_vec opcode to VPTERNLOGQ.  It is always possible
to remap the destination argument to the first source argument, if it
appears as the second or third argument, by reordering the bits in the
immediate.

There's probably a more efficient implementation than ternlog_remap()
to compute immediates for B,A,C and C,B,A cases, but I couldn't
think of one and the function's speed matters marginally since it
only runs during translation.

Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 tcg/x86_64/tcg-target-has.h |  2 +-
 tcg/x86_64/tcg-target.c.inc | 50 +++++++++++++++++++++++++++++--------
 2 files changed, 41 insertions(+), 11 deletions(-)

diff --git a/tcg/x86_64/tcg-target-has.h b/tcg/x86_64/tcg-target-has.h
index 7be210b6e97..7ef33aecc35 100644
--- a/tcg/x86_64/tcg-target-has.h
+++ b/tcg/x86_64/tcg-target-has.h
@@ -56,7 +56,7 @@
 #define TCG_TARGET_HAS_sat_vec          1
 #define TCG_TARGET_HAS_minmax_vec       1
 #define TCG_TARGET_HAS_bitsel_vec       have_avx512vl
-#define TCG_TARGET_HAS_ternlog_vec      0
+#define TCG_TARGET_HAS_ternlog_vec      have_avx512vl
 #define TCG_TARGET_HAS_cmpsel_vec       1
 #define TCG_TARGET_HAS_tst_vec          have_avx512bw
 
diff --git a/tcg/x86_64/tcg-target.c.inc b/tcg/x86_64/tcg-target.c.inc
index 3fca0693e2b..e2f528ce07f 100644
--- a/tcg/x86_64/tcg-target.c.inc
+++ b/tcg/x86_64/tcg-target.c.inc
@@ -3582,6 +3582,28 @@ static void tcg_out_cmpsel_vec(TCGContext *s, TCGType type, unsigned vece,
     }
 }
 
+/*
+ * Compute the immediate for IMM(FA(A,B,C), FB(A,B,C), FC(A,B,C)), where FA, FB
+ * and FC are VPTERNLOGQ immediates too.
+ */
+#define TERNLOG_A 0xF0
+#define TERNLOG_B 0xCC
+#define TERNLOG_C 0xAA
+
+static uint8_t ternlog_remap(uint8_t imm, uint8_t fa, uint8_t fb, uint8_t fc)
+{
+    uint8_t r = 0;
+    int idx;
+
+    for (idx = 0; idx < 8; idx++) {
+        int a = (fa >> idx) & 1;
+        int b = (fb >> idx) & 1;
+        int c = (fc >> idx) & 1;
+        r |= ((imm >> (a << 2 | b << 1 | c)) & 1) << idx;
+    }
+    return r;
+}
+
 static void tcg_out_vec_op(TCGContext *s, TCGOpcode opc,
                            unsigned vecl, unsigned vece,
                            const TCGArg args[TCG_MAX_OP_ARGS],
@@ -3876,20 +3898,27 @@ static void tcg_out_vec_op(TCGContext *s, TCGOpcode opc,
         goto gen_simd_imm8;
 
     case INDEX_op_bitsel_vec:
+        sub = (TERNLOG_A & TERNLOG_B) | ((TERNLOG_A ^ 0xFF) & TERNLOG_C);
+        goto gen_ternlog;
+
+    case INDEX_op_ternlog_vec:
+        sub = args[4];
+    gen_ternlog:
         insn = OPC_VPTERNLOGQ;
         a3 = args[3];
-        if (a0 == a1) {
-            a1 = a2;
-            a2 = a3;
-            sub = 0xca; /* A?B:C */
-        } else if (a0 == a2) {
-            a2 = a3;
-            sub = 0xe2; /* B?A:C */
+        /* The destination is also the first input of VPTERNLOG.  */
+        if (a0 == a2) {
+            sub = ternlog_remap(sub, TERNLOG_B, TERNLOG_A, TERNLOG_C);
+            tcg_out_vex_modrm_type(s, insn, a2, a1, a3, type);
+        } else if (a0 == a3) {
+            sub = ternlog_remap(sub, TERNLOG_C, TERNLOG_B, TERNLOG_A);
+            tcg_out_vex_modrm_type(s, insn, a3, a2, a1, type);
         } else {
-            tcg_out_mov(s, type, a0, a3);
-            sub = 0xb8; /* B?C:A */
+            tcg_out_mov(s, type, a0, a1);
+            tcg_out_vex_modrm_type(s, insn, a0, a2, a3, type);
         }
-        goto gen_simd_imm8;
+        tcg_out8(s, sub);
+        break;
 
     gen_simd_imm8:
         tcg_debug_assert(insn != OPC_UD2);
@@ -3974,6 +4003,7 @@ tcg_target_op_def(TCGOpcode op, TCGType type, unsigned flags)
         return C_O1_I3(x, 0, x, x);
 
     case INDEX_op_bitsel_vec:
+    case INDEX_op_ternlog_vec:
         return C_O1_I3(x, x, x, x);
     case INDEX_op_cmpsel_vec:
         return C_O1_I4(x, x, x, xO, x);
-- 
2.98.0


