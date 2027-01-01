Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8D6C606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 20:18:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=FzJKuih+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjj4H-0006Cl-2e; Fri, 01 Jan 2027 15:17:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <652908c2b1232e8e01d4a17dd94ab8870c5dd504@kylie.crudebyte.com>)
 id 1xjj3i-00064i-M0
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:17:08 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <652908c2b1232e8e01d4a17dd94ab8870c5dd504@kylie.crudebyte.com>)
 id 1xjj3g-0004Rd-6j
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:17:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Cc:To:Subject:Date:From:References:In-Reply-To:
 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:Content-ID:
 Content-Description; bh=Z9zrz9LjHL0wlWOmgS6/jxiFSau7ivYDNg6DLtI/anc=; b=FzJKu
 ih+ZavqKXDmvT2ZzhBgUfnBJHI30X/QS8O/u2uFBAwvAnq+87cK9K/K3zWh7Fnl+a1ZI44dla+gGp
 90RvTC0Rnli6F436GjQsaUSvyjHf7b6SDksYSQFaSpTBAgmbGusbgTQRa2UxTOQUf07KYxT5cs+IW
 KV8sGb7NAmvV7bdznclJuaK3JIb+kA7/7qqOUS2HW5Wj3oetxMAbpRf58PU7ZIHBO3hVP75oNg5Oy
 /V1/GjDYZ6h3Z4pz0sKjcOAYzYxe16y5ic8f1R3cYZcHaS+YEI5i1uVD+Ac8aHBjWaxopqcrc9enu
 x7C6BvH7syqoH6tPTH78nePh78X0LyIKPX7HaNw7crsyJNeLkDtqxGoXgYlcccI2CCrlAbJCOAgZm
 Nv3HLYoF7ijFLMYxOdKMW4WAelmvohdlqwJTUeKe1nmdYnvwEpGzsu7OL0y2sMnd6ha8fedQiq9c4
 YUoXrUR3NStFznHO8b5ggWCNoyKYcKoJ3Lv3BSuthn5liAslvY6r89xyc+fZqxSL+GrpXh3Up3olF
 xR34C+jmT2gNJuQl699PlhMjrQEzPAUbzhCRvmG8wb9zcAAw98BVS0P7PpYgD92O6chlMMXzDJ85H
 t5lIwz5zyg2mhm48LTd9GNMHoeCbi/C401WQxDSGjzCMzU4BLlNvGKaNaH0Moo=;
Message-ID: <652908c2b1232e8e01d4a17dd94ab8870c5dd504.1798833218.git.qemu_oss@crudebyte.com>
In-Reply-To: <cover.1798833218.git.qemu_oss@crudebyte.com>
References: <cover.1798833218.git.qemu_oss@crudebyte.com>
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
Date: Fri, 1 Jan 2027 20:51:06 +0100
Subject: [PATCH v4 12/13] tests/9p: add FID type atomicity test cases
 ([l]open, [l]create)
To: qemu-devel@nongnu.org
Cc: Greg Kurz <groug@kaod.org>,
    Abdul Wahid Khan <wahidzk0091@gmail.com>
Received-SPF: pass client-ip=5.189.157.229;
 envelope-from=652908c2b1232e8e01d4a17dd94ab8870c5dd504@kylie.crudebyte.com;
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

  - "local/fid_type/lopen_lcreate"
  - "local/fid_type/open_create"

So this just flips the request order of the test by the previous patch:

  1. Tlopen
  2. Tlcreate
  3. Tlopen

for the 9p2000.L protocol variant test; and for the legacy 9p2000.u
variant instead:

  1. Topen
  2. Tcreate
  3. Topen

Again, only the first (T[l]open) request should succeed, the other two
requests should fail.

This time, the FID should be an opened directory. So Treaddir on that
FID should succeed for this test.

Note: for the same reason of previous patch, these tests are registered to
the 'local' fs driver backend only, not to the 'synth' driver.

Signed-off-by: Christian Schoenebeck <qemu_oss@crudebyte.com>
---
 tests/qtest/virtio-9p-test.c | 112 +++++++++++++++++++++++++++++++++++
 1 file changed, 112 insertions(+)

diff --git a/tests/qtest/virtio-9p-test.c b/tests/qtest/virtio-9p-test.c
index 0de1cf42ea..178b43f42a 100644
--- a/tests/qtest/virtio-9p-test.c
+++ b/tests/qtest/virtio-9p-test.c
@@ -536,6 +536,114 @@ static void fs_fid_type_create_open(void *obj, void *data,
     tclunk({ .client = v9p, .fid = 1 });
 }
 
+/* atomic FID type assignment: Tlopen, then Tlcreate on same FID */
+static void fs_fid_type_lopen_lcreate(void *obj, void *data,
+                                      QGuestAllocator *t_alloc)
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
+    reqs[1] = tlcreate({
+        .client = v9p, .fid = 1, .name = "atomic_file", .flags = 0,
+        .mode = 0750, .gid = 0, .tag = 1, .noSend = true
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
+/* legacy 9p2000.u version of fs_fid_type_lopen_lcreate() above */
+static void fs_fid_type_open_create(void *obj, void *data,
+                                    QGuestAllocator *t_alloc)
+{
+    QVirtio9P *v9p = obj;
+    v9fs_set_allocator(t_alloc);
+    P9Req *reqs[3];
+    P9Hdr hdr[3] = { };
+    uint32_t err;
+
+    /* this test case uses legacy 9p2000.u requests */
+    tversion({ .client = v9p, .version = "9P2000.u" });
+    tattach({ .client = v9p });
+
+    /* clone the root FID */
+    twalk({ .client = v9p, .fid = 0, .newfid = 1, .nwname = 0 });
+
+    /* .noSend = true : transmit requests simultaneously to 9p server */
+    reqs[0] = topen({
+        .client = v9p, .fid = 1, .mode = 0, .tag = 0, .noSend = true
+    }).req;
+    reqs[1] = tcreate({
+        .client = v9p, .fid = 1, .name = "atomic_file", .perm = 0644,
+        .mode = 0, .extension = "", .tag = 1, .noSend = true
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
+    g_assert_cmpint(hdr[0].id, ==, P9_ROPEN);
+    v9fs_ropen(reqs[0], NULL, NULL);
+    for (int i = 1; i < 3; i++) {
+        g_assert_cmpint(hdr[i].id, ==, P9_RERROR);
+        v9fs_rerror(reqs[i], &err);
+        g_assert_cmpint(err, ==, EINVAL);
+    }
+
+    /* the FID must be clunkable */
+    tclunk({ .client = v9p, .fid = 1 });
+}
+
 /*
  * Test 9p server's xattr FID count limit enforcement.
  *
@@ -1387,6 +1495,10 @@ static void register_virtio_9p_test(void)
                  fs_fid_type_lcreate_lopen, &opts);
     qos_add_test("local/fid_type/create_open", "virtio-9p",
                  fs_fid_type_create_open, &opts);
+    qos_add_test("local/fid_type/lopen_lcreate", "virtio-9p",
+                 fs_fid_type_lopen_lcreate, &opts);
+    qos_add_test("local/fid_type/open_create", "virtio-9p",
+                 fs_fid_type_open_create, &opts);
     qos_add_test("local/deep_absolute_path", "virtio-9p",
                  fs_deep_absolute_path, &opts);
     qos_add_test("local/xattr_limit/default", "virtio-9p",
-- 
2.47.3


