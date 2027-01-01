Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C93F5606A683
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 20:17:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=RMQtq5oM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjj3V-0005Rj-Eq; Fri, 01 Jan 2027 15:16:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <f23286d022644966bba60c79768d53e5e53363ea@kylie.crudebyte.com>)
 id 1xjj3T-0005Jh-Ag
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:16:51 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <f23286d022644966bba60c79768d53e5e53363ea@kylie.crudebyte.com>)
 id 1xjj3R-0003Rn-Gg
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:16:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Cc:To:Subject:Date:From:References:In-Reply-To:
 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:Content-ID:
 Content-Description; bh=+w81BnxDoByAF8sAI9gdmDkhwZ3p6coDc0clYm0/+uI=; b=RMQtq
 5oMgkmG6wsyZM8FfOQtOITv6Qm8b5emfwN2tC9bb2SfDJL87VcvjVB/feyqQWajnxrD+CU4pQQ9se
 8nuBWau9YzLawgZl8K1PzrblgFmEj2u1pBqPEdGmA3BVe1PS6dfLOTex23JU14FKuEgyv6KgVokyF
 6ea/970593idE96RL0pHslBkybNy4jub+EU7dmOFsQ7nDjyxRNV2Lrts8v8mjz7kySLjt5zPOwazz
 7zJFm33LLC07edRdTrTa1rVRhIkhHS3b6hXKbZE6EVkBamG6QigbyTYudHiqwvYT33c7qsq3XTuyV
 9xyq1uk2gSvuj2qh0PUwxV0PfsE9urMOiN7evn6nbiCfgdSnK9iHfbhcOgeqfHZcKed9XUh1Y9KvD
 wrLj53xId28EYBgsB8qs6LYe8D6sEkeFqTYIkeuAdRKYKn3CwDThVG9M6lwuxKhrxuO89S4+HgQ7Z
 /hbSaX2ioRLjT2deXDjIPQL8cFwQQ30vS9g1Qi7HXBNpt3BjQT8nlQE4SFBXD5TyRHtFWeUoYv7Ln
 elpOicZubsWMANiIarpbHG8eX2CRXWBFuVGw2QYJozPw6BXhCQbju5yUmJ3UnT7CxldW/ICxpu6GH
 C6h7SU2a7JxxvoNfuTwYsXwJLnplD+95vhSWa5SAyZ7fdW9AW8VKDb6hKJVTlI=;
Message-ID: <f23286d022644966bba60c79768d53e5e53363ea.1798833218.git.qemu_oss@crudebyte.com>
In-Reply-To: <cover.1798833218.git.qemu_oss@crudebyte.com>
References: <cover.1798833218.git.qemu_oss@crudebyte.com>
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
Date: Fri, 1 Jan 2027 20:51:01 +0100
Subject: [PATCH v4 10/13] tests/9p: add FID type atomicity test cases (3x
 lopen)
To: qemu-devel@nongnu.org
Cc: Greg Kurz <groug@kaod.org>,
    Abdul Wahid Khan <wahidzk0091@gmail.com>
Received-SPF: pass client-ip=5.189.157.229;
 envelope-from=f23286d022644966bba60c79768d53e5e53363ea@kylie.crudebyte.com;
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

Add two new test cases:

  - "synth/fid_type/3x_lopen"
  - "local/fid_type/3x_lopen"

Like with previous patch, this is actually the same test (just on
the 'synth' and 'local' fs driver backend respectively):

Send three Tlopen requests simultaneously on the same FID. Only
the first Tlopen request sent should win the race and succeed, the
other two Tlopen requests should fail with an error reply instead.

Note: the subsequent tests implement both, a 9p2000.L and a legacy
9p2000.u protocol variant of their test. This is not required for
this patch here though, because both T[l]open request types are
routed to the same request handler internally on QEMU's 9p server
(i.e. Topen/Tlopen -> v9fs_open()).

Signed-off-by: Christian Schoenebeck <qemu_oss@crudebyte.com>
---
 tests/qtest/virtio-9p-test.c | 61 ++++++++++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)

diff --git a/tests/qtest/virtio-9p-test.c b/tests/qtest/virtio-9p-test.c
index 61465c233a..41dadf334f 100644
--- a/tests/qtest/virtio-9p-test.c
+++ b/tests/qtest/virtio-9p-test.c
@@ -366,6 +366,63 @@ static void fs_fid_type_lopen_xattrcreate(void *obj, void *data,
     tclunk({ .client = v9p, .fid = 1 });
 }
 
+/* atomic FID type assignment: three Tlopen on same FID */
+static void fs_fid_type_3x_lopen(void *obj, void *data,
+                                 QGuestAllocator *t_alloc)
+{
+    QVirtio9P *v9p = obj;
+    v9fs_set_allocator(t_alloc);
+    P9Req *reqs[3];
+    P9Hdr hdr[3] = { };
+    struct V9fsDirent *entries = NULL;
+    uint32_t count, nentries, err;
+
+    tattach({ .client = v9p });
+
+    /* clone the root FID */
+    twalk({ .client = v9p, .fid = 0, .newfid = 1, .nwname = 0 });
+
+    /* .noSend = true : transmit requests simultaneously to 9p server */
+    reqs[0] = tlopen({
+        .client = v9p, .fid = 1, .flags = O_RDONLY, .tag = 0, .noSend = true
+    }).req;
+    reqs[1] = tlopen({
+        .client = v9p, .fid = 1, .flags = O_RDONLY, .tag = 1, .noSend = true
+    }).req;
+    reqs[2] = tlopen({
+        .client = v9p, .fid = 1, .flags = O_RDONLY, .tag = 2,
+        .requestOnly = true
+    }).req;
+
+    /* collect all responses, whatever order they arrive in */
+    for (int i = 0; i < 3; i++) {
+        P9Hdr h = v9fs_resp_pop_next_hdr(v9p);
+        g_assert(h.tag < 3);
+        g_assert(hdr[h.tag].size == 0); /* no duplicate tag */
+        hdr[h.tag] = h;
+    }
+
+    /* only 1st request must succeed, all others must fail */
+    g_assert_cmpint(hdr[0].id, ==, P9_RLOPEN);
+    v9fs_rlopen(reqs[0], NULL, NULL);
+    for (int i = 1; i < 3; i++) {
+        g_assert_cmpint(hdr[i].id, ==, P9_RLERROR);
+        v9fs_rlerror(reqs[i], &err);
+        g_assert_cmpint(err, ==, EINVAL);
+    }
+
+    /* FID is an opened directory. so Treaddir must succeed */
+    treaddir({
+        .client = v9p, .fid = 1, .offset = 0, .count = P9_MAX_SIZE - 11,
+        .rreaddir = { .count = &count, .nentries = &nentries,
+                      .entries = &entries }
+    });
+    v9fs_free_dirents(entries);
+
+    /* the FID must be clunkable */
+    tclunk({ .client = v9p, .fid = 1 });
+}
+
 /*
  * Test 9p server's xattr FID count limit enforcement.
  *
@@ -1183,6 +1240,8 @@ static void register_virtio_9p_test(void)
                  fs_readdir_split_128,  &opts);
     qos_add_test("synth/fid_type/lopen_xattrcreate", "virtio-9p",
                  fs_fid_type_lopen_xattrcreate, &opts);
+    qos_add_test("synth/fid_type/3x_lopen", "virtio-9p",
+                 fs_fid_type_3x_lopen, &opts);
     qos_add_test("synth/xattr_limit/default", "virtio-9p",
                  fs_synth_xattr_limit_default, &opts);
     opts.before = synth_max_xattr_custom_opt;
@@ -1209,6 +1268,8 @@ static void register_virtio_9p_test(void)
                  &opts);
     qos_add_test("local/fid_type/lopen_xattrcreate", "virtio-9p",
                  fs_fid_type_lopen_xattrcreate, &opts);
+    qos_add_test("local/fid_type/3x_lopen", "virtio-9p",
+                 fs_fid_type_3x_lopen, &opts);
     qos_add_test("local/deep_absolute_path", "virtio-9p",
                  fs_deep_absolute_path, &opts);
     qos_add_test("local/xattr_limit/default", "virtio-9p",
-- 
2.47.3


