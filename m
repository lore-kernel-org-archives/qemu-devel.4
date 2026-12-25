Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 965CE606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 25 Dec 2026 04:41:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=On3XDwS8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgx7B-000469-5C; Thu, 24 Dec 2026 23:41:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <temashking@foxmail.com>)
 id 1xgwPj-0007V8-On; Thu, 24 Dec 2026 22:56:19 -0500
Received: from xmbghk7.mail.qq.com ([43.163.128.47])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <temashking@foxmail.com>)
 id 1xgwPg-00039R-Tl; Thu, 24 Dec 2026 22:56:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
 s=s201512; t=1798170972;
 bh=7d++pYdpNPt4ni0xkNelP7scoIiTPX2KzZcs7qcmjYM=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=On3XDwS8grI7yN+VSB03VdBD1xElTzoPf1/pnO9GyM1734foLP7ULvGSqmaFR2aBY
 5bsS7zTIwCmuvNzVFl5OxCynsCBykWSgIq3uEj1bVuCkNPAH5JkV4oz3L21Ok3/xl7
 K8OhggOpQ4awn1wLNLXq7hieri9NIfbTfPz+ohjQ=
Received: from DESKTOP-LFLATRH.localdomain ([113.72.18.103])
 by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
 id C2587E5D; Fri, 25 Dec 2026 11:48:37 +0800
X-QQ-mid: xmsmtpt1798170527tjhavnwcu
Message-ID: <tencent_11423D466DF9F02A5DA66085760B7898600A@qq.com>
X-QQ-XMAILINFO: Nm45YswcjhU8FYe8KyVqoYHHSpSoSHMMdPvTkOrzYy86ee3CAb0ixMncwYQDYB
 Dprtie1DqA1FxSAv4oAidTi6ijp+aYJelUyH84fRVcs+Oh/GWO5ud3XUQoUM0dgzNQd10MpJqP6A
 2zFnbTRu3A6QpFsCm6wAuYSnxH32BAVBY/hSNXalk23tKsTTo/pIYnSm/Q3TlLonL+4xN7ORNYyD
 1euFdSFBQm5NcC4CAu8Hc2D4sjxXJI9mZRwafk+oE0OSgPo6BVXXIX1yclg7Ale0F+3IcybMut8S
 cFKKwSQB000tjNJmIcej01W0BB/3nb4yUJmmf/R1SMFJd27SiPoLlWeHKimcX8VM+dB650NVGXw8
 uBlR13++TKAoBKPG0CX/0som3XfJLrGScGKbyoGY7D4IS5AtEd2bKLa/t1os8m3lu8R1gcECk+nI
 ZksEgHZwF7Z2T+C46dPwFC/RgE8iQfiyWEcl/woRqzS2q1bFlFoGH/sMNoOmhnbkLQ87q6p39HJ2
 3JI9jXlFr0Gw1u0sltQog6DPgCRgFtHi8nguH3e96ir+m2OqWW0lTFOQ2XDFG75mk/SeC2knTsEf
 G2dmhJ0DqJ7aSZKeMh+EtHc2S0qh6tivnw1Gss+MIUSTzeY8PWJc9CmF+IQOEzrmJeI21xTnQSm5
 W7TBp3efbgR059dFl0B7G4rdJRnCpSiW4lfiS/RrK3fDsj7h4lS+WMI+2dcJrPWI7o1rBrE6IqIU
 4dphpo3SsjFqosldHx45aKCuq7EsmQf/J99eKqFyktSwdtmOwiwO2BYadZvqL5wYTYA6qfn6xvKx
 hl+Ovk/rYY4JAnRzsSfH5hN5X/k9PoZGMoEqD+3HccCgqsdXj1qHPKpNgEUPnjnPt10MYDZ7Xo6V
 JIfrZXxPjteAukoRM2BVM19TFo1aL/5AckhADQaFic+Na0yKFD9r7awAYnfV4GryU6jrbKLFD5tl
 yEp2gAlMX+7AXinjoyrN/82sgKgrty+QOtHIw+d0Ygu1LCt/lJPGsWXvX8zc6SevppuQVuUKysEb
 YFvxKuzlyCuisQF5IjMRtJuOHf1HUodvCf/MfUESXQrQIOQIYzkWbtv01EuahE/kH/MfLCdada2J
 Mx8VU/htbn7Sega51lpMBeY93yjaT5UPg80k3WvUt4AH3x8SLToh5CQYgLOTOr/13a0vUG
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Mig Yang <temashking@foxmail.com>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
 Kevin Wolf <kwolf@redhat.com>, Chao Liu <chao.liu.zevorn@gmail.com>,
 Bin Meng <bin.meng@processmission.com>,
 Tao Tang <tangtao1634@phytium.com.cn>, Mig Yang <temashking@foxmail.com>,
 qemu-stable@nongnu.org
Subject: [PATCH 1/2] util/main-loop: schedule qemu_notify_bh on iohandler_ctx
Date: Fri, 25 Dec 2026 11:48:33 +0800
X-OQ-MSGID: <741f002a3ffab73381231c5ddfa86a330734932d.1798167501.git.temashking@foxmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798167501.git.temashking@foxmail.com>
References: <cover.1798167501.git.temashking@foxmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=43.163.128.47;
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


