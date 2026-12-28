Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F116B606A31F
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 11:03:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=SPzCtLyJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xi8Ux-00008f-Il; Mon, 28 Dec 2026 06:02:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <5017f999ee8d91e24d0bea9217c44d754a8802d8@kylie.crudebyte.com>)
 id 1xi8Uv-00008D-TL
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 06:02:37 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <5017f999ee8d91e24d0bea9217c44d754a8802d8@kylie.crudebyte.com>)
 id 1xi8Uu-0008Nn-4D
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 06:02:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Cc:To:Subject:Date:From:References:In-Reply-To:
 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:Content-ID:
 Content-Description; bh=SaKaZnSIss+ub3Y8WZPBroBWFktX7xPOyGpCqfC5j6I=; b=SPzCt
 LyJbIDqlxPheISqzqvY6YNisb0yKa6r0HaXic8Qr1XgdfvcG/7la0XuybVsVsVDUJiPrxkmsckzqL
 xI3u7Bryi8TNV+mBuYcH8LCeP1T6fMvFyDl1iukaDL1a89m6Kw9mWCwc6Hjq9EaSZ0dLd/pyoWz5G
 4Mdiu8OsVHRxXSaQl5wxQwbPhi2LxVpZoA0e4Fg/zc1XxHuqd1zn4/yn42sAAMQdd9qQY44uJmoaj
 1SYW3h0CLjge5NuzSbldS8eJQ0YWcIQTJu2LU7zlHYOSvtEtOs2pLTRS2CQxQc8gOFzPHDuCdnX4M
 ATHDR6LPW8NTSPHJVLnnSfggD8UaADVbr5Zqq93/InnWgR01qs5x60z5/9GuJUyZSIktTJaChWvkG
 naS0BKoYN77l9MICxdU+vbH+2auoZc15u6TRBwr+JfS0Tquq8675T7fKlvNdV1HLkWAzmnqfs/t09
 qSXtyunIf918232gunoTIaRRKfES4NOWMeyP0nSKrNRS14iH2yVaAhWDuM0EttHYSH/fAmWEmoyzM
 UtJRU28FaDq/x8ie0/Z+SCtqyDRVaMeW7AfkwvRTdNV7rSitHfn9x5ag368uPIpFXCzKuNAdG/Jx2
 bmPbfYMrA3xHWRcWttZB63yGcZ81GVkdT3BZ0OIL5t/ksN+eenhG/225v3yvIo=;
Message-ID: <5017f999ee8d91e24d0bea9217c44d754a8802d8.1798454312.git.qemu_oss@crudebyte.com>
In-Reply-To: <cover.1798454312.git.qemu_oss@crudebyte.com>
References: <cover.1798454312.git.qemu_oss@crudebyte.com>
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
Date: Mon, 28 Dec 2026 11:33:26 +0100
Subject: [PATCH v3 5/8] tests/9p-client: add ability to schedule requests
 without notifying
To: qemu-devel@nongnu.org
Cc: Greg Kurz <groug@kaod.org>
Received-SPF: pass client-ip=5.189.157.229;
 envelope-from=5017f999ee8d91e24d0bea9217c44d754a8802d8@kylie.crudebyte.com;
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

Add a 'noSend' field to TLOpenOpt and TXattrCreateOpt: if set, such
9p requests are written into the virtqueue's available ring as usual,
which makes them available to the device, however the device (i.e.
9p server) is not notified about the new virtio descriptors (new 9p
requests) yet.

This change allows to send multiple 9p requests simultaneously,
needed by the subsequently added 9p test case.

Since .noSend implies that server did not process the 9p request yet,
it therefore behaves similar to .requestOnly by returning immediately
without waiting for a reply.

Signed-off-by: Christian Schoenebeck <qemu_oss@crudebyte.com>
---
 tests/qtest/libqos/virtio-9p-client.c | 37 ++++++++++++++++++++++-----
 tests/qtest/libqos/virtio-9p-client.h | 10 ++++++++
 2 files changed, 41 insertions(+), 6 deletions(-)

diff --git a/tests/qtest/libqos/virtio-9p-client.c b/tests/qtest/libqos/virtio-9p-client.c
index 20c7af91bd..6a8c442da6 100644
--- a/tests/qtest/libqos/virtio-9p-client.c
+++ b/tests/qtest/libqos/virtio-9p-client.c
@@ -212,7 +212,14 @@ P9Req *v9fs_req_init(QVirtio9P *v9p, uint32_t size, uint8_t id,
     return req;
 }
 
-void v9fs_req_send(P9Req *req)
+/*
+ * Add the request's virtio descriptors to the virtqueue and make the request
+ * available to the device by writing it into the virtqueue's available
+ * ring, but do not notify the device yet.
+ *
+ * This e.g. allows to schedule multiple 9p requests simultaneously.
+ */
+static void v9fs_req_enqueue(P9Req *req)
 {
     QVirtio9P *v9p = req->v9p;
 
@@ -220,7 +227,15 @@ void v9fs_req_send(P9Req *req)
     req->free_head = qvirtqueue_add(req->qts, v9p->vq, req->t_msg, req->t_size,
                                     false, true);
     qvirtqueue_add(req->qts, v9p->vq, req->r_msg, P9_MAX_SIZE, true, false);
-    qvirtqueue_kick(req->qts, v9p->vdev, v9p->vq, req->free_head);
+    qvirtqueue_enqueue(req->qts, v9p->vdev, v9p->vq, req->free_head);
+}
+
+void v9fs_req_send(P9Req *req)
+{
+    QVirtio9P *v9p = req->v9p;
+
+    v9fs_req_enqueue(req);
+    qvirtqueue_notify(req->qts, v9p->vdev, v9p->vq);
     req->t_off = 0;
 }
 
@@ -757,6 +772,7 @@ TLOpenRes v9fs_tlopen(TLOpenOpt opt)
 {
     P9Req *req;
     uint32_t err;
+    bool wait_for_reply = !opt.requestOnly && !opt.noSend;
 
     g_assert(opt.client);
     /* expecting either Rlopen or Rlerror, but obviously not both */
@@ -765,9 +781,13 @@ TLOpenRes v9fs_tlopen(TLOpenOpt opt)
     req = v9fs_req_init(opt.client,  4 + 4, P9_TLOPEN, opt.tag);
     v9fs_uint32_write(req, opt.fid);
     v9fs_uint32_write(req, opt.flags);
-    v9fs_req_send(req);
+    if (opt.noSend) {
+        v9fs_req_enqueue(req);
+    } else {
+        v9fs_req_send(req);
+    }
 
-    if (!opt.requestOnly) {
+    if (wait_for_reply) {
         v9fs_req_wait_for_reply(req, NULL);
         if (opt.expectErr) {
             v9fs_rlerror(req, &err);
@@ -1240,6 +1260,7 @@ TXattrCreateRes v9fs_txattrcreate(TXattrCreateOpt opt)
 {
     P9Req *req;
     uint32_t err;
+    bool wait_for_reply = !opt.requestOnly && !opt.noSend;
 
     g_assert(opt.client);
     g_assert(opt.name);
@@ -1255,10 +1276,14 @@ TXattrCreateRes v9fs_txattrcreate(TXattrCreateOpt opt)
     v9fs_string_write(req, opt.name);
     v9fs_uint64_write(req, opt.size);
     v9fs_uint32_write(req, opt.flags);
-    v9fs_req_send(req);
+    if (opt.noSend) {
+        v9fs_req_enqueue(req);
+    } else {
+        v9fs_req_send(req);
+    }
 
     err = 0;
-    if (!opt.requestOnly) {
+    if (wait_for_reply) {
         v9fs_req_wait_for_reply(req, NULL);
         if (opt.expectErr) {
             v9fs_rlerror(req, &err);
diff --git a/tests/qtest/libqos/virtio-9p-client.h b/tests/qtest/libqos/virtio-9p-client.h
index 88e0f41ff0..d0725c1915 100644
--- a/tests/qtest/libqos/virtio-9p-client.h
+++ b/tests/qtest/libqos/virtio-9p-client.h
@@ -279,6 +279,11 @@ typedef struct TLOpenOpt {
         v9fs_qid *qid;
         uint32_t *iounit;
     } rlopen;
+    /*
+     * only enqueue Tlopen request, but do not notify 9p server yet
+     * (optional)
+     */
+    bool noSend;
     /* only send Tlopen request but not wait for a reply? (optional) */
     bool requestOnly;
     /* do we expect an Rlerror response, if yes which error code? (optional) */
@@ -606,6 +611,11 @@ typedef struct TXattrCreateOpt {
     uint64_t size;
     /* flags: P9_XATTR_CREATE or P9_XATTR_REPLACE (optional) */
     uint32_t flags;
+    /*
+     * only enqueue Txattrcreate request, but do not notify 9p server yet
+     * (optional)
+     */
+    bool noSend;
     /* only send Txattrcreate request but not wait for a reply? (optional) */
     bool requestOnly;
     /* do we expect an Rlerror response, if yes which error code? (optional) */
-- 
2.47.3


