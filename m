Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F5E7606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 25 Dec 2026 04:45:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=Krtnvdtq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgxB1-0005Rz-2q; Thu, 24 Dec 2026 23:45:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <temashking@foxmail.com>)
 id 1xgxB0-0005Rn-4K; Thu, 24 Dec 2026 23:45:10 -0500
Received: from out203-205-221-155.mail.qq.com ([203.205.221.155])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <temashking@foxmail.com>)
 id 1xgxAx-0007f2-DQ; Thu, 24 Dec 2026 23:45:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
 s=s201512; t=1798173901;
 bh=7d++pYdpNPt4ni0xkNelP7scoIiTPX2KzZcs7qcmjYM=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=KrtnvdtqAUxrkzYjJUw/vPRMDD66UHmX+wcmoXIagMENWPfUlS40I10KaMEd/g7cW
 ikaQ3f00udKMsg5mmauzaIAldZIIHLg6e5ymmTkBvuQO6Ue76hHQIfCZHjgiQa0T67
 Y9gvwhz+Qi/PrUeAo9t4SpBxQkErGijmrkTX3QCw=
Received: from DESKTOP-LFLATRH.localdomain ([113.72.18.103])
 by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
 id B2A8BA99; Fri, 25 Dec 2026 12:44:42 +0800
X-QQ-mid: xmsmtpt1798173894t6gdxlm9p
Message-ID: <tencent_7E0F234CD7C7A0AD1CDEBDCB632CA36E0507@qq.com>
X-QQ-XMAILINFO: Mdj+JNnRVXRTu3uZpKy8bF9Pufe8AIvkYgF/K6lY1CSbPnnTp9rUA8V+ZZ5seV
 4pjwWMbt+jvgA5Tkck3QXpfQGoFLb5msOofN45vxUDke7aE8i3gRpF7D46F3P6fwYzpKZcu8D/S1
 MgvOrpbIyAJhBXbYtg3AA3sDRaoJkNOKT9aGoC49ScZRll0Cgn2USuEEB6v603Xn9+49bKOJi4lU
 rvkLr+5GW2JbTgiKzhZRJ0h+EZ8b6KKOmnwDmww1B+9/ftPxwiyriXYmkl8tyL5U6W1+OitAXDaR
 hUx7UnezFPA34YkYWqJy6cNIi+iSQyjbuPvt8nrtz8a21EdMVvmAUQ2PAlU9XyW8LI1mbs7kY9b+
 RyB3Yls00xzfWaCxL2/9o6B96GI+8gVAhLN7aWPjbHjFE51wQi16RCwzf4N5gk/I6VNBPHtGBBn6
 3KyMBaU2MoV0yayjAaYk6eSb88ynJrUzlwEe0Ix18eVzH8z7wkJVkvsdvTit3mV32V1jE8upqr/Y
 XhHdMOwmYN6QI4WOvBygfYQYTzlvYKITWTW4OJx2SdRas7KbXmgltmxEbxU/oyjBQW2k6xnpsHbF
 815hDQyo/UXZVe1jBbrvA7KxTnH3S4349Y9Gzm1JbD/BZZ92I8qtj9Ky2dIwsBJR3iGhZa5Lnxk+
 I3Aza0vm2ZPcwexnj5An8TOXyZN0EHYe+UwkPLVnTCwSqrchTDrIuDmomuLdgwh1F1DQ87EgezOV
 a3eANhs/bWBuOMvqLMT6hemLjez8Hnc9l1GfYI6ysQu3sE5sVQx9lcYbWa9gb6wOkWFlBYR3Pwty
 gDbsFbEhe8tb83H4tvJCXZ2QL19Q5K01XYU4ez4/n6a1jT6rRUnIsAIQ3LyrMENV/e2W4eupYER9
 BmQMd01P5O+098Hvr+DNG3IIJJIL6PLaOQmIaDLdghkEwN1vS4ZfIXycK1MbR9H+5DzEcpOYHXLQ
 yYnesY5c1g39WKOFibPYsbJx/z7bqAWhmx7B9WvfzoKn5t2PKhBiDxsyImnfvkheZbxNLPRMTrQj
 qqs44j96oyAkSn8iWTO+kW5AOMtcTSUQTb044D5VfnOrzQJecc1IutfTPISZ12LuJJ+3EO0BEjWQ
 E7fowhk0lJsZhKMJy5xZ2wIvHJc+8UeDOWANkvpzv/CIpfZ4hrW/I4SvUTpNhUlI8GtS+O8PV4CU
 Y/Fkoym77C54vKnBN1RGjKevjYvPRUKGooVns=
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Mig Yang <temashking@foxmail.com>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
 Kevin Wolf <kwolf@redhat.com>, Chao Liu <chao.liu.zevorn@gmail.com>,
 Bin Meng <bin.meng@processmission.com>,
 Tao Tang <tangtao1634@phytium.com.cn>, Mig Yang <temashking@foxmail.com>,
 qemu-stable@nongnu.org
Subject: [PATCH 1/2] util/main-loop: schedule qemu_notify_bh on iohandler_ctx
Date: Fri, 25 Dec 2026 12:44:37 +0800
X-OQ-MSGID: <741f002a3ffab73381231c5ddfa86a330734932d.1798167501.git.temashking@foxmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798167501.git.temashking@foxmail.com>
References: <cover.1798167501.git.temashking@foxmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=203.205.221.155;
 envelope-from=temashking@foxmail.com; helo=out203-205-221-155.mail.qq.com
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

qemu_notify_event() is meant to wake main_loop_wait(), but
qemu_notify_bh is currently attached to qemu_aio_context.  When another
thread (such as a vCPU performing synchronous block I/O) calls
aio_poll(qemu_aio_context, true) while the main loop is entering
main_loop_wait(), that thread can dispatch qemu_notify_bh and consume
qemu_aio_context's wakeup before main_loop_wait() sleeps.  A newly armed
timer or other main-loop event can then be missed indefinitely.

Create qemu_notify_bh on iohandler_ctx instead, which is polled by
main_loop_wait() via g_main_context_default() and not polled by
aio_poll(qemu_aio_context, ...), and guard qemu_notify_event() on
qemu_notify_bh directly.

Fixes: edec47cfef96 ("main-loop: fix qemu_notify_event for aio_notify optimization")
Cc: qemu-stable@nongnu.org
Signed-off-by: Mig Yang <temashking@foxmail.com>
---
 util/main-loop.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/util/main-loop.c b/util/main-loop.c
index e59af0e270..012fd7aa73 100644
--- a/util/main-loop.c
+++ b/util/main-loop.c
@@ -182,7 +182,7 @@ AioContext *qemu_get_aio_context(void)
 
 void qemu_notify_event(void)
 {
-    if (!qemu_aio_context) {
+    if (!qemu_notify_bh) {
         return;
     }
     qemu_bh_schedule(qemu_notify_bh);
@@ -207,7 +207,6 @@ int qemu_init_main_loop(Error **errp)
         return -EMFILE;
     }
     qemu_set_current_aio_context(qemu_aio_context);
-    qemu_notify_bh = qemu_bh_new(notify_event_cb, NULL);
     gpollfds = g_array_new(FALSE, FALSE, sizeof(GPollFD));
     src = aio_get_g_source(qemu_aio_context);
     g_source_set_name(src, "aio-context");
@@ -217,6 +216,8 @@ int qemu_init_main_loop(Error **errp)
     g_source_set_name(src, "io-handler");
     g_source_attach(src, NULL);
     g_source_unref(src);
+    qemu_notify_bh = aio_bh_new(iohandler_get_aio_context(),
+                                notify_event_cb, NULL);
     return 0;
 }
 
-- 
2.43.0


