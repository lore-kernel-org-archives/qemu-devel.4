Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7313606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 22:16:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=nurXx9gd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xifUQ-0001Wc-BA; Tue, 29 Dec 2026 17:16:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifUN-0001TZ-Jl
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 17:16:15 -0500
Received: from msg-1.mailo.com ([213.182.54.11] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifUL-0002tz-QL
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 17:16:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798582571; bh=wtJLzTBOYHvMZ3I5lJC5bYHLG6ViJthIABIrSwIXykY=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=nurXx9gdRUbB/AeBuZpOOwWOKZC1lj6wbexgyfcCiVBxqOakXABZfMaCUFxwjaVwS
 FQirqucsL7On9GFYG5BvrnusW/xKhoVZlbLGBafgo2sWIMKKk5RxyLd8TBDSompAJs
 kv0OM8wnO6Tr9fmGEMsGdiSw3kEhXbJYEZzEy3Wk=
Received: by be1-7.in.mailobj.net [192.168.91.17] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 23:16:11 +0100 (CET)
X-EA-Auth: Q1/qWP7ElcqjtZwXFNCq31PopMFNSbX0auRpOOvIcD8gXWJWkmRX3K0HMLMQ+S+A5j3iWwTVe+1hwGk0QeoSIIpS5/5d/cuB
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: 
Cc: qemu-devel@nongnu.org
Subject: [PULL 136/159] hw/dma/i8257: Factor i8257_dma_rw() out
Date: Tue, 29 Dec 2026 23:15:00 +0100
Message-ID: <20261229221505.12870-7-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261229145532.53540-1-philmd@mailo.com>
References: <20261229145532.53540-1-philmd@mailo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.11; envelope-from=philmd@mailo.com;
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

Move the memory accesses of both address modes into a helper,
to prepare fixing decrement mode. No functional change.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Message-ID: <20261216153336.84683-3-philmd@oss.qualcomm.com>
---
 hw/dma/i8257.c | 66 +++++++++++++++++++++++++++++---------------------
 1 file changed, 38 insertions(+), 28 deletions(-)

diff --git a/hw/dma/i8257.c b/hw/dma/i8257.c
index d9ee8060b904..c4feee4d39bf 100644
--- a/hw/dma/i8257.c
+++ b/hw/dma/i8257.c
@@ -415,12 +415,47 @@ static hwaddr i8257_dma_addr(I8257State *d, I8257Regs *r, int pos)
     return addr + pos;
 }
 
+static void i8257_dma_rw(I8257State *d, I8257Regs *r,
+                         uint8_t *buf, int pos, int len, bool is_write)
+{
+    hwaddr addr = i8257_dma_addr(d, r, 0);
+
+    if (is_write) {
+        if (r->mode & 0x20) {
+            int i;
+            uint8_t *p = buf;
+
+            physical_memory_write(addr - pos - len, buf, len);
+            /* What about 16bit transfers? */
+            for (i = 0; i < len; i++) {
+                uint8_t b = p[len - i - 1];
+                p[i] = b;
+            }
+        } else {
+            physical_memory_write(addr + pos, buf, len);
+        }
+    } else {
+        if (r->mode & 0x20) {
+            int i;
+            uint8_t *p = buf;
+
+            physical_memory_read(addr - pos - len, buf, len);
+            /* What about 16bit transfers? */
+            for (i = 0; i < len >> 1; i++) {
+                uint8_t b = p[len - i - 1];
+                p[i] = b;
+            }
+        } else {
+            physical_memory_read(addr + pos, buf, len);
+        }
+    }
+}
+
 static int i8257_dma_read_memory(IsaDma *obj, int nchan, void *buf, int pos,
                                  int len)
 {
     I8257State *d = I8257(obj);
     I8257Regs *r = &d->regs[nchan & 3];
-    hwaddr addr = i8257_dma_addr(d, r, 0);
 
     if (i8257_is_verify_transfer(r)) {
         /*
@@ -439,19 +474,7 @@ static int i8257_dma_read_memory(IsaDma *obj, int nchan, void *buf, int pos,
         return len;
     }
 
-    if (r->mode & 0x20) {
-        int i;
-        uint8_t *p = buf;
-
-        physical_memory_read(addr - pos - len, buf, len);
-        /* What about 16bit transfers? */
-        for (i = 0; i < len >> 1; i++) {
-            uint8_t b = p[len - i - 1];
-            p[i] = b;
-        }
-    }
-    else
-        physical_memory_read(addr + pos, buf, len);
+    i8257_dma_rw(d, r, buf, pos, len, false);
 
     return len;
 }
@@ -461,25 +484,12 @@ static int i8257_dma_write_memory(IsaDma *obj, int nchan, void *buf, int pos,
 {
     I8257State *s = I8257(obj);
     I8257Regs *r = &s->regs[nchan & 3];
-    hwaddr addr = i8257_dma_addr(s, r, 0);
 
     if (i8257_is_verify_transfer(r)) {
         return len;
     }
 
-    if (r->mode & 0x20) {
-        int i;
-        uint8_t *p = buf;
-
-        physical_memory_write(addr - pos - len, buf, len);
-        /* What about 16bit transfers? */
-        for (i = 0; i < len; i++) {
-            uint8_t b = p[len - i - 1];
-            p[i] = b;
-        }
-    }
-    else
-        physical_memory_write(addr + pos, buf, len);
+    i8257_dma_rw(s, r, buf, pos, len, true);
 
     return len;
 }
-- 
2.55.0




