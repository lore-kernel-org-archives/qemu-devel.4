Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C40DF606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 20:17:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=jdKwH/aX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjj35-00050p-Lw; Fri, 01 Jan 2027 15:16:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <2b575ac89a00d3a0f4c6deb16d109115b5cfde95@kylie.crudebyte.com>)
 id 1xjj2w-00050F-7y
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:16:18 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <2b575ac89a00d3a0f4c6deb16d109115b5cfde95@kylie.crudebyte.com>)
 id 1xjj2u-0000O3-7p
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:16:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Cc:To:Subject:Date:From:References:In-Reply-To:
 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:Content-ID:
 Content-Description; bh=QJqNNYDYaeRUJMQFOrlKW1LUp1RjKtB2Hon1VpqjueY=; b=jdKwH
 /aXaDMozhSwdpbgKd+B2tuEmu00ZYSU1DIe4EKNvYzwz33PDmntR2sIcdAwozcUyPEJmVF2eIGoLL
 mGymgofdFTXqC4q63YooH01309xvILQOajsZysPXF4RKrNFnBrlTgp1bHQU84n7ZtR97cSFGglNZH
 3nd4a5OkqbiQe9vmneKjAj78lQsdcKpTotZIc63m0Hk5i8Wl0OJtbFxu9O2zLmJQD5n0sid9j0MeB
 W4SJqK8dhkQfxR7yIBkbTUBja8midtmG6JjYsNklrnqNYXCl8KVwj4ioSrZLtNHXd1YDL6UJs/uYH
 HRTDy3FY2IZvdPzFF8/aTwOImVhP4jvHCF//ctSe1eAGOjZw3cvO2jJf6e3i6rB5EHC2lbra9CJxi
 8ah0TZaGqBIWu7+pz7scfKw60INgct7JzAwSEnoLvRBvii3Fgvc8Go+UuYZcXB+9HPfVP3c+Ht+/f
 yIb7mUylYW1YEZb7Rs9jeCI8fU9OItVA+ugCrWayd17igZVmx9j8de7SDR+oQdw5DlGJmQ3i5kK5c
 ZRH4PffrSCCCmMI+7qfC8dl2rlC1UctUVlNdrIgfgbRoHRC9mcp4/ajr1JVzO4kXd5+i5Q5QjUjRw
 A/QBM/xCj3pg5H6Zsd1lpgBUxRKqikSnj14W1xi2G4M1uRJYWDLDDK3mXBoADI=;
Message-ID: <2b575ac89a00d3a0f4c6deb16d109115b5cfde95.1798833218.git.qemu_oss@crudebyte.com>
In-Reply-To: <cover.1798833218.git.qemu_oss@crudebyte.com>
References: <cover.1798833218.git.qemu_oss@crudebyte.com>
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
Date: Fri, 1 Jan 2027 20:50:50 +0100
Subject: [PATCH v4 05/13] tests/9p-client: add ability to schedule requests
 without notifying
To: qemu-devel@nongnu.org
Cc: Greg Kurz <groug@kaod.org>,
    Abdul Wahid Khan <wahidzk0091@gmail.com>
Received-SPF: pass client-ip=5.189.157.229;
 envelope-from=2b575ac89a00d3a0f4c6deb16d109115b5cfde95@kylie.crudebyte.com;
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

Add a 'noSend' field to TLOpenOpt, TCreateOpt, TlcreateOpt,
TXattrCreateOpt and TXattrWalkOpt: if set, such 9p requests are
written into the virtqueue's available ring as usual, which makes
them available to the device, however the device (i.e. 9p server)
is not notified about the new virtio descriptors (new 9p requests)
yet.

This change allows to send multiple 9p requests simultaneously,
needed by the subsequently added 9p test case.

Since .noSend implies that server did not process the 9p request yet,
it therefore behaves similar to .requestOnly by returning immediately
without waiting for a reply.

Signed-off-by: Christian Schoenebeck <qemu_oss@crudebyte.com>
---
 tests/qtest/libqos/virtio-9p-client.c | 64 ++++++++++++++++++++++-----
 tests/qtest/libqos/virtio-9p-client.h | 25 +++++++++++
 2 files changed, 77 insertions(+), 12 deletions(-)

diff --git a/tests/qtest/libqos/virtio-9p-client.c b/tests/qtest/libqos/virtio-9p-client.c
index 20c7af91bd..1e2e6bc674 100644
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
@@ -940,6 +960,7 @@ TlcreateRes v9fs_tlcreate(TlcreateOpt opt)
 {
     P9Req *req;
     uint32_t err;
+    bool wait_for_reply = !opt.requestOnly && !opt.noSend;
 
     g_assert(opt.client);
     /* expecting either hi-level atPath or low-level fid, but not both */
@@ -968,9 +989,13 @@ TlcreateRes v9fs_tlcreate(TlcreateOpt opt)
     v9fs_uint32_write(req, opt.flags);
     v9fs_uint32_write(req, opt.mode);
     v9fs_uint32_write(req, opt.gid);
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
@@ -1240,6 +1265,7 @@ TXattrCreateRes v9fs_txattrcreate(TXattrCreateOpt opt)
 {
     P9Req *req;
     uint32_t err;
+    bool wait_for_reply = !opt.requestOnly && !opt.noSend;
 
     g_assert(opt.client);
     g_assert(opt.name);
@@ -1255,10 +1281,14 @@ TXattrCreateRes v9fs_txattrcreate(TXattrCreateOpt opt)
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
@@ -1284,6 +1314,7 @@ TXattrWalkRes v9fs_txattrwalk(TXattrWalkOpt opt)
 {
     P9Req *req;
     uint32_t err;
+    bool wait_for_reply = !opt.requestOnly && !opt.noSend;
     uint32_t body_size = 4 + 4;
     uint16_t string_size;
     uint64_t xattr_size = 0;
@@ -1299,9 +1330,13 @@ TXattrWalkRes v9fs_txattrwalk(TXattrWalkOpt opt)
     v9fs_uint32_write(req, opt.fid);
     v9fs_uint32_write(req, opt.newfid);
     v9fs_string_write(req, opt.name);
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
@@ -1383,6 +1418,7 @@ void v9fs_rstat(P9Req *req, v9fs_stat *stat)
 TCreateRes v9fs_tcreate(TCreateOpt opt)
 {
     P9Req *req;
+    bool wait_for_reply = !opt.requestOnly && !opt.noSend;
     uint8_t mode = opt.mode;
     uint32_t body_size = 4 + 4 + 1;
     uint16_t string_size;
@@ -1409,9 +1445,13 @@ TCreateRes v9fs_tcreate(TCreateOpt opt)
     v9fs_uint32_write(req, opt.perm);
     v9fs_memwrite(req, &mode, 1);
     v9fs_string_write(req, opt.extension);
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
             v9fs_req_check_err(req, opt.expectErr);
diff --git a/tests/qtest/libqos/virtio-9p-client.h b/tests/qtest/libqos/virtio-9p-client.h
index 88e0f41ff0..d05e0629bf 100644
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
@@ -408,6 +413,11 @@ typedef struct TCreateOpt {
         v9fs_qid *qid;
         uint32_t *iounit;
     } rcreate;
+    /*
+     * only enqueue Tcreate request, but do not notify 9p server yet
+     * (optional)
+     */
+    bool noSend;
     /* only send Tcreate request but not wait for a reply? (optional) */
     bool requestOnly;
     /* do we expect an error response, if yes which error code? (optional) */
@@ -443,6 +453,11 @@ typedef struct TlcreateOpt {
         v9fs_qid *qid;
         uint32_t *iounit;
     } rlcreate;
+    /*
+     * only enqueue Tlcreate request, but do not notify 9p server yet
+     * (optional)
+     */
+    bool noSend;
     /* only send Tlcreate request but not wait for a reply? (optional) */
     bool requestOnly;
     /* do we expect an Rlerror response, if yes which error code? (optional) */
@@ -606,6 +621,11 @@ typedef struct TXattrCreateOpt {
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
@@ -632,6 +652,11 @@ typedef struct TXattrWalkOpt {
     uint32_t newfid;
     /* xattr name, or empty for a list of all xattrs (required) */
     const char *name;
+    /*
+     * only enqueue Txattrwalk request, but do not notify 9p server yet
+     * (optional)
+     */
+    bool noSend;
     /* only send Txattrwalk request but not wait for a reply? (optional) */
     bool requestOnly;
     /* do we expect an Rlerror response, if yes which error code? (optional) */
-- 
2.47.3


