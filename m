Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 847AC606A333
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 10:18:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=bCHm92Cz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgJPz-0000aN-Ew; Wed, 23 Dec 2026 05:17:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <618c08a7f04aec42c5c3e95666a72bde411c5663@kylie.crudebyte.com>)
 id 1xgJPt-0000Vi-Qn
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 05:17:53 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <618c08a7f04aec42c5c3e95666a72bde411c5663@kylie.crudebyte.com>)
 id 1xgJPr-0006c2-Tg
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 05:17:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Cc:To:Subject:Date:From:References:In-Reply-To:
 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:Content-ID:
 Content-Description; bh=41tOnxqIw5Yo50JxJyIDfZLQjhMmnCf+E0JnwhdxOjg=; b=bCHm9
 2CzKMinDmnneLy5Cs41ti1TihEpAc5m3yHRyiPaIAvjYGMx6ffi8Q8wG4DwIOGg+VXVylNrjdRx9g
 YxtQNB4pthZUOaDtxWi1nBP/iWKlez7eOVKIzW9ddYVky9Ls9K03O1+f6J9bjooXNPWlCTVrqgrAN
 UFDpG+3yiNxj68iMUxFQxsKA9lSwXraCNK2/KnhLh7kYNPnQcpikmFKmqMa5Byd5v6r8AbcCVPGuC
 jTntFpzmelSyaTWPkDMs7ZDzJCRbdFuH/LGIdi3isYBU7/sf5sfhBBwUjo5Q5itHbKEShUnMP4qOM
 w/2IVPuLfGRafNDCITOuuYf0tGRzyFk51oxXgyi1+0AjzHz4/k3MbJY9fs2fDBiZnActpQA4/fgSu
 DvX3/VUhMnWnBstE6E8msIG8b25v9Z83e0E+jwFhpa6PPXYyP0CN5y8fkwykF6oRG/qKWZfBm/ByZ
 sdXjntI7QVh1pfg5zgR5JjnCu/tpBlF1pbXaCWvZKoTD2G7ZQm0fHqZnRTZShmE3fUcHjoo5Jp7/L
 wfycgXgY/XOLQPcywmsb9KtWXe+kHZthaQjAhaxbf8G1GEKlOf1SrKwoAKWoYblXQ9ZUrusj2vC1V
 sXHUALpdcpuU3pT9v1g7ruPWmfKcqwVzAWIMMXyrcI7hPgYyLjCbQAoIgmHq8s=;
Message-ID: <618c08a7f04aec42c5c3e95666a72bde411c5663.1798020584.git.qemu_oss@crudebyte.com>
In-Reply-To: <cover.1798020584.git.qemu_oss@crudebyte.com>
References: <cover.1798020584.git.qemu_oss@crudebyte.com>
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
Date: Wed, 23 Dec 2026 11:09:44 +0100
Subject: [PULL 4/8] libqos/virtio: add qvirtqueue_wait_next_used()
To: qemu-devel@nongnu.org
Cc: Greg Kurz <groug@kaod.org>,
 Richard Henderson <richard.henderson@linaro.org>
Received-SPF: pass client-ip=5.189.157.229;
 envelope-from=618c08a7f04aec42c5c3e95666a72bde411c5663@kylie.crudebyte.com;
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

Link: https://lore.kernel.org/qemu-devel/fa8910191d40e76a6efa17cb8876f86f98f395b5.1796153898.git.qemu_oss@crudebyte.com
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


