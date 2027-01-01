Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECA8E606A684
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 20:17:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=K+7HiuNA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjj2k-0004yg-7q; Fri, 01 Jan 2027 15:16:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <39ef24fe7abf1191b174563db5ccbef74f898e12@kylie.crudebyte.com>)
 id 1xjj2i-0004yL-Fo
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:16:04 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <39ef24fe7abf1191b174563db5ccbef74f898e12@kylie.crudebyte.com>)
 id 1xjj2g-0006ll-PP
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:16:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Cc:To:Subject:Date:From:References:In-Reply-To:
 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:Content-ID:
 Content-Description; bh=sMsOCYiHV9nKBhEDYB59+ljnivB2Nef7oJaaZzlyFZM=; b=K+7Hi
 uNA5m1sRLMhxHOXprH+0AMW2rmCskkkMPS8C7rXm0mbFcMA5+eUi9dxGSdh0XD9ze/S2qShCLwZws
 6/9+QUJLs8mqccroip2pXN5ZSZ2FV9mAjuY7e6q1M+4oYwv3nWayr9jlwg8sX6rYedyk5UFaR7edG
 XJ/32F5HGk4EjkCOsnFolvf61ljcjjAnqa/KM+HZNmX8BFOr8N9Q64AjPpmh1WjplJ54opWveY1ZG
 SGMARV3dfiO9IHw/BEKevnOiFK1Il+guV/CgKJMHmdqShNfFHUNK2AMblYNh1hxNsyC8osx6vNbGB
 vF7Di2qPW4/JIBZmhrYj6TQgsjANAFnu8fx6dgTi7vgvI4/5YL52bFYy5qs0BcjK1wouRjgrvC6Uo
 MSZCUxydTbsKATrEzgs5E5oNOZ6K6SO/9jMZeWIOipD6HIvmzufMl1AdWEwJMhBQu4+3QkbNXU8Yw
 24uIlCxbBZQibpViKoQqyWOaUmTwqdHC5juw3Pw7P/vyxD2+CyD8fdbYqIIxeZS+NrXwfjfRIdaDp
 NewG7Wf7eOywUoKrVrEmXQ5YvD6grrnswSfU+d9qFyix8+AAICly+2okxUnwlF+THlSuxNzY7LIUI
 wPBRT5PtjHF3H2boU6spRHSIEtkBcNj3fzVtP3GZT4MDJwkKSXuLz+fKq2onck=;
Message-ID: <39ef24fe7abf1191b174563db5ccbef74f898e12.1798833218.git.qemu_oss@crudebyte.com>
In-Reply-To: <cover.1798833218.git.qemu_oss@crudebyte.com>
References: <cover.1798833218.git.qemu_oss@crudebyte.com>
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
Date: Fri, 1 Jan 2027 20:50:45 +0100
Subject: [PATCH v4 03/13] libqos/virtio: add qvirtqueue_wait_next_used()
To: qemu-devel@nongnu.org
Cc: Greg Kurz <groug@kaod.org>, Fabiano Rosas <farosas@suse.de>,
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Abdul Wahid Khan <wahidzk0091@gmail.com>
Received-SPF: pass client-ip=5.189.157.229;
 envelope-from=39ef24fe7abf1191b174563db5ccbef74f898e12@kylie.crudebyte.com;
 helo=kylie.crudebyte.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

qvirtio_wait_used_elem() only waits for a specific used ring element
and aborts if a different one completes first, while
qvirtqueue_get_buf() only checks for a ready element without waiting.

Therefore add qvirtqueue_wait_next_used(), which waits until the
device makes at least one element available in the used ring and
consumes it, regardless of which request it belongs to. It fails if
the waiting time exceeded the passed timeout.

This is a preparatory patch. This new function will be used by the
subsequently added 9p test case, which collects multiple pending
responses without any assumption about their arrival order.

Signed-off-by: Christian Schoenebeck <qemu_oss@crudebyte.com>
---
 tests/qtest/libqos/virtio.c | 31 +++++++++++++++++++++++++++++++
 tests/qtest/libqos/virtio.h |  3 +++
 2 files changed, 34 insertions(+)

diff --git a/tests/qtest/libqos/virtio.c b/tests/qtest/libqos/virtio.c
index a2b69c9e92..b9e8f6e89c 100644
--- a/tests/qtest/libqos/virtio.c
+++ b/tests/qtest/libqos/virtio.c
@@ -219,6 +219,9 @@ uint8_t qvirtio_wait_status_byte_no_isr(QTestState *qts, QVirtioDevice *d,
  * @timeout_us: How many microseconds to wait before failing
  *
  * This function waits for the next completed request on the used ring.
+ *
+ * Unlike qvirtqueue_wait_next_used(), this function is not order-agnostic,
+ * instead it assumes the next element to match the expected passed @desc_idx.
  */
 void qvirtio_wait_used_elem(QTestState *qts, QVirtioDevice *d,
                             QVirtQueue *vq,
@@ -241,6 +244,34 @@ void qvirtio_wait_used_elem(QTestState *qts, QVirtioDevice *d,
     }
 }
 
+/*
+ * qvirtqueue_wait_next_used:
+ * @desc_idx: A pointer that is filled with the vq->desc[] index of the
+ *            consumed element, may be NULL
+ * @len: A pointer that is filled with the length written into the
+ *       buffer (may be NULL)
+ * @timeout_us: How many microseconds to wait before failing
+ *
+ * Wait until the device makes at least one element available in the
+ * virtqueue's used ring, and consume it, no matter to which request it
+ * belongs to.
+ *
+ * This is the order-agnostic counterpart of qvirtio_wait_used_elem().
+ */
+void qvirtqueue_wait_next_used(QTestState *qts, QVirtQueue *vq,
+                               uint32_t *desc_idx, uint32_t *len,
+                               gint64 timeout_us)
+{
+    gint64 start_time = g_get_monotonic_time();
+
+    for (;;) {
+        if (qvirtqueue_get_buf(qts, vq, desc_idx, len)) {
+            return;
+        }
+        g_assert(g_get_monotonic_time() - start_time <= timeout_us);
+    }
+}
+
 void qvirtio_wait_config_isr(QVirtioDevice *d, gint64 timeout_us)
 {
     d->bus->wait_config_isr_status(d, timeout_us);
diff --git a/tests/qtest/libqos/virtio.h b/tests/qtest/libqos/virtio.h
index 2299a86802..89bc2fbed5 100644
--- a/tests/qtest/libqos/virtio.h
+++ b/tests/qtest/libqos/virtio.h
@@ -125,6 +125,9 @@ void qvirtio_wait_used_elem(QTestState *qts, QVirtioDevice *d,
                             uint32_t desc_idx,
                             uint32_t *len,
                             gint64 timeout_us);
+void qvirtqueue_wait_next_used(QTestState *qts, QVirtQueue *vq,
+                               uint32_t *desc_idx, uint32_t *len,
+                               gint64 timeout_us);
 void qvirtio_wait_config_isr(QVirtioDevice *d, gint64 timeout_us);
 QVirtQueue *qvirtqueue_setup(QVirtioDevice *d,
                              QGuestAllocator *alloc, uint16_t index);
-- 
2.47.3


