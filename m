Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D13C606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 10:29:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=MZ2Dxvtp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgJZo-0005y6-QA; Wed, 23 Dec 2026 05:28:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xgJZn-0005xg-C8
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 05:28:07 -0500
Received: from msg-3.mailo.com ([213.182.54.8] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xgJZl-0005EW-SD
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 05:28:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798021684; bh=9rEcDb22m1LNcwbMqdieRMmI2x1SCt41mAhXBT+v0FQ=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=MZ2DxvtpVCCfRzI9NOwR56IJWf6XYueCWUR1lKwwE+PBy/4HTFsqvSHQl7sxBkZG9
 bQlX3XWbX/bjDaOdKkLtFZ7a7Yt0JueNcq5TvaSp43uj+2onB4r5uF93H2BmS2SNTq
 M6cpXu4Fe6l080A8BrR0m936Q7YqJufTtmxCxk0M=
Received: by be1-7.in.mailobj.net [192.168.91.17] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Wed, 23 Dec 2026 11:28:04 +0100 (CET)
X-EA-Auth: OekMWW0NgRxFm4XV/Cdo5qtv6QrYJS7jNlnMrSl9GlbmvKx0Mw+bITXsJjiJnZljE+aogVKCohaoVRnrUTzXiZqyd4aWSwcW
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v2 6/7] accel/tcg: Hash upper TB flags separately in
 tb_hash_func()
Date: Wed, 23 Dec 2026 11:27:39 +0100
Message-ID: <20261223102740.80448-7-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261223102740.80448-1-philmd@mailo.com>
References: <20261223102740.80448-1-philmd@mailo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.8; envelope-from=philmd@mailo.com;
 helo=mailo.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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

Folding flags bits 32..63 into the cflags argument lets them alias
CF_COUNT_MASK and other low cflags bits (e.g. riscv ALTFMT vs
CF_COUNT_MASK bit 0). Hash the upper flags in their own xxhash2()
call and XOR it into the result.

tb-hash-bench on an Apple M1 Pro (median, ns per hash):

                 before   after
    latency        12.3    12.9
    throughput      2.9     4.4

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 accel/tcg/tb-hash-func.h | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/accel/tcg/tb-hash-func.h b/accel/tcg/tb-hash-func.h
index 5461b9c1f4f6..69d0b2d2158c 100644
--- a/accel/tcg/tb-hash-func.h
+++ b/accel/tcg/tb-hash-func.h
@@ -13,8 +13,9 @@ static inline
 uint32_t tb_hash_func_xxhash(uint64_t phys_pc, uint64_t pc,
                              uint64_t flags, uint64_t flags2, uint32_t cflags)
 {
-    /* Fold the upper flag bits into the cflags slot. */
-    return qemu_xxhash8(phys_pc, pc, flags2, flags, cflags ^ (flags >> 32));
+    /* Hash the upper flag bits separately, so they do not alias cflags. */
+    return qemu_xxhash8(phys_pc, pc, flags2, flags, cflags)
+           ^ qemu_xxhash2(flags >> 32);
 }
 
 #endif
-- 
2.55.0




