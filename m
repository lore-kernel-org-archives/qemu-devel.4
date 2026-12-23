Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6912606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 10:29:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=fwHY3HM9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgJZh-0005wA-18; Wed, 23 Dec 2026 05:28:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xgJZg-0005vy-2h
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 05:28:00 -0500
Received: from msg-4.mailo.com ([213.182.54.15] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xgJZe-00046h-FB
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 05:27:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798021676; bh=+hmtIg6+f3naOwM1M80uuMd0oQoQ+Lj8/GWX2AF+nDE=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=fwHY3HM9Xrk86vAjzb4k2HGH8y2WsJwdm7qtcMcm/DK+6tFqyit2slb09b+jtDkPw
 9Dm8tShhQnUGZ0joYDImo5ti0mstw2wMHXq+AxiIQXqF24JMRaU4WN4UYbduJRT1NR
 7afplbdGFqZCea4iYpKOD1TwEobfASZNbkCpe6zE=
Received: by be1-3.in.mailobj.net [192.168.91.13] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Wed, 23 Dec 2026 11:27:56 +0100 (CET)
X-EA-Auth: tIcFWEo6AN2C9VU4oseoDG7U2qq+G7W9sXMO6vu/iADdWMvlY8IzSfQ8FS1lo387eZ1yycOJsgzi+rWpHGirW8NzES5Tmz99
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v2 4/7] accel/tcg: Move the xxhash TB hash to tb-hash-func.h
Date: Wed, 23 Dec 2026 11:27:37 +0100
Message-ID: <20261223102740.80448-5-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261223102740.80448-1-philmd@mailo.com>
References: <20261223102740.80448-1-philmd@mailo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.15; envelope-from=philmd@mailo.com;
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

tb-hash.h is target specific. Move the hash computation to a new
target-independent header, so it can be used by a benchmark.

No functional change.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 accel/tcg/tb-hash-func.h | 20 ++++++++++++++++++++
 accel/tcg/tb-hash.h      |  5 ++---
 2 files changed, 22 insertions(+), 3 deletions(-)
 create mode 100644 accel/tcg/tb-hash-func.h

diff --git a/accel/tcg/tb-hash-func.h b/accel/tcg/tb-hash-func.h
new file mode 100644
index 000000000000..5461b9c1f4f6
--- /dev/null
+++ b/accel/tcg/tb-hash-func.h
@@ -0,0 +1,20 @@
+/*
+ * TranslationBlock hash functions, target independent.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#ifndef ACCEL_TCG_TB_HASH_FUNC_H
+#define ACCEL_TCG_TB_HASH_FUNC_H
+
+#include "qemu/xxhash.h"
+
+static inline
+uint32_t tb_hash_func_xxhash(uint64_t phys_pc, uint64_t pc,
+                             uint64_t flags, uint64_t flags2, uint32_t cflags)
+{
+    /* Fold the upper flag bits into the cflags slot. */
+    return qemu_xxhash8(phys_pc, pc, flags2, flags, cflags ^ (flags >> 32));
+}
+
+#endif
diff --git a/accel/tcg/tb-hash.h b/accel/tcg/tb-hash.h
index 61bd5ef90bfe..686a21977860 100644
--- a/accel/tcg/tb-hash.h
+++ b/accel/tcg/tb-hash.h
@@ -23,7 +23,7 @@
 #include "exec/vaddr.h"
 #include "exec/target_page.h"
 #include "exec/translation-block.h"
-#include "qemu/xxhash.h"
+#include "tb-hash-func.h"
 #include "tb-jmp-cache.h"
 
 #ifdef CONFIG_SOFTMMU
@@ -65,8 +65,7 @@ static inline
 uint32_t tb_hash_func(tb_page_addr_t phys_pc, vaddr pc,
                       uint64_t flags, uint64_t flags2, uint32_t cflags)
 {
-    /* Fold the upper flag bits into the cflags slot. */
-    return qemu_xxhash8(phys_pc, pc, flags2, flags, cflags ^ (flags >> 32));
+    return tb_hash_func_xxhash(phys_pc, pc, flags, flags2, cflags);
 }
 
 #endif
-- 
2.55.0




