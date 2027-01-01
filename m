Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32306606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 20:17:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=Dy0ZWWzM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjj3J-000552-I2; Fri, 01 Jan 2027 15:16:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <bb8c7249b6c3c4fe1584a4b5c334904096b876bc@kylie.crudebyte.com>)
 id 1xjj3F-00053o-Gu
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:16:37 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <bb8c7249b6c3c4fe1584a4b5c334904096b876bc@kylie.crudebyte.com>)
 id 1xjj3D-0002GO-LP
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:16:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Cc:To:Subject:Date:From:References:In-Reply-To:
 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:Content-ID:
 Content-Description; bh=vXG9P7hez+8QyPL/g7zW1eC5YvR+4vfnRWnweJAZqJ8=; b=Dy0ZW
 WzMs0g2OHr/uVgGaIMRO7sCEK+dBNA2cvIrpk59zvm37hFFAtIDcabvZC7E1k2C4MvCED0gXrSOlG
 4j3FY9aHsBYKikP/pgu6cbsTRsOn+ylgiQeQIB2LFFtw05+mBMnFTFY9PMAPYQLcdM5ZJ/u22dfED
 kM6LWBEkQ6m/E5usf8c49YVphBNa/iYj97sG31lQ6GC9PfCWe43QjZY5kWk9/etBiFuSXPI4qD8Sh
 He35jEboQEXlLhDbMIXL7u/uPKCkKdMq8J5q5mhO/W7QFejC9HnTxE4BGq3YxYEpix4Q+hq0l1TLg
 u/eKGYODhwfxg60DViMpxAnjqNKVxss2cCTi066tuVJxZFg+0e0757wNIj9ubunZ8Z9ei5p176MTR
 6WfWmwL2tarkXoP4xzuaIOFHnLHcxtKIpXPuJJCL430Y0hN6g0vL7EFKD1V9agbqPE36vPI6FZMI5
 H/FBO8ZAHPKMis3uQw7G+6rzu+d3qE+J2U9Bz0MZjhM/yYDyUzRIv4Ycn5jN6wtQgR+VED8m7lPg3
 +SMFUv62IwERTe6PCZHIYWn7SDlfziR7cyhjOdrvE7TnCIURer/sMhOQKPIoqBq3ND/J1J2qpIhxt
 llScRFtPRpVPx2FJSaFh0FcPm/Poqg/OBFsiQZqhrmCb3C2OuPbJv5wxR0UqVo=;
Message-ID: <bb8c7249b6c3c4fe1584a4b5c334904096b876bc.1798833218.git.qemu_oss@crudebyte.com>
In-Reply-To: <cover.1798833218.git.qemu_oss@crudebyte.com>
References: <cover.1798833218.git.qemu_oss@crudebyte.com>
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
Date: Fri, 1 Jan 2027 20:50:57 +0100
Subject: [PATCH v4 08/13] tests/9p-client: add Topen / Ropen test client
 functions
To: qemu-devel@nongnu.org
Cc: Greg Kurz <groug@kaod.org>,
    Abdul Wahid Khan <wahidzk0091@gmail.com>
Received-SPF: pass client-ip=5.189.157.229;
 envelope-from=bb8c7249b6c3c4fe1584a4b5c334904096b876bc@kylie.crudebyte.com;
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

Add v9fs_topen() and v9fs_ropen() functions to the 9p test
client for the legacy 9p2000(.u) Topen 9p request type.

Signed-off-by: Christian Schoenebeck <qemu_oss@crudebyte.com>
---
 tests/qtest/libqos/virtio-9p-client.c | 49 +++++++++++++++++++++++++++
 tests/qtest/libqos/virtio-9p-client.h | 37 ++++++++++++++++++++
 2 files changed, 86 insertions(+)

diff --git a/tests/qtest/libqos/virtio-9p-client.c b/tests/qtest/libqos/virtio-9p-client.c
index 35767eafb7..3ab06e9449 100644
--- a/tests/qtest/libqos/virtio-9p-client.c
+++ b/tests/qtest/libqos/virtio-9p-client.c
@@ -859,6 +859,55 @@ void v9fs_rlopen(P9Req *req, v9fs_qid *qid, uint32_t *iounit)
     v9fs_req_free(req);
 }
 
+/* size[4] Topen tag[2] fid[4] mode[1] */
+TOpenRes v9fs_topen(TOpenOpt opt)
+{
+    P9Req *req;
+    uint32_t err;
+    bool wait_for_reply = !opt.requestOnly && !opt.noSend;
+
+    g_assert(opt.client);
+    /* expecting either Ropen or Rerror, but obviously not both */
+    g_assert(!opt.expectErr || !(opt.ropen.qid || opt.ropen.iounit));
+
+    req = v9fs_req_init(opt.client, 4 + 1, P9_TOPEN, opt.tag);
+    v9fs_uint32_write(req, opt.fid);
+    v9fs_memwrite(req, &opt.mode, 1);
+    if (opt.noSend) {
+        v9fs_req_enqueue(req);
+    } else {
+        v9fs_req_send(req);
+    }
+
+    if (wait_for_reply) {
+        v9fs_req_wait_for_reply(req, NULL);
+        if (opt.expectErr) {
+            v9fs_rerror(req, &err);
+            g_assert_cmpint(err, ==, opt.expectErr);
+        } else {
+            v9fs_ropen(req, opt.ropen.qid, opt.ropen.iounit);
+        }
+        req = NULL; /* request was freed */
+    }
+
+    return (TOpenRes) { .req = req };
+}
+
+/* size[4] Ropen tag[2] qid[13] iounit[4] */
+void v9fs_ropen(P9Req *req, v9fs_qid *qid, uint32_t *iounit)
+{
+    v9fs_req_recv(req, P9_ROPEN);
+    if (qid) {
+        v9fs_memread(req, qid, 13);
+    } else {
+        v9fs_memskip(req, 13);
+    }
+    if (iounit) {
+        v9fs_uint32_read(req, iounit);
+    }
+    v9fs_req_free(req);
+}
+
 /* size[4] Twrite tag[2] fid[4] offset[8] count[4] data[count] */
 TWriteRes v9fs_twrite(TWriteOpt opt)
 {
diff --git a/tests/qtest/libqos/virtio-9p-client.h b/tests/qtest/libqos/virtio-9p-client.h
index d6b4f92488..c17ab55a51 100644
--- a/tests/qtest/libqos/virtio-9p-client.h
+++ b/tests/qtest/libqos/virtio-9p-client.h
@@ -303,6 +303,41 @@ typedef struct TLOpenRes {
     P9Req *req;
 } TLOpenRes;
 
+/* options for 'Topen' 9p request (legacy 9P2000.u) */
+typedef struct TOpenOpt {
+    /* 9P client being used (mandatory) */
+    QVirtio9P *client;
+    /* user supplied tag number being returned with response (optional) */
+    uint16_t tag;
+    /* file ID of file or directory to be opened (required) */
+    uint32_t fid;
+    /*
+     * Open mode byte: OREAD (0), OWRITE (1), ORDWR (2), OEXEC (3),
+     * plus OTRUNC (0x10) and ORCLOSE (0x40) (optional)
+     */
+    uint8_t mode;
+    /* data being received from 9p server as 'Ropen' response (optional) */
+    struct {
+        v9fs_qid *qid;
+        uint32_t *iounit;
+    } ropen;
+    /*
+     * only enqueue Topen request, but do not notify 9p server yet
+     * (optional)
+     */
+    bool noSend;
+    /* only send Topen request but not wait for a reply? (optional) */
+    bool requestOnly;
+    /* do we expect an Rerror response, if yes which error code? (optional) */
+    uint32_t expectErr;
+} TOpenOpt;
+
+/* result of 'Topen' 9p request */
+typedef struct TOpenRes {
+    /* if requestOnly was set: request object for further processing */
+    P9Req *req;
+} TOpenRes;
+
 /* options for 'Twrite' 9p request */
 typedef struct TWriteOpt {
     /* 9P client being used (mandatory) */
@@ -741,6 +776,8 @@ void v9fs_rreaddir(P9Req *req, uint32_t *count, uint32_t *nentries,
 void v9fs_free_dirents(struct V9fsDirent *e);
 TLOpenRes v9fs_tlopen(TLOpenOpt);
 void v9fs_rlopen(P9Req *req, v9fs_qid *qid, uint32_t *iounit);
+TOpenRes v9fs_topen(TOpenOpt);
+void v9fs_ropen(P9Req *req, v9fs_qid *qid, uint32_t *iounit);
 TWriteRes v9fs_twrite(TWriteOpt);
 void v9fs_rwrite(P9Req *req, uint32_t *count);
 TFlushRes v9fs_tflush(TFlushOpt);
-- 
2.47.3


