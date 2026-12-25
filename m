Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7670606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 25 Dec 2026 04:41:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=TUxfgN7q
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgx7A-00044x-U6; Thu, 24 Dec 2026 23:41:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <temashking@foxmail.com>)
 id 1xgwLt-0002E5-Oo
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 22:52:24 -0500
Received: from xmbghk7.mail.qq.com ([43.163.128.43])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <temashking@foxmail.com>)
 id 1xgwLr-00084h-IH
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 22:52:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
 s=s201512; t=1798170736;
 bh=DjJ8ZrziUBMg/RSXXbATciI0AULT/Uuak2dDC1jUp9I=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=TUxfgN7qMDWvqA+QsQNmilzPZR6DZMuUThyvh/YbqXCqQ3XRYFhww03VV0iYaOMd3
 AyqoYRSWhR04QamP/D2/qhD83HwCSHjw0kahgLiE5TqXwiboheyUPtelVC280Pt/2e
 XuQFiUhevZ4bS5IQm/fT3nxVRpLelUz9OV8EzP8U=
Received: from DESKTOP-LFLATRH.localdomain ([113.72.18.103])
 by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
 id C2587E5D; Fri, 25 Dec 2026 11:48:37 +0800
X-QQ-mid: xmsmtpt1798170534t9nz07eyw
Message-ID: <tencent_553DDE824B0A2CC7EE2D8F1ACCA0478F2D07@qq.com>
X-QQ-XMAILINFO: MJaTj6odSZT1fUmfp0leRV5RXXDgs/9qOVPtn9ym413WK01f0y3gD4zZFmcSbu
 SkNlRPb8+n+o58kN5iluhGbcx6YUacMTS6IqQeP2o3kW4F2HRRmboNEzYMjaIuEBjGxDC7D/GGan
 hNSdUFDIh4Wto15p75ers3wthNMnalaQkR45ncS+e2LU24yAWl47V8nOIveLl/7b9dOVHF426XQM
 gMJpEUZpLGz/GQA/PvMeZ5K7pXCWnUahM4zRIgRgyqLhQmlLUjr/8AL7IAtOX40KMYH9rHZqISzj
 Wid7kLCefwtA3bHKdcU8DPsr7UCq1eBTHj54idIfu/z8lEOgmyOFeSRjBWTDhjTlc96LsItJFVHI
 KakkGi5Ne38zD9+1S9ifNvzrkIta4AeVhsdIEnfaVfhCVGEiMtcd4r0rlyMT+HnfOZ5U8fkooieE
 xlbHJpXY4nzu2YVU3Zprn1M72xkRzZ/o70do8mlt16itvE8Ro8o4Ktn39qlSIvHkKFE4eRgtBKWW
 76ncaXz21i9dSaF8EkQRn3AdB233IHWlCRfCeetEseQJnoBGvDAmbDManBMXKJOs0Vf7F1wLLo8j
 xM9YvlSSBq9FYltxpOVv2b0zF24HtOJQpsiRXp9127zi/f8+DC78HbjS1vkCTad07+0uQh2syczt
 LrNP1H69vHBnerBK9heQSO+jE/Z9XXBAQU5Bc2Gw3bDoKlWyBrug0CMg8OxlnUe2+p3Rmp0ZHd3Z
 zQZAK91288ewlQ9zT6czhoehKKQvmxP7uQX+Rw7mnuLlEnp8iczKr7GedO+S4Ac0TimUUgoo+uGJ
 nMXd0kg0Np2NfQSXEHzDPCSXPPdTLHLsCUkiAz2m34WcOC/tgSinCAFyAS2zjaSuDTpy0W0Ad/kK
 c/pHBFkKTGaLToPp8gt3vdALoX5ktOIIJX1BVF0BFtzBrVdirZ6xlIPGnqb8SNdpT0S9HhPZ6DPo
 qf15noY5e2GjWx3Vvoxy5qkbQLMZ7yOiZmHVvaa/pq3+eONtadgusmPEMn/V9wsKNWfczXqeR7Oi
 MAL8O71C26zP3b3FIEewGumL7FMpSR1Zbb8gT3f9fT0sIR0iZJinfzUYyB/d9k2zKufWcPCHCVbx
 vZCC6i3eXZlKtRV01+ndlyo3YBeQ==
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Mig Yang <temashking@foxmail.com>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
 Kevin Wolf <kwolf@redhat.com>, Chao Liu <chao.liu.zevorn@gmail.com>,
 Bin Meng <bin.meng@processmission.com>,
 Tao Tang <tangtao1634@phytium.com.cn>, Mig Yang <temashking@foxmail.com>
Subject: [PATCH 2/2] tests/unit/test-aio: test qemu_notify_event() vs
 aio_poll()
Date: Fri, 25 Dec 2026 11:48:34 +0800
X-OQ-MSGID: <524306f98c1946d9eae22b7bb3cbff1b1bdc8fab.1798167501.git.temashking@foxmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798167501.git.temashking@foxmail.com>
References: <cover.1798167501.git.temashking@foxmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=43.163.128.43;
 envelope-from=temashking@foxmail.com; helo=xmbghk7.mail.qq.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 24 Dec 2026 23:41:06 -0500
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a regression test verifying that calling aio_poll() on
qemu_get_aio_context() does not consume a wakeup scheduled by
qemu_notify_event(), both before g_main_context_prepare() and after
prepare/query has armed notify_me on the main GMainContext GSources.

Signed-off-by: Mig Yang <temashking@foxmail.com>
---
 tests/unit/test-aio.c | 53 +++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)

diff --git a/tests/unit/test-aio.c b/tests/unit/test-aio.c
index b3ca4d8a59..e2cd6e8cd5 100644
--- a/tests/unit/test-aio.c
+++ b/tests/unit/test-aio.c
@@ -830,6 +830,57 @@ static void test_worker_thread_co_enter(void)
     g_assert(!aio_poll(ctx, false));
 }
 
+static void test_source_notify_event_aio_poll(void)
+{
+    GMainContext *main_ctx = g_main_context_default();
+    g_autoptr(GArray) pollfds = g_array_new(FALSE, FALSE, sizeof(GPollFD));
+    gint max_priority = 0;
+    gint timeout = 0;
+    gint nfds;
+
+    while (g_main_context_iteration(main_ctx, false)) {
+    }
+    g_assert(!aio_poll(ctx, false));
+
+    /*
+     * qemu_notify_event() wakes main_loop_wait() via g_main_context_default().
+     * Polling qemu_aio_context directly must not consume that wakeup.
+     */
+    qemu_notify_event();
+    g_assert(!aio_poll(ctx, false));
+    g_assert(g_main_context_iteration(main_ctx, false));
+    g_assert(!g_main_context_iteration(main_ctx, false));
+
+    /*
+     * Simulate os_host_main_loop_wait() after prepare/query has armed
+     * notify_me on its GSources, followed by another thread calling
+     * qemu_notify_event() and aio_poll(qemu_get_aio_context(), ...).
+     * The main-loop wakeup fd must remain ready for g_poll().
+     */
+    g_assert(g_main_context_acquire(main_ctx));
+    g_assert(!g_main_context_prepare(main_ctx, &max_priority));
+
+    nfds = g_main_context_query(main_ctx, max_priority, &timeout, NULL, 0);
+    do {
+        g_array_set_size(pollfds, nfds);
+        nfds = g_main_context_query(main_ctx, max_priority, &timeout,
+                                    &g_array_index(pollfds, GPollFD, 0),
+                                    pollfds->len);
+    } while (nfds > (gint)pollfds->len);
+
+    qemu_notify_event();
+    g_assert(!aio_poll(ctx, false));
+
+    g_assert_cmpint(g_poll(&g_array_index(pollfds, GPollFD, 0), nfds, 0),
+                    >, 0);
+    g_assert(g_main_context_check(main_ctx, max_priority,
+                                  &g_array_index(pollfds, GPollFD, 0), nfds));
+    g_main_context_dispatch(main_ctx);
+    g_main_context_release(main_ctx);
+
+    g_assert(!g_main_context_iteration(main_ctx, false));
+}
+
 /* End of tests.  */
 
 int main(int argc, char **argv)
@@ -869,5 +920,7 @@ int main(int argc, char **argv)
     g_test_add_func("/aio-gsource/event/wait/no-flush-cb",  test_source_wait_event_notifier_noflush);
     g_test_add_func("/aio-gsource/event/flush",             test_source_flush_event_notifier);
     g_test_add_func("/aio-gsource/timer/schedule",          test_source_timer_schedule);
+    g_test_add_func("/aio-gsource/notify-event/aio-poll",
+                    test_source_notify_event_aio_poll);
     return g_test_run();
 }
-- 
2.43.0


