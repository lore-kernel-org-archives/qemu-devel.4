Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57AC0606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 19:04:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=l4re.org header.i=@l4re.org header.a=rsa-sha256 header.s=mx header.b=xJUIsw3N
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjhuT-0000bF-8Q; Fri, 01 Jan 2027 14:03:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adam@l4re.org>) id 1xjhuJ-0000ac-DL
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 14:03:20 -0500
Received: from os.inf.tu-dresden.de ([141.76.48.99])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adam@l4re.org>) id 1xjhuG-0007D3-IZ
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 14:03:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=l4re.org;
 s=mx; h=Content-Type:MIME-Version:Message-ID:Subject:To:From:Date:
 Content-Transfer-Encoding:References:In-Reply-To:Cc:Reply-To:Content-ID:
 Content-Description; bh=O246hw2E76nDl5FuXaGV4UrJz+Cfd7qTY4he7HuF0fU=; b=xJUIs
 w3NbxSCjgyRHxBpAOd3XwnDAyu64Jpat62zpEhkdtmmjL3aPRHzQiv7HaXqv9YroL7wxAyo1x/9s7
 3khy3GLStYeY2wk8Hv3vN4jsW2xztKV/fZreNdsmSereXO7kQa+AsHOXmBHgLRhD6hjMyXRJUitOl
 OK2444xzNFEXhUJQB3wc2iCOvtMRcvQDYqCwkxUvgFmgVh65VjOHKye9/ZyG+iwDxVTjw6LB5NmFM
 qWVwGXmN32ucz/uMimax2/bSBPoJdJJ6nSbUiVgOOvW0zXbJBheSWN0/vXx0fHOqiVVrhyCaC+1ph
 qy0Lxd9dgC703RQTIW8E/I8jkSwwA==;
Received: from erwin.inf.tu-dresden.de ([141.76.48.80]
 helo=os.inf.tu-dresden.de) by os.inf.tu-dresden.de with esmtps
 (TLS1.3:TLS_AES_256_GCM_SHA384:256:secp256r1) (Exim 4.100.4)
 id 1xjhuC-0000000EyEo-3GyS; Fri, 01 Jan 2027 20:03:12 +0100
Date: Fri, 1 Jan 2027 20:03:10 +0100
From: Adam Lackorzynski <adam@l4re.org>
To: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>
Subject: [PATCH] target/i386/tcg: Raise #NM for XSAVE* and XRSTOR if CR0.TS
 is set
Message-ID: <azf4bm_7thi52rwV@os.inf.tu-dresden.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
User-Agent: Mutt/2.4.1 (2026-07-04)
Received-SPF: pass client-ip=141.76.48.99; envelope-from=adam@l4re.org;
 helo=os.inf.tu-dresden.de
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The execution of XSAVE, XSAVEOPT and XRSTOR missed to check CR0.TS,
unlike FXSAVE and FXRSTOR. Add the checks accordingly such that an
exception is generated when the instruction is executed while the FPU is
disabled in CR0.

Fixes: 19dc85dba23c ("target-i386: Add XSAVE extension")
AI-used-for: code
---
 target/i386/tcg/fpu_helper.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/target/i386/tcg/fpu_helper.c b/target/i386/tcg/fpu_helper.c
index ef4ca2a0c4..27ffb25a5d 100644
--- a/target/i386/tcg/fpu_helper.c
+++ b/target/i386/tcg/fpu_helper.c
@@ -2841,13 +2841,25 @@ static void do_xsave(CPUX86State *env, target_ulong ptr, uint64_t rfbm,
 
 void HELPER(xsave)(CPUX86State *env, target_ulong ptr, uint64_t rfbm)
 {
-    do_xsave(env, ptr, rfbm, get_xinuse(env), rfbm, GETPC());
+    uintptr_t ra = GETPC();
+
+    if ((env->cr[4] & CR4_OSXSAVE_MASK) && (env->hflags & HF_TS_MASK)) {
+        raise_exception_ra(env, EXCP07_PREX, ra);
+    }
+
+    do_xsave(env, ptr, rfbm, get_xinuse(env), rfbm, ra);
 }
 
 void HELPER(xsaveopt)(CPUX86State *env, target_ulong ptr, uint64_t rfbm)
 {
+    uintptr_t ra = GETPC();
     uint64_t inuse = get_xinuse(env);
-    do_xsave(env, ptr, rfbm, inuse, inuse, GETPC());
+
+    if ((env->cr[4] & CR4_OSXSAVE_MASK) && (env->hflags & HF_TS_MASK)) {
+        raise_exception_ra(env, EXCP07_PREX, ra);
+    }
+
+    do_xsave(env, ptr, rfbm, inuse, inuse, ra);
 }
 
 static void do_xrstor_fpu(X86Access *ac, target_ulong ptr)
@@ -3136,6 +3148,10 @@ void HELPER(xrstor)(CPUX86State *env, target_ulong ptr, uint64_t rfbm)
     uint64_t xstate_bv;
     unsigned size, size_ext;
 
+    if ((env->cr[4] & CR4_OSXSAVE_MASK) && (env->hflags & HF_TS_MASK)) {
+        raise_exception_ra(env, EXCP07_PREX, ra);
+    }
+
     do_xsave_chk(env, ptr, ra);
 
     /* Begin with just the minimum size to validate the header. */
-- 
2.55.0


