Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A20B2606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 15:52:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=wYPKdMpp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhU1p-0002dC-1X; Sat, 26 Dec 2026 10:49:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTzc-0006ln-6q; Sat, 26 Dec 2026 10:47:37 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTza-0006JJ-JD; Sat, 26 Dec 2026 10:47:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798299551; bh=Ilsf7WjNEca5IxrZYPXW5J4MkEXPBkcUYjnuYhU9Ar0=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=wYPKdMppXE1imgG/SWN99mQeDCA4MBioYjvB994rRz29fSSCjRoQJt1TAPFtXCGpC
 XBaVRBJeZdZFt1nhZSEo0CZFnmh8+/Up8F8wHxu+DYUMenkfH+4YFskk1t2XnQ0LxH
 KGWQKLnkYbas4Pi7L+mbvU6IpXBePqEib4l8aewDszcdVzCOYEeI2Wkwtbfbw/9oaz
 IzVlPzK0ZFX2bOHfYQtELSyC7/ldKMC4swm0jkJfNwKj+qcnD4CexgVBs+0X5dNO0L
 Wks9dOe0bzbtdV8J3ZweZ18rIpR3Cnfvc0sutOPeMwEHiPvnloCgsqdlz8oOq2dwWT
 9cOUy49Tym6yg==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id CBD131F63CD;
 Sat, 26 Dec 2026 18:39:11 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id A1F634802BE;
 Sat, 26 Dec 2026 18:39:11 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id C87CB107AED; Sat, 26 Dec 2026 18:39:10 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-11.1.5 76/97] accel/tcg: Swap victim TLB full entries under
 the TLB lock
Date: Sat, 26 Dec 2026 18:38:24 +0300
Message-ID: <20261226153849.1140905-20-mjt@tls.msk.ru>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <qemu-stable-11.1.5-20261226183742@cover.tls.msk.ru>
References: <qemu-stable-11.1.5-20261226183742@cover.tls.msk.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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

From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

victim_tlb_hit() swaps the CPUTLBEntry pair under tlb_c.lock,
but swaps the matching CPUTLBEntryFull pair after dropping it.

tlb_reset_dirty() reads full->slow_flags under that lock,
so it can see a mismatched or half-copied entry and miss
TLB_NOTDIRTY, letting writes escape dirty tracking.

Swap both pairs inside the critical section.

Found with ThreadSanitizer.

Cc: qemu-stable@nongnu.org
AI-used-for: code (race analysis)
Fixes: f05d251906a3 ("accel/tcg: Rebuild full flags in tlb_reset_dirty_range_locked")
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Reviewed-by: Richard Henderson <richard.henderson@linaro.org>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261211182028.80979-1-philmd@oss.qualcomm.com>
(cherry picked from commit 9304830d56d0b01b903edea17493d292f0e8f834)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index dc83f3bad8c..44cddbb57bc 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -1322,12 +1322,13 @@ static bool victim_tlb_hit(CPUState *cpu, size_t mmu_idx, size_t index,
             copy_tlb_helper_locked(&tmptlb, tlb);
             copy_tlb_helper_locked(tlb, vtlb);
             copy_tlb_helper_locked(vtlb, &tmptlb);
-            qemu_spin_unlock(&cpu->neg.tlb.c.lock);
 
             CPUTLBEntryFull *f1 = &cpu->neg.tlb.d[mmu_idx].fulltlb[index];
             CPUTLBEntryFull *f2 = &cpu->neg.tlb.d[mmu_idx].vfulltlb[vidx];
             CPUTLBEntryFull tmpf;
             tmpf = *f1; *f1 = *f2; *f2 = tmpf;
+            qemu_spin_unlock(&cpu->neg.tlb.c.lock);
+
             return true;
         }
     }
-- 
2.47.3


