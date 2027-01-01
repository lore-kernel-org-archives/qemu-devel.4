Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8892606A684
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 20:56:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=P6VsLt4O
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjjf1-0007nW-W2; Fri, 01 Jan 2027 15:55:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjjes-0007kH-RI
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:55:31 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjjeq-0002Ie-QQ
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:55:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798836928;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=80wpD/WHeN/fbRZzGtKAKQGdU0wyZYARywF6aZHv6WM=;
 b=P6VsLt4O3k3WL5z3qY/2QAdEsCY73MCypktpuP/tj6lNLduxc3BZUUhjABVASq/b82EPsi
 sADpWm3LzLgicMrELtFn8AdMG8WxJtyAG57W0Ds+ST1683V2j3WvxwXgvQPreUc+GMz4Wh
 3TJY174l6EMhwaJVFcrlW8At6NFITQY=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-554-ZmDfg2NMMHuV7BTPZUbBdA-1; Fri,
 1 Jan 2027 20:55:24 +0000
X-MC-Unique: ZmDfg2NMMHuV7BTPZUbBdA-1
X-Mimecast-MFC-AGG-ID: ZmDfg2NMMHuV7BTPZUbBdA_1798836923
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 66ACB180047A; Fri,  1 Jan 2027 20:55:23 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 6A60B1956088; Fri,  1 Jan 2027 20:55:22 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: qemu-devel@nongnu.org
Cc: Simon Scherer <scherer.simon89@gmail.com>
Subject: [PULL 05/29] target/i386: do not zero-extend BSR/BSF dest when source
 is zero
Date: Fri,  1 Jan 2027 21:54:49 +0100
Message-ID: <20270101205514.2322866-6-pbonzini@redhat.com>
In-Reply-To: <20270101205514.2322866-1-pbonzini@redhat.com>
References: <20270101205514.2322866-1-pbonzini@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.133.124; envelope-from=pbonzini@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -38
X-Spam_score: -3.9
X-Spam_bar: ---
X-Spam_report: (-3.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.134,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-21.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Simon Scherer <scherer.simon89@gmail.com>

For the bsr and bsf instructions per the Intel SDM: "If the content
of the source operand is 0, the content of the destination operand
is undefined." The AMD64 Architecture Programmer's Manual is more
specific: it states the destination operand remains unchanged when
the source is zero. Testing on real hardware (multiple Intel and
AMD systems) confirms that when the source operand is zero, the CPU
leaves the entire 64-bit destination register untouched, including
the upper 32 bits, even when executing the 32-bit form of the
instruction (e.g. "bsr edx, ecx") in 64-bit mode.

gen_BSF()/gen_BSR() already encode this intent (see the existing
comment) by arranging for T0 to hold the correct full-width
passthrough value when the source is zero. However, that correct
value was then handed to the generic register writeback path
(gen_writeback), which for a 32-bit destination unconditionally
applies tcg_gen_ext32u_tl() and clears the upper 32 bits regardless
of what gen_BSF()/gen_BSR() had just computed.

Fix this at the operand-decode level instead: give the destination
(G) and its 2op copy the d64 size class instead of v, so gen_writeback
treats the write as full-width in the one case that was buggy (64-bit
mode, 32-bit operand size), leaving every other case unchanged. The
source (E) must stay v, or the decoder would scan the full 64-bit
source register instead of just its low 32 bits. No changes to
gen_BSF()/gen_BSR() are needed.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4132
Signed-off-by: Simon Scherer <scherer.simon89@gmail.com>
Link: https://lore.kernel.org/r/20261215083738.67614-2-scherer.simon89@gmail.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 target/i386/tcg/decode-new.c.inc | 26 ++++++++++++++++++--------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/target/i386/tcg/decode-new.c.inc b/target/i386/tcg/decode-new.c.inc
index 2273312f1f1..5de49fc321f 100644
--- a/target/i386/tcg/decode-new.c.inc
+++ b/target/i386/tcg/decode-new.c.inc
@@ -686,11 +686,16 @@ static void decode_0FB8(DisasContext *s, CPUX86State *env, X86OpEntry *entry, ui
 
 static void decode_0FBC(DisasContext *s, CPUX86State *env, X86OpEntry *entry, uint8_t *b)
 {
+    /*
+     * G uses d64 so that a zero source leaves the full 64-bit destination
+     * unchanged; ctz already zero-extends its result.  E stays v so that only
+     * the 32-bit source is scanned.
+     */
     static const X86OpEntry opcodes_0FBC[4] = {
-        X86_OP_ENTRY2(BSF,    G,v, E,v, zextT1),
-        X86_OP_ENTRY2(BSF,    G,v, E,v, zextT1), /* 0x66 */
-        X86_OP_ENTRYwr(TZCNT, G,v, E,v, zextT0), /* 0xf3 */
-        X86_OP_ENTRY2(BSF,    G,v, E,v, zextT1), /* 0xf2 */
+        X86_OP_ENTRY2(BSF,    G,d64, E,v, zextT1),
+        X86_OP_ENTRY2(BSF,    G,d64, E,v, zextT1), /* 0x66 */
+        X86_OP_ENTRYwr(TZCNT, G,v,   E,v, zextT0), /* 0xf3 */
+        X86_OP_ENTRY2(BSF,    G,d64, E,v, zextT1), /* 0xf2 */
     };
     if (!(s->cpuid_7_0_ebx_features & CPUID_7_0_EBX_BMI1)) {
         *entry = opcodes_0FBC[0];
@@ -701,11 +706,16 @@ static void decode_0FBC(DisasContext *s, CPUX86State *env, X86OpEntry *entry, ui
 
 static void decode_0FBD(DisasContext *s, CPUX86State *env, X86OpEntry *entry, uint8_t *b)
 {
+    /*
+     * G uses d64 so that a zero source leaves the full 64-bit destination
+     * unchanged; clz already zero-extends its result.  E stays v so that only
+     * the 32-bit source is scanned.
+     */
     static const X86OpEntry opcodes_0FBD[4] = {
-        X86_OP_ENTRY2(BSR,    G,v, E,v, zextT1),
-        X86_OP_ENTRY2(BSR,    G,v, E,v, zextT1), /* 0x66 */
-        X86_OP_ENTRYwr(LZCNT, G,v, E,v, zextT0), /* 0xf3 */
-        X86_OP_ENTRY2(BSR,    G,v, E,v, zextT1), /* 0xf2 */
+        X86_OP_ENTRY2(BSR,    G,d64, E,v, zextT1),
+        X86_OP_ENTRY2(BSR,    G,d64, E,v, zextT1), /* 0x66 */
+        X86_OP_ENTRYwr(LZCNT, G,v,   E,v, zextT0), /* 0xf3 */
+        X86_OP_ENTRY2(BSR,    G,d64, E,v, zextT1), /* 0xf2 */
     };
     if (!(s->cpuid_ext3_features & CPUID_EXT3_ABM)) {
         *entry = opcodes_0FBD[0];
-- 
2.98.0



