Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C4DB606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 12:18:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=code406.com header.i=@code406.com header.a=rsa-sha256 header.s=google header.b=AcSY+Zgu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjy36-0002Qt-1Q; Sat, 02 Jan 2027 07:17:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <josh@code406.com>) id 1xjtnz-0003qT-9K
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 02:45:42 -0500
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <josh@code406.com>) id 1xjtnw-0003A0-Eo
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 02:45:34 -0500
Received: by mail-dy1-x132c.google.com with SMTP id
 5a478bee46e88-38af265f23cso20537672eec.1
 for <qemu-devel@nongnu.org>; Fri, 01 Jan 2027 23:45:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=code406.com; s=google; t=1798875931; x=1799480731; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=c0kvcomXuA1lWROhV3AkEWDIuLiwBNZrxDM7gw+SrWs=;
 b=AcSY+ZgurMgtiO4rawHxXB50XypF5yn6+4IB8gHV/zWrM5erGOpD7J91EJSjzOmfOO
 R2ipko3fwQmQvKjFpkubMLxBwIF+t+AK7VA8DKAdHEZDcqcEsVlG7lYdVXbRxQLEuprF
 StcvVWD+XWWS/0srLGY8ZijitF6bugZaO/eZg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798875931; x=1799480731;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=c0kvcomXuA1lWROhV3AkEWDIuLiwBNZrxDM7gw+SrWs=;
 b=G718zmjduarI9s5jPj/uASYPBvSNNHT204C1ldsdQ3i1DKsXZdbnVfOdYc1uJGY0Jq
 ncdHa6pXbpwtUXyFdEa0/bXPAApmYldm+YVQp9EUTRdO9njBsGfghCwnJ+l9nggWSobp
 OvL4k5papf/Hh1OqYjkQOKIQ440C/UHR60uqsJvNzKbM6+bltlIwKCUm3Ellg2LBkuHl
 evAoh2pByD/fPdHo3Ma3m3DLAZRi9iYFCvgnnk6z/jr4W+6nCqu8ByLk67whWINMfmuR
 yGabCg1LI4EroxJwGc0VtjBYVIxoouw8ehSZdh0tBr0FrGR1LIenjQCQFCor0OipdO/l
 EWFg==
X-Gm-Message-State: AB4q+uF4jUc3NMBRWgcrtMeyjNwI9du3HucOaxLsgVCR4gs6olbiKRU9
 yYGeNzH4wjvJjrVrnTIMD1Xe8UvSX7U3kXbli0oFZp8mQXj0clr1FNWkKHhwaLiqznDLoki+IoW
 o40EQLZmB
X-Gm-Gg: AZFdTZfSVhNfwulKU+qA0hjHzxXxqE5xQa7S9fNCM1HPt5+bJI5wsh6nFejo58mprKY
 9H/Jh/eJeN61mHTtEsQh4dcbVYRvytW/rLHtTMCHvMS/ejT22Wb9NuOm2mt6OX7b/P3WX9QHGt0
 bhaftv0u1I5dVXNRJ1Wcp2JvYtQC9h4kmoY427lfYMZ3Pvkd0pUEoD/9X9t8yIXaxY5lnuZek3c
 6OowsoGJseFWco1ltlns1KGvcbvNQjsz2/7fPiOgFmQ7G5pCkCOl+ykMTL1HWggT8bXqzEaWtCB
 +4IfYMiUBiyUzkKW0PAIESqkVWlLCRoKpHuAUsr/66PcWQuUvMDXFJBK0PtPSHzBdGXXrZpo+QO
 2T1IZYVnWPBsGv8itof9QfUDUnOW9axF60AhPlfKvRoZf2kaZgDeI5N3UCj2uKEdbHmoFGDrsv+
 iQcilH0jc8x5nOUrK/bMasHxptzB8YWrVGpiTs659VY4cIp4abBXClYVo8CC5wTc5q3fmu7LB+e
 Ud+HqnxQhIKHtyxf6CRtY1pE7DRNhR1N/cyKyu2T+MGmzwK39sTeTirQqmF6XL0UCxqHiQqLMkZ
 If7iwnHmXUE+0Ihb1p2TiTCGcGNyxfbwFTSvRlWVbFSYLK+vQjucbSuQXYDqyE32OsXSQ9rM4uH
 pxDbONhVJWInyQG2ZEEfNxyqmDaUJ4f1TOgXfNvDDNhCO4fhJdvsLStrk
X-Received: by 2002:a05:701b:4506:20b0:1b7:7c3d:5521 with SMTP id
 a92af1059eb24-1c9b7f9c489mr33811710c88.15.1798875930733; 
 Fri, 01 Jan 2027 23:45:30 -0800 (PST)
Received: from rasputin.. ([2600:6c4e:640:100:146:1b02:f219:677c])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15e18c351sm118143699c88.3.2027.01.01.23.45.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 23:45:30 -0800 (PST)
From: Josh Snyder <josh@code406.com>
To: qemu-devel@nongnu.org
Cc: qemu-block@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Stefan Hajnoczi <stefanha@redhat.com>, Fam Zheng <fam@euphon.net>,
 Josh Snyder <josh@code406.com>
Subject: [PATCH 2/2] tests/unit: check that aio_poll() in another thread loses
 no wakeup
Date: Fri,  1 Jan 2027 23:43:54 -0800
Message-ID: <20270102074355.59512-3-josh@code406.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102074355.59512-1-josh@code406.com>
References: <20270102074355.59512-1-josh@code406.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132c;
 envelope-from=josh@code406.com; helo=mail-dy1-x132c.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 TVD_FROM_1=0.999 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sat, 02 Jan 2027 07:17:26 -0500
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,TVD_FROM_1,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Run aio_poll() on the main loop's AioContext while the main loop is about
to sleep, as a vCPU thread does for synchronous block I/O, then check that
the next aio_notify() still wakes the main loop.

One thread plays both parts, so the result does not depend on timing.
Without the previous commit, the test fails every time if the AioContext
uses io_uring.

AI-used-for: tests, commit message
Signed-off-by: Josh Snyder <josh@code406.com>
---
 tests/unit/meson.build            |  1 +
 tests/unit/test-aio-lost-wakeup.c | 65 +++++++++++++++++++++++++++++++
 2 files changed, 66 insertions(+)
 create mode 100644 tests/unit/test-aio-lost-wakeup.c

diff --git a/tests/unit/meson.build b/tests/unit/meson.build
index 185765e44f..df29dacacb 100644
--- a/tests/unit/meson.build
+++ b/tests/unit/meson.build
@@ -88,6 +88,7 @@ if have_block
   tests += {
     'test-coroutine': [testblock],
     'test-aio': [testblock],
+    'test-aio-lost-wakeup': [testblock],
     'test-aio-multithread': [testblock],
     'test-throttle': [testblock],
     'test-thread-pool': [testblock],
diff --git a/tests/unit/test-aio-lost-wakeup.c b/tests/unit/test-aio-lost-wakeup.c
new file mode 100644
index 0000000000..495b566092
--- /dev/null
+++ b/tests/unit/test-aio-lost-wakeup.c
@@ -0,0 +1,65 @@
+/*
+ * Check that aio_notify() can still wake the main loop after a vCPU thread has
+ * run aio_poll() on the main loop's AioContext.
+ *
+ * A vCPU thread does that when a device model does synchronous block I/O, such
+ * as a write to pflash, while the main loop sleeps in ppoll().  To keep timing
+ * out of it, one thread plays both parts here, and polls the main loop's fds to
+ * see whether ppoll() would return.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+#include "qemu/osdep.h"
+#include "qapi/error.h"
+#include "qemu/aio.h"
+#include "qemu/main-loop.h"
+
+enum { MAX_FDS = 16, WAKE_TIMEOUT_MS = 1000 };
+
+static void nop(void *opaque)
+{
+}
+
+static void test_lost_wakeup(void)
+{
+    AioContext *ctx = qemu_get_aio_context();
+    GMainContext *main_context = g_main_context_default();
+    QEMUBH *bh = aio_bh_new(ctx, nop, NULL);
+    GPollFD fds[MAX_FDS];
+    int nfds, priority, timeout;
+
+    while (g_main_context_iteration(main_context, false)) {
+        /* Finish what initialization left to do */
+    }
+
+    /* The main loop prepares to sleep, and has no reason to wake */
+    g_assert_true(g_main_context_acquire(main_context));
+    g_main_context_prepare(main_context, &priority);
+    nfds = g_main_context_query(main_context, priority, &timeout, fds, MAX_FDS);
+    g_assert_cmpint(nfds, <=, MAX_FDS);
+    g_assert_cmpint(timeout, ==, -1);
+    g_assert_cmpint(g_poll(fds, nfds, 0), ==, 0);
+
+    /* Something notifies it, but a vCPU thread handles that first */
+    qemu_bh_schedule(bh);
+    g_assert_cmpint(g_poll(fds, nfds, WAKE_TIMEOUT_MS), >, 0);
+    aio_poll(ctx, true);
+
+    /* The main loop may have slept through that, but not through this */
+    qemu_bh_schedule(bh);
+    g_assert_cmpint(g_poll(fds, nfds, WAKE_TIMEOUT_MS), >, 0);
+
+    if (g_main_context_check(main_context, priority, fds, nfds)) {
+        g_main_context_dispatch(main_context);
+    }
+    g_main_context_release(main_context);
+    qemu_bh_delete(bh);
+}
+
+int main(int argc, char **argv)
+{
+    qemu_init_main_loop(&error_fatal);
+    g_test_init(&argc, &argv, NULL);
+    g_test_add_func("/aio/lost-wakeup", test_lost_wakeup);
+    return g_test_run();
+}
-- 
2.43.0


