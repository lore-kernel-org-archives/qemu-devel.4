Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A1D606A32A
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 15:49:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=eMEfZXiM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhU0z-0007NO-Lr; Sat, 26 Dec 2026 10:49:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTzX-0006ej-LT; Sat, 26 Dec 2026 10:47:31 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTzV-0004Rr-VA; Sat, 26 Dec 2026 10:47:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798299552; bh=t+Gz1PLQlYI6cWDFT1285albmGLEucqp6GJ2PiQpzkM=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=eMEfZXiMu6umNJu40mcUYORJfySKJYEKgrqrwIa9WZAT6sPEf6UC3ahud1bZZrqFa
 j18l3IzhQ26V8QRtRt5KSLl6qFXuT6qzLmd9YcHu9TS6WURPiefC58zpNa8gpMhpmr
 75efnPU9S5pGERwv4GJI72CcVYvfnWKSklQUioa1EmerFazwIizTlGMyK6udbZw5iL
 RA9tu+dro+ai9ne5y7CpbA/y9RDFIYJYmEciBMh5fJwoELrdSjrGj3L4UYJobgp4v0
 5yQZyp0vSBKIUL+asQWXwWNEQje/uUCgFD+5boiaPxmyAWiOXLw7XIjr3GzzKKIqwc
 no2hLRgXvxisw==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id C44FF1F640B;
 Sat, 26 Dec 2026 18:39:12 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id C20544802E9;
 Sat, 26 Dec 2026 18:39:12 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id 39084107B37; Sat, 26 Dec 2026 18:39:11 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Xudong Zhang <boxzxd@gmail.com>,
 Peter Maydell <peter.maydell@linaro.org>, Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-10.0.17 68/92] target/arm: Avoid 32-bit shift overflow in
 tlbi_aa64_get_range()
Date: Sat, 26 Dec 2026 18:37:54 +0300
Message-ID: <20261226153825.1140725-16-mjt@tls.msk.ru>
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xudong Zhang <boxzxd@gmail.com>

In tlbi_aa64_get_range(), num, exponent, and page_shift are all
32-bit unsigned ints, so:

    ret.length = (num + 1) << (exponent + page_shift);

performs the shift in 32-bit arithmetic before widening to uint64_t.
With FEAT_TLBIRANGE, num is in [0, 31], scale is in [0, 3]
(exponent = 5 * scale + 1 in {1, 6, 11, 16}), and page_shift is in
{12, 14, 16}:

- For 4 KiB granule (page_shift = 12) and scale = 3 (exponent = 16),
  num = 15 yields 16U << 28 which wraps modulo 2^32 to 0 instead of
  4 GiB (and any num >= 15 truncates).
- For 16 KiB granule (page_shift = 14) and scale = 3 (exponent = 16),
  any num >= 3 overflows 32 bits.
- For 64 KiB granule (page_shift = 16), scale = 2 with num = 31 wraps
  32U << 27 to 0, and scale = 3 shifts a 32-bit unsigned int by 32,
  which is undefined behavior in C.

Cast (num + 1) to uint64_t so the shift is evaluated in 64-bit
arithmetic (maximum shift count 32, maximum length 32 << 32 = 128 GiB).

Cc: qemu-stable@nongnu.org
Fixes: ab1cdb47bf89 ("target/arm: Introduce tlbi_aa64_get_range")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5101
Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
Message-id: 20261217163242.393469-1-boxzxd@gmail.com
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
(cherry picked from commit 2ed4b0cce9e97d9b2808871a751b2354fb00c360)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/target/arm/tcg/tlb-insns.c b/target/arm/tcg/tlb-insns.c
index 78b91de2244..ebbe393056c 100644
--- a/target/arm/tcg/tlb-insns.c
+++ b/target/arm/tcg/tlb-insns.c
@@ -850,7 +850,7 @@ static TLBIRange tlbi_aa64_get_range(CPUARMState *env, ARMMMUIdx mmuidx,
     scale = extract64(value, 44, 2);
     exponent = (5 * scale) + 1;
 
-    ret.length = (num + 1) << (exponent + page_shift);
+    ret.length = (uint64_t)(num + 1) << (exponent + page_shift);
 
     if (param.select) {
         ret.base = sextract64(value, 0, 37);
-- 
2.47.3


