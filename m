Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08D00606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 15:45:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=vhRySddk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhTu6-000314-UQ; Sat, 26 Dec 2026 10:41:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTu5-0002xC-87; Sat, 26 Dec 2026 10:41:53 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTu3-0003xx-GI; Sat, 26 Dec 2026 10:41:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798299551; bh=zu+BEApQhAH6pIuF2CsMiFBLcvL1fd6VjGmN8ZRVCeU=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=vhRySddk9WtqW1046uXATCp73q9Zunscfh0b36wjEcsWSvL82PASdj0rXSBZeR37r
 cAiKKSIQsfGInI1A2l3RrWhSPo2VAL3gEoQn+Cndz/yk9af1oKCNEQoEQF9yGUzMJ4
 B3TNFL3CSFXlK5NBbNs2qNmRTbnA65zMPK/XlHWdWMCqsX/HqRcDy02vCdZD7An8L2
 PDB9X+yL9rtlW/XLzYVuDL4tCCRk9FrXRdyOLbyke0WHJpQ+ZzExWKPnTSVsVc7kK3
 EIVFTjVpWL0is23KafrzkZ89rk+rjt1BW0IsPRzbaL6CAQTOFYpJPVuRYFv+02oA1N
 zCuXow8h2R+uA==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 31F801F63B4;
 Sat, 26 Dec 2026 18:39:11 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 0DF764802AE;
 Sat, 26 Dec 2026 18:39:11 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id 98742107ACD; Sat, 26 Dec 2026 18:39:10 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Khushit Shah <khushit.shah@nutanix.com>,
 Peter Maydell <peter.maydell@linaro.org>, Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-11.1.5 60/97] qtest/arm-cpu-features: Replace __builtin_clzll
 with clz64
Date: Sat, 26 Dec 2026 18:38:08 +0300
Message-ID: <20261226153849.1140905-4-mjt@tls.msk.ru>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <qemu-stable-11.1.5-20261226183742@cover.tls.msk.ru>
References: <qemu-stable-11.1.5-20261226183742@cover.tls.msk.ru>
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

From: Khushit Shah <khushit.shah@nutanix.com>

__builtin_clzll(0) is UB, which happens when only a single SVE vector
length is supported (e.g., vls=1 and max_vq=1). This leads to a test
failure on GCC 15.2. Fix it by replacing __builtin_clzll() with clz64().

Cc: qemu-stable@nongnu.org
Fixes: 6fa8a37949d9 ("target/arm/cpu64: max cpu: Support sve properties with KVM")
Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
Message-id: 20261209143039.644003-1-khushit.shah@nutanix.com
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
(cherry picked from commit 0ade090647b3df2889c3ff5205b2327c2cd9e98a)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/tests/qtest/arm-cpu-features.c b/tests/qtest/arm-cpu-features.c
index cb4d01fd46a..592f2125e6c 100644
--- a/tests/qtest/arm-cpu-features.c
+++ b/tests/qtest/arm-cpu-features.c
@@ -572,14 +572,14 @@ static void test_query_cpu_model_expansion_kvm(const void *data)
             g_autofree const char *name = NULL;
 
             g_assert(vls != 0);
-            max_vq = 64 - __builtin_clzll(vls);
+            max_vq = 64 - clz64(vls);
             max_name = g_strdup_printf("sve%u", max_vq * 128);
 
             /* Enabling a supported length is of course fine. */
             assert_sve_vls(qts, "host", vls, "{ %s: true }", max_name);
 
             /* Get the next supported length smaller than max-vq. */
-            vq = 64 - __builtin_clzll(vls & ~BIT_ULL(max_vq - 1));
+            vq = 64 - clz64(vls & ~BIT_ULL(max_vq - 1));
             if (vq) {
                 g_autofree const char *name2 =
                     g_strdup_printf("sve%u", vq * 128);
-- 
2.47.3


