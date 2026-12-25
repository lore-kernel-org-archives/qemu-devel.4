Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F511606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 25 Dec 2026 04:45:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=CLMATF6D
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgxBO-0005tJ-GB; Thu, 24 Dec 2026 23:45:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <temashking@foxmail.com>)
 id 1xgxBN-0005sz-PG
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 23:45:33 -0500
Received: from out203-205-221-192.mail.qq.com ([203.205.221.192])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <temashking@foxmail.com>)
 id 1xgxBL-0007qm-CG
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 23:45:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
 s=s201512; t=1798173907;
 bh=DjJ8ZrziUBMg/RSXXbATciI0AULT/Uuak2dDC1jUp9I=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=CLMATF6DDwfTTbr+2xoHDmI/dveg4Gd3vcxXNsIQKQdhSHhZ7Y8rzlrpX5f+TilYw
 MvFiSGzVq3BduaDJyTjEzvx26CqEwmINBi6hR1YoSZKKb7s9N/LoboLkn/yXvAAAz5
 x0G5Ij4nISY0ojC3g72m2LiOZP6cWqpn3dxyqOl8=
Received: from DESKTOP-LFLATRH.localdomain ([113.72.18.103])
 by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
 id B2A8BA99; Fri, 25 Dec 2026 12:44:42 +0800
X-QQ-mid: xmsmtpt1798173899tml9jsc25
Message-ID: <tencent_DF13D3F3D169AB84F7E3B21A8BAF9BCAA305@qq.com>
X-QQ-XMAILINFO: M0yQCYO1Pk4BLp7xjHBQcWAklIRhY2gctCoktTV+wWjuIWJuI9+VSWTtLXhVs8
 wN7ebKsrHp6r25MZcN4bEyE87lyd45ffHqAy39v1BsuzJHTmtCcw8DEdIeZqiL0rCaqbHpxbFNjj
 9whHXywIa0heqjKErHuHhsT4q40nqp2wzzPPjc4vyEHvq9M+wcSXZEZD2p/crl5ULWVvZtcYUS4w
 FmsDi+IhtGdkRkc92o+dMtcnuO5PiBvbC0j6BAEisIJC5lEodx9gOxBZ/aANaNdW5PLKrpJMibzK
 6hBuzNoTKOx0Cpg3b75yY/o0fLQEnib+YS+JGrMSZF8cXfc3/x8m1xedYZ1/q9FmQAzbQJxzVqQH
 Nc64iuYA8MA9Rlo71y1mtCgbEtt6Lq/aFC7GSCvBAQrD4m5xMiAVx9FE5OB3bthnxaWkIbApNcMO
 FDlvZnRNLjSahEpHAtSMKmtQJQ8x/vU4ajqOzCBcyCJFHt2gUNdGrBRbfOHCOcV8y4PtVVFjmvab
 vOKkRObXyV65E3l5GkKjt7kAa1DxH6mza2Tu0slzRpT1wLpClcrz3mkv/gZuPYKGdo56jwik/hXk
 Qa3gshvbzKG97PuNtplTPb1J0Tje1hSKw7cNCKxDhsCQq2oNTCWDMXd37XjFLJsV32DEIvFQahp5
 tcsYJXBDsz73NffSQ9m9lyIJB1Aj0zrzXjyd+SkS0YJu9erV88C/TXdBwTI7y/7gIQZvm172dLHm
 02TcS8nBHHQSG9/6BaR51Te7hhDqtHMF0z8dSCqv617pF8PXxh7qXzJoQR3/1zQ5Libg40U0wsFj
 R0/rH06HY35syi+6pQFkYfLv6KU+gi9hkM8x2qLUBTLY/aZ61HcHIhkGM8UxTc+WxGfL4zwUzS8a
 WQZH6/6xiDK68niJPeCCpDJC7pKBwh8k8Md2DWRdKQBhrFtxRQDp15bkDRZcOYmWpnp3biJ0uQwX
 hP0HQO/xHreoMY2iRM73iSfLUCbkh6I1Sp09gOTLe9B7/gQHHNinhNcXrr+oJGKf3me0d8/IPazK
 1xitXDwQvXyOnUSekWI3r77LAMgqamEWbhbjVl23mtWDi5qF5QNS6ygZXMkOuq460jCyUdn1mkjH
 L+azZVi059U3C2owxGs3jjDnsTrOYIiIHWzt3Aw+/uF3yTREeVZwtCDxY5f9tbIFEQm/xj
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Mig Yang <temashking@foxmail.com>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
 Kevin Wolf <kwolf@redhat.com>, Chao Liu <chao.liu.zevorn@gmail.com>,
 Bin Meng <bin.meng@processmission.com>,
 Tao Tang <tangtao1634@phytium.com.cn>, Mig Yang <temashking@foxmail.com>
Subject: [PATCH 2/2] tests/unit/test-aio: test qemu_notify_event() vs
 aio_poll()
Date: Fri, 25 Dec 2026 12:44:38 +0800
X-OQ-MSGID: <524306f98c1946d9eae22b7bb3cbff1b1bdc8fab.1798167501.git.temashking@foxmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798167501.git.temashking@foxmail.com>
References: <cover.1798167501.git.temashking@foxmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=203.205.221.192;
 envelope-from=temashking@foxmail.com; helo=out203-205-221-192.mail.qq.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HELO_STATIC_HOST=-0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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


