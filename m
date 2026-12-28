Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2630C606A31F
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 11:03:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=uOwqxLCI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xi8VB-0000N3-0u; Mon, 28 Dec 2026 06:02:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <51a8a19db5dfa07f1b23aa11ae68e3f5c636bf96@kylie.crudebyte.com>)
 id 1xi8VA-0000LB-Ax
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 06:02:52 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <51a8a19db5dfa07f1b23aa11ae68e3f5c636bf96@kylie.crudebyte.com>)
 id 1xi8V8-0002Fn-OT
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 06:02:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Cc:To:Subject:Date:From:References:In-Reply-To:
 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:Content-ID:
 Content-Description; bh=7NaeaS+zSnSXMQOSXB9G5wEBAXG/o0dJASspgpdzCKw=; b=uOwqx
 LCIqIl1Qqzgy57lAW4Nr/fjC1MG+PC/G8SYMc61uQ4V/Q7Nb7Hl6jVUoyUcbpjGJ1i9eX9G0PugHW
 yhB5v3EjZCflfTa6axx5qrmkE4u4wuc6vo+7lMmeaxAYLUrXbiEfD0ZBFhGKZPLbQVf19zdkJPKJX
 pbFb7i51KmlcPKxyygF6OGxlWkNcJVChRvzFMA59Jv2VfqcXrxWO1YmWcHqC2izT+jNHqNm8D9JcU
 SieLOj1jZtDmpzeWFWrmAlr4l3XBLvYAvCblnvpPI5yKw75H9ARYbRyOHbh6l1tetkkLPn6P5LmTv
 prKhl/d6kLqnF9zpYnbsD/8/MwEnql5/fRTX1KwVgYAXQ12CCIvhYRAbtgowCYpSg7yucR/co6Yul
 4+98/itraaTc3WUjyH4fU+xwP+N3o+Hw60P2xX0Ijy9M/3M7XuEKYtJYAGmHi+x4bYsFX2m4Fdde1
 v+wRoejWsW8V5ALWMZjzicWMoui4Vk33CT7u0JnIIaG2UtRYK9G1KO1fEMmIp2JdBCDYqys0Tsuhq
 w7S5FGHqYwKSzRJKNfzvrN3s6hPM4HceDpm/tEiftHZJprq+NXh4xJHNf9GdbE3+pSn8XQ9ZOHX/p
 NBCdn6ysnWSMgS2Ayvqrzo3uIJhI3JVKhmi9S5QFyhU+8q4Dxyd+Z2Ky+lfJkE=;
Message-ID: <51a8a19db5dfa07f1b23aa11ae68e3f5c636bf96.1798454312.git.qemu_oss@crudebyte.com>
In-Reply-To: <cover.1798454312.git.qemu_oss@crudebyte.com>
References: <cover.1798454312.git.qemu_oss@crudebyte.com>
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
Date: Mon, 28 Dec 2026 11:33:31 +0100
Subject: [PATCH v3 7/8] tests/9p-client: add v9fs_resp_pop_next_hdr()
To: qemu-devel@nongnu.org
Cc: Greg Kurz <groug@kaod.org>
Received-SPF: pass client-ip=5.189.157.229;
 envelope-from=51a8a19db5dfa07f1b23aa11ae68e3f5c636bf96@kylie.crudebyte.com;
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

Add function v9fs_resp_pop_next_hdr() to pop the next response header.

It waits for and consumes the next response that 9p server makes
available on the client's virtqueue, whatever request it belongs to,
and returns a copy of that response's 9p header (size, id, tag).

This is a preparatory patch. This new function will be used by the
subsequently added 9p test case, which handles two pending responses
and must not make any assumption about their order of arrival, as
the exact order is 9p server internal implementation detail that the
test case should be agnostic about.

Signed-off-by: Christian Schoenebeck <qemu_oss@crudebyte.com>
---
 tests/qtest/libqos/virtio-9p-client.c | 49 +++++++++++++++++++++++++++
 tests/qtest/libqos/virtio-9p-client.h |  1 +
 2 files changed, 50 insertions(+)

diff --git a/tests/qtest/libqos/virtio-9p-client.c b/tests/qtest/libqos/virtio-9p-client.c
index 6fad275c96..2b4ffb51d5 100644
--- a/tests/qtest/libqos/virtio-9p-client.c
+++ b/tests/qtest/libqos/virtio-9p-client.c
@@ -264,6 +264,55 @@ void v9fs_req_wait_for_reply(P9Req *req, uint32_t *len)
                            QVIRTIO_9P_TIMEOUT_US);
 }
 
+/*
+ * Consume the next response that the 9p server makes available on
+ * this client's virtqueue, regardless of the order in which the
+ * related requests were sent or completed.
+ *
+ * Returns a copy of the response's 9p header (size, id, tag).
+ *
+ * Only the response's header is read here, not the entire response body.
+ */
+P9Hdr v9fs_resp_pop_next_hdr(QVirtio9P *v9p)
+{
+    QTestState *qts = global_qtest;
+    uint64_t desc, resp;
+    uint32_t head;
+    uint16_t next, flags;
+    P9Hdr hdr;
+
+    qvirtqueue_wait_next_used(qts, v9p->vq, &head, NULL,
+                              QVIRTIO_9P_TIMEOUT_US);
+
+    /*
+     * Resolve the chain's response buffer: this client always passes
+     * requests as two chained, non-indirect descriptors, of which the
+     * second is the device-writable one (see v9fs_req_enqueue())
+     */
+    desc = v9p->vq->desc + (sizeof(struct vring_desc) * head);
+    flags = qvirtio_readw(v9p->vdev, qts,
+                          desc + offsetof(struct vring_desc, flags));
+    g_assert(flags & VRING_DESC_F_NEXT);
+    g_assert(!(flags & (VRING_DESC_F_WRITE | VRING_DESC_F_INDIRECT)));
+    next = qvirtio_readw(v9p->vdev, qts,
+                         desc + offsetof(struct vring_desc, next));
+
+    desc = v9p->vq->desc + (sizeof(struct vring_desc) * next);
+    flags = qvirtio_readw(v9p->vdev, qts,
+                          desc + offsetof(struct vring_desc, flags));
+    g_assert(flags & VRING_DESC_F_WRITE);
+    g_assert(!(flags & VRING_DESC_F_INDIRECT));
+    resp = qvirtio_readq(v9p->vdev, qts, desc);
+
+    qtest_memread(qts, resp, &hdr, sizeof(hdr));
+    hdr.size = ldl_le_p(&hdr.size);
+    hdr.tag = lduw_le_p(&hdr.tag);
+    g_assert_cmpuint(hdr.size, >=, sizeof(hdr));
+    g_assert_cmpuint(hdr.size, <=, P9_MAX_SIZE);
+
+    return hdr;
+}
+
 void v9fs_req_recv(P9Req *req, uint8_t id)
 {
     P9Hdr hdr;
diff --git a/tests/qtest/libqos/virtio-9p-client.h b/tests/qtest/libqos/virtio-9p-client.h
index 28dec08d85..8236c11ec4 100644
--- a/tests/qtest/libqos/virtio-9p-client.h
+++ b/tests/qtest/libqos/virtio-9p-client.h
@@ -705,6 +705,7 @@ P9Req *v9fs_req_init(QVirtio9P *v9p, uint32_t size, uint8_t id,
                      uint16_t tag);
 void v9fs_req_send(P9Req *req);
 void v9fs_req_wait_for_reply(P9Req *req, uint32_t *len);
+P9Hdr v9fs_resp_pop_next_hdr(QVirtio9P *v9p);
 void v9fs_req_recv(P9Req *req, uint8_t id);
 void v9fs_req_free(P9Req *req);
 void v9fs_rerror(P9Req *req, uint32_t *err);
-- 
2.47.3


