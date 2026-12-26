Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F2E606A323
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 15:52:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=RVb4qpuv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhTyr-0004lw-LK; Sat, 26 Dec 2026 10:46:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTy8-0002ya-VZ; Sat, 26 Dec 2026 10:46:13 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTy0-0005Yy-3n; Sat, 26 Dec 2026 10:46:01 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798299552; bh=puR4sEttjWZF9KqSozfyMXwgnHgK3geAplhCkPwZPko=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=RVb4qpuv+L+Ex58Gd5jZ11DwYAz/7xHJ2nRbP2jPo4URsy2peczj1d+7C1aK1VpzA
 WfOGgXYgGkMMUfsFPdEyAe7SvplMlVi70tqPcA5lMEIRQFMaxT8TnB5Dy/Irb1HHKH
 ww0H76r2HV0ZuQghlQHTYJK0+Q/k6aGeoRCbKfsGswxllGk/n/mM9VRU8fIuVHDn4/
 /+C6lW9VOB+Imx4yUAty4gdcmPMXsME2vX6YScm0l+/MBDosLrTObABzQT6EpmZ8op
 0H1L72Z4qbkHwFNQrshJSRxUeAD+/GpYXgdeahooaQsfRBp1+3/ku230d0TThDjzXe
 d23/PofdLCpKA==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id D683A1F6413;
 Sat, 26 Dec 2026 18:39:12 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id D42BC4802ED;
 Sat, 26 Dec 2026 18:39:12 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id 44F9E107B3F; Sat, 26 Dec 2026 18:39:11 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Matt Turner <mattst88@gmail.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-10.0.17 72/92] target/alpha: Record masked exceptions in FPCR
 for /S insns
Date: Sat, 26 Dec 2026 18:37:58 +0300
Message-ID: <20261226153825.1140725-20-mjt@tls.msk.ru>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <qemu-stable-10.0.17-20261226183657@cover.tls.msk.ru>
References: <qemu-stable-10.0.17-20261226183657@cover.tls.msk.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=212.248.84.144; envelope-from=mjt@tls.msk.ru;
 helo=isrv.corpit.ru
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Matt Turner <mattst88@gmail.com>

The trap qualifiers (/U, /V, /I) control whether an exception traps,
but the hardware still records every exception in the FPCR status
bits. Commit 471d493047 ("target-alpha: Set fpcr_exc_status even for
disabled exceptions") made helper_fp_exc_raise follow this, but in
helper_fp_exc_raise_s it only added a second "exc &= ~ignore" and left
the mask in the initializer, so for insns with software completion the
masked exceptions still never reached env->fpcr.

Code built with gcc -mieee uses insns without /I (e.g. ADDT/SU,
DIVT/SUD), so FE_INEXACT was never set. Many of glibc's math tests
fail because of that, and the narrowing functions such as f32addf64
return results 1ulp off because their round-to-odd step depends on
inexact.

Record all exceptions first and only then apply the ignore mask, as
helper_fp_exc_raise does. Which exceptions trap is unchanged.

The float_convd and float_convs reference files were generated from
QEMU before this fix and encode the missing inexact, for example
reporting OK for conversions that round. Regenerate them. Apart from
overflowing conversions to an integer, which the next patch fixes, they
now match an AlphaServer ES47 (EV7) running Linux 7.4-rc1.

Fixes: 471d4930470a ("target-alpha: Set fpcr_exc_status even for disabled exceptions")
Cc: qemu-stable@nongnu.org
Reviewed-by: Richard Henderson <richard.henderson@linaro.org>
Signed-off-by: Matt Turner <mattst88@gmail.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261215-alpha-fpcr-status-s-v7-1-9724d5f78f6c@gmail.com>
(cherry picked from commit d871bfbf125569da7902215094ae4687500b7343)
(Mjt: omit changes in tests/tcg/alpha/float_convd.ref tests/tcg/alpha/float_convs.ref
 which are not present in 10.0)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/target/alpha/fpu_helper.c b/target/alpha/fpu_helper.c
index 6aefb9b851a..3c382d8789c 100644
--- a/target/alpha/fpu_helper.c
+++ b/target/alpha/fpu_helper.c
@@ -87,9 +87,12 @@ void helper_fp_exc_raise(CPUAlphaState *env, uint32_t ignore, uint32_t regno)
 /* Raise exceptions for ieee fp insns with software completion.  */
 void helper_fp_exc_raise_s(CPUAlphaState *env, uint32_t ignore, uint32_t regno)
 {
-    uint32_t exc = env->error_code & ~ignore;
+    uint32_t exc = env->error_code;
+
+    /* The qualifiers suppress traps, not the recording of exceptions. */
+    env->fpcr |= exc;
+    exc &= ~ignore;
     if (exc) {
-        env->fpcr |= exc;
         exc &= env->fpcr_exc_enable;
         /*
          * In system mode, the software handler gets invoked
-- 
2.47.3


