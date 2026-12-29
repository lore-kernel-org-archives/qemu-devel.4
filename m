Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F06D606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 22:16:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=d/9TjDIn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xifUv-0002G0-Qh; Tue, 29 Dec 2026 17:16:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifUX-0001qp-Tu
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 17:16:30 -0500
Received: from msg-2.mailo.com ([213.182.54.12] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifUW-0003Op-7b
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 17:16:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798582582; bh=3QnCjoP2S6Ka3UKrkr20vg5+wvcR0jfDBIVLI4m8U80=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=d/9TjDInm8ZZOVAovlRVtoXv8F4YgltfRa2gQStkNCMIoLcbEi2xbh0plYu9ntF9l
 81urEqj2E3wyYZ+i6nlW7ywE52AC/PgqSIi/eUw+2kcWb0N5TSLPXv1NAwL36PSXVG
 w2mZqI6r9WNOmw1lVnXpk+dK4QkDFKQxHWidx4aU=
Received: by be1-6.in.mailobj.net [192.168.91.16] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 23:16:22 +0100 (CET)
X-EA-Auth: 8L5tTc+oE+AQppW7UhXedW9AGanWg4VPFcKL5fAh+eX4IcwGb6IPw9kRBuEBypEzV6g59LCHVe7grcrz2HLfJyynZSB/gXX/
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: 
Cc: qemu-devel@nongnu.org
Subject: [PULL 137/159] hw/dma/i8257: Fix transfers in address decrement mode
Date: Tue, 29 Dec 2026 23:15:01 +0100
Message-ID: <20261229221505.12870-8-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261229145532.53540-1-philmd@mailo.com>
References: <20261229145532.53540-1-philmd@mailo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.12; envelope-from=philmd@mailo.com;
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

In decrement mode the model started one unit too low and
reordered the data wrongly, corrupting both guest memory
and the caller's buffer.

Access memory one transfer unit at a time, going downwards.

Cc: qemu-stable@nongnu.org
Fixes: 85571bc7415c ("audio merge (malc)")
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Message-ID: <20261216153336.84683-4-philmd@oss.qualcomm.com>
---
 hw/dma/i8257.c | 44 ++++++++++++++++++++------------------------
 1 file changed, 20 insertions(+), 24 deletions(-)

diff --git a/hw/dma/i8257.c b/hw/dma/i8257.c
index c4feee4d39bf..29e7e93c4e77 100644
--- a/hw/dma/i8257.c
+++ b/hw/dma/i8257.c
@@ -412,42 +412,38 @@ static hwaddr i8257_dma_addr(I8257State *d, I8257Regs *r, int pos)
 {
     hwaddr addr = ((r->pageh & 0x7f) << 24) | (r->page << 16) | r->now[ADDR];
 
+    if (r->mode & 0x20) {
+        /* The address decrements by transfer unit, not by byte */
+        int off = pos & ((1 << d->dshift) - 1);
+
+        return addr - (pos - off) + off;
+    }
+
     return addr + pos;
 }
 
 static void i8257_dma_rw(I8257State *d, I8257Regs *r,
                          uint8_t *buf, int pos, int len, bool is_write)
 {
-    hwaddr addr = i8257_dma_addr(d, r, 0);
+    int unit = 1 << d->dshift;
+
+    while (len > 0) {
+        hwaddr addr = i8257_dma_addr(d, r, pos);
+        int n = len;
 
-    if (is_write) {
         if (r->mode & 0x20) {
-            int i;
-            uint8_t *p = buf;
-
-            physical_memory_write(addr - pos - len, buf, len);
-            /* What about 16bit transfers? */
-            for (i = 0; i < len; i++) {
-                uint8_t b = p[len - i - 1];
-                p[i] = b;
-            }
-        } else {
-            physical_memory_write(addr + pos, buf, len);
+            n = MIN(n, unit - (pos & (unit - 1)));
         }
-    } else {
-        if (r->mode & 0x20) {
-            int i;
-            uint8_t *p = buf;
 
-            physical_memory_read(addr - pos - len, buf, len);
-            /* What about 16bit transfers? */
-            for (i = 0; i < len >> 1; i++) {
-                uint8_t b = p[len - i - 1];
-                p[i] = b;
-            }
+        if (is_write) {
+            physical_memory_write(addr, buf, n);
         } else {
-            physical_memory_read(addr + pos, buf, len);
+            physical_memory_read(addr, buf, n);
         }
+
+        buf += n;
+        pos += n;
+        len -= n;
     }
 }
 
-- 
2.55.0




