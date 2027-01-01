Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08F23606A683
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 20:18:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=dUzvwDuj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjj3d-0005uv-UR; Fri, 01 Jan 2027 15:17:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <e576955fb2f1c2b4ac407cc8adad63a07873ac39@kylie.crudebyte.com>)
 id 1xjj3b-0005m0-9i
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:16:59 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <e576955fb2f1c2b4ac407cc8adad63a07873ac39@kylie.crudebyte.com>)
 id 1xjj3Y-0003vM-As
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:16:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Cc:To:Subject:Date:From:References:In-Reply-To:
 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:Content-ID:
 Content-Description; bh=HVJCXSOfTfx4gR9S+vVKB4aqwwW0pA5IkNSdL2ALW6k=; b=dUzvw
 Duj49k1zrw4mpxXkaTmTk7J2TCAr9ZBq9Ug45mYxD9WhkGCXyfwD1eScM8ISu4vbKAe7k2f8e2nd6
 OJYujKTtlED+3XC08PPwcZ4ieIgmr3mzWuc0pu5vqdisWBJ+egzpotmhCjUOL8RB4PUatjFbuUQKE
 Ru2PO/I1dUMRWs9NZLcqFlWlcFC4TuRXj+kl2JO2RCO+16DpBft9+oFugepe61Gi3I/rdRlSv+StF
 aOwnBimZBD8uTzgSbmAy/DhKW5txzecsaI3MbWH1/WEgz654xY0Shsr9jIDnDjuK0xie2F73dNEJ2
 abfdar6JWuleLaFOffo6R8E9DYi1F9xci7W9Ypk+A7uORA4UlPKFTNqQiQo+2dBB7McqO943dwVs/
 /XxORu7cHwk1hloJl/QyEKZB0w5Y1obO5hAMGKNJftIaOGNLiW2FGxyny9PUibB4jnBm0x47I1iWf
 +51q46nowFXHMnDNyoQEGUtPvVX4cfaDD+ctFjKb9hoR+iY7+qKEx7pilZ1I3yiLoFpW9jzApa0Zv
 C8m+tawdwZ5MK47OLGbVh7qxzHzU1fpmyDeDCjafThodtCzG9vWQjVu/JHGj5vIE4Qu9frcyccaff
 tDWaGDi1WXTOpL2pCJ4NC36g6toYg0tdEV/7/9B48zyIF5po3rFX28WNRQuT9U=;
Message-ID: <e576955fb2f1c2b4ac407cc8adad63a07873ac39.1798833218.git.qemu_oss@crudebyte.com>
In-Reply-To: <cover.1798833218.git.qemu_oss@crudebyte.com>
References: <cover.1798833218.git.qemu_oss@crudebyte.com>
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
Date: Fri, 1 Jan 2027 20:51:04 +0100
Subject: [PATCH v4 11/13] tests/9p: add FID type atomicity test cases
 ([l]create, [l]open)
To: qemu-devel@nongnu.org
Cc: Greg Kurz <groug@kaod.org>,
    Abdul Wahid Khan <wahidzk0091@gmail.com>
Received-SPF: pass client-ip=5.189.157.229;
 envelope-from=e576955fb2f1c2b4ac407cc8adad63a07873ac39@kylie.crudebyte.com;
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

  - "local/fid_type/lcreate_lopen"
  - "local/fid_type/create_open"

The first test is the 9p2000.L protocol variant, whereas the second
test is the legacy 9p2000.u protocol variant of basically the same
test:

Send the following three requests (on the same FID) simultaneously
to 9p server for the 9p2000.L variant, scheduled in this order:

  1. Tlcreate
  2. Tlopen
  3. Tlopen

And for the legacy 9p2000.u protocol variant similarly these
requests instead:

  1. Tcreate
  2. Topen
  3. Topen

Expected behaviour: Only the first request should return a success
response, the other two requests should return an error response
instead.

The FID should then point to a newly created (empty) regular file,
allowing to Tread the file, and should error on Treaddir (as it is
not a directory).

Note: these two tests are registered for the 'local' fs driver only,
because the 'synth' driver has no open2 implementation (and would
return ENOSYS instead).

Signed-off-by: Christian Schoenebeck <qemu_oss@crudebyte.com>
---
 tests/qtest/virtio-9p-test.c | 117 +++++++++++++++++++++++++++++++++++
 1 file changed, 117 insertions(+)

diff --git a/tests/qtest/virtio-9p-test.c b/tests/qtest/virtio-9p-test.c
index 41dadf334f..0de1cf42ea 100644
--- a/tests/qtest/virtio-9p-test.c
+++ b/tests/qtest/virtio-9p-test.c
@@ -24,10 +24,12 @@
 #define tsetattr(...) v9fs_tsetattr((TSetAttrOpt) __VA_ARGS__)
 #define treaddir(...) v9fs_treaddir((TReadDirOpt) __VA_ARGS__)
 #define tlopen(...) v9fs_tlopen((TLOpenOpt) __VA_ARGS__)
+#define topen(...) v9fs_topen((TOpenOpt) __VA_ARGS__)
 #define twrite(...) v9fs_twrite((TWriteOpt) __VA_ARGS__)
 #define tflush(...) v9fs_tflush((TFlushOpt) __VA_ARGS__)
 #define tmkdir(...) v9fs_tmkdir((TMkdirOpt) __VA_ARGS__)
 #define tlcreate(...) v9fs_tlcreate((TlcreateOpt) __VA_ARGS__)
+#define tcreate(...) v9fs_tcreate((TCreateOpt) __VA_ARGS__)
 #define tsymlink(...) v9fs_tsymlink((TsymlinkOpt) __VA_ARGS__)
 #define tlink(...) v9fs_tlink((TlinkOpt) __VA_ARGS__)
 #define tunlinkat(...) v9fs_tunlinkat((TunlinkatOpt) __VA_ARGS__)
@@ -423,6 +425,117 @@ static void fs_fid_type_3x_lopen(void *obj, void *data,
     tclunk({ .client = v9p, .fid = 1 });
 }
 
+/* atomic FID type assignment: Tlcreate a file, then two Tlopen on same FID */
+static void fs_fid_type_lcreate_lopen(void *obj, void *data,
+                                      QGuestAllocator *t_alloc)
+{
+    QVirtio9P *v9p = obj;
+    v9fs_set_allocator(t_alloc);
+    P9Req *reqs[3];
+    P9Hdr hdr[3] = { };
+    uint32_t nread, err;
+
+    tattach({ .client = v9p });
+
+    /* clone the root FID */
+    twalk({ .client = v9p, .fid = 0, .newfid = 1, .nwname = 0 });
+
+    /* .noSend = true : transmit requests simultaneously to 9p server */
+    reqs[0] = tlcreate({
+        .client = v9p, .fid = 1, .name = "atomic_file", .flags = 0,
+        .mode = 0750, .gid = 0, .tag = 0, .noSend = true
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
+    g_assert_cmpint(hdr[0].id, ==, P9_RLCREATE);
+    v9fs_rlcreate(reqs[0], NULL, NULL);
+    for (int i = 1; i < 3; i++) {
+        g_assert_cmpint(hdr[i].id, ==, P9_RLERROR);
+        v9fs_rlerror(reqs[i], &err);
+        g_assert_cmpint(err, ==, EINVAL);
+    }
+
+    /* FID is a regular (empty) file, not a directory */
+    tread({ .client = v9p, .fid = 1, .offset = 0, .count = 16,
+            .rread = { .count = &nread } });
+    g_assert_cmpint(nread, ==, 0);
+    treaddir({ .client = v9p, .fid = 1, .offset = 0, .count = 16,
+               .expectErr = ENOTDIR });
+
+    /* the FID must be clunkable */
+    tclunk({ .client = v9p, .fid = 1 });
+}
+
+/* legacy 9p2000.u version of fs_fid_type_lcreate_lopen() above */
+static void fs_fid_type_create_open(void *obj, void *data,
+                                    QGuestAllocator *t_alloc)
+{
+    QVirtio9P *v9p = obj;
+    v9fs_set_allocator(t_alloc);
+    P9Req *reqs[3];
+    P9Hdr hdr[3] = { };
+    uint32_t nread, err;
+
+    /* this test case uses legacy 9p2000.u requests */
+    tversion({ .client = v9p, .version = "9P2000.u" });
+    tattach({ .client = v9p });
+
+    /* clone the root FID */
+    twalk({ .client = v9p, .fid = 0, .newfid = 1, .nwname = 0 });
+
+    /* .noSend = true : transmit requests simultaneously to 9p server */
+    reqs[0] = tcreate({
+        .client = v9p, .fid = 1, .name = "atomic_file", .perm = 0644,
+        .mode = 0, .extension = "", .tag = 0, .noSend = true
+    }).req;
+    reqs[1] = topen({
+        .client = v9p, .fid = 1, .mode = 0, .tag = 1, .noSend = true
+    }).req;
+    reqs[2] = topen({
+        .client = v9p, .fid = 1, .mode = 0, .tag = 2, .requestOnly = true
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
+    g_assert_cmpint(hdr[0].id, ==, P9_RCREATE);
+    v9fs_rcreate(reqs[0], NULL, NULL);
+    for (int i = 1; i < 3; i++) {
+        g_assert_cmpint(hdr[i].id, ==, P9_RERROR);
+        v9fs_rerror(reqs[i], &err);
+        g_assert_cmpint(err, ==, EINVAL);
+    }
+
+    /* FID is a regular (empty) file, not a directory */
+    tread({ .client = v9p, .fid = 1, .offset = 0, .count = 16,
+            .rread = { .count = &nread } });
+    g_assert_cmpint(nread, ==, 0);
+
+    /* the FID must be clunkable */
+    tclunk({ .client = v9p, .fid = 1 });
+}
+
 /*
  * Test 9p server's xattr FID count limit enforcement.
  *
@@ -1270,6 +1383,10 @@ static void register_virtio_9p_test(void)
                  fs_fid_type_lopen_xattrcreate, &opts);
     qos_add_test("local/fid_type/3x_lopen", "virtio-9p",
                  fs_fid_type_3x_lopen, &opts);
+    qos_add_test("local/fid_type/lcreate_lopen", "virtio-9p",
+                 fs_fid_type_lcreate_lopen, &opts);
+    qos_add_test("local/fid_type/create_open", "virtio-9p",
+                 fs_fid_type_create_open, &opts);
     qos_add_test("local/deep_absolute_path", "virtio-9p",
                  fs_deep_absolute_path, &opts);
     qos_add_test("local/xattr_limit/default", "virtio-9p",
-- 
2.47.3


