Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F27D606A333
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 10:28:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=KOf/gFGo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgJZe-0005ve-KC; Wed, 23 Dec 2026 05:27:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xgJZd-0005vN-HY
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 05:27:57 -0500
Received: from msg-3.mailo.com ([213.182.54.8] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xgJZb-0003TD-E4
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 05:27:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798021672; bh=tYBvpagnceybgSvWOIxvN9Jl8KhzgGWA2iOt1kqHPxc=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=KOf/gFGoQ9GogkTjbVwXkJIL8gzVEh/Wu9C51Eee6ExirP2lqdN0VfWEwQkBUrHi0
 p3dgShNr+TI/a/gfUI0NlGo5ulpZ+I7Q2kO6u++Z/L+4uXvuvI9I0K/SdaVvvOYf2P
 NBH64aDc0WIXaq/nsMNtrt+BV0lXvTBlBBqGy0sg=
Received: by be1-5.in.mailobj.net [192.168.91.15] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Wed, 23 Dec 2026 11:27:52 +0100 (CET)
X-EA-Auth: HGB+WhHzzsDPPX/2GPs19n+g9caaNJy5ikeGPU2EdTSh14o2Z8hQFuZmKBMxoYJvNc1f5g9mWtk2OM1SrnQOx08bMELl2rSz
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v2 3/7] accel/tcg: Rename tb_hash_func() cf_mask parameter to
 cflags
Date: Wed, 23 Dec 2026 11:27:36 +0100
Message-ID: <20261223102740.80448-4-philmd@mailo.com>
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

Since bf253ac606de ("accel/tcg: drop the use of CF_HASH_MASK and
rename params") callers pass the full cflags, not a mask.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 accel/tcg/tb-hash.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/accel/tcg/tb-hash.h b/accel/tcg/tb-hash.h
index 819b594618aa..61bd5ef90bfe 100644
--- a/accel/tcg/tb-hash.h
+++ b/accel/tcg/tb-hash.h
@@ -63,10 +63,10 @@ static inline unsigned int tb_jmp_cache_hash_func(vaddr pc)
 
 static inline
 uint32_t tb_hash_func(tb_page_addr_t phys_pc, vaddr pc,
-                      uint64_t flags, uint64_t flags2, uint32_t cf_mask)
+                      uint64_t flags, uint64_t flags2, uint32_t cflags)
 {
-    /* Fold the upper flag bits into the cf_mask slot. */
-    return qemu_xxhash8(phys_pc, pc, flags2, flags, cf_mask ^ (flags >> 32));
+    /* Fold the upper flag bits into the cflags slot. */
+    return qemu_xxhash8(phys_pc, pc, flags2, flags, cflags ^ (flags >> 32));
 }
 
 #endif
-- 
2.55.0




