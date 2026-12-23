Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58CA1606A681
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 10:18:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=Amikx0sJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgJQa-0001AJ-Of; Wed, 23 Dec 2026 05:18:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <3056b2f6089e97f799fe28fa34129b4b38eb50b7@kylie.crudebyte.com>)
 id 1xgJQP-0000yg-Et
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 05:18:27 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <3056b2f6089e97f799fe28fa34129b4b38eb50b7@kylie.crudebyte.com>)
 id 1xgJQN-0006dU-7t
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 05:18:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Cc:To:Subject:Date:From:References:In-Reply-To:
 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:Content-ID:
 Content-Description; bh=jYnywOiZdv3TT9vPHMoictNMJJ3TZ9jYl66Feepvcto=; b=Amikx
 0sJvrRVMoz5NkEoV2mpF3T+hBn2V+fYqnr7pEg78a+Qc1R8Yb2HHrXQiAWYAvOGeM0DLXjGRSSEjC
 r63lIVjVK1UjtsWckhiyzn6rJnaGsygoNWyWMgSxDX71O55+zuvi8YAfPB6zm+H6cIqnVl6cZLdoH
 AQpHE6LYkKDKchIG7eZWWEJk8P5Oaxv8ifC0kjOvVsPMTXpH36CE1uvOx6MeyK7sY+V5ZHjv4BnLy
 n2tXb+HCuLqDGEblWAK6r0Cc4a2Z8C8zka/kskh9pGH+/KA+nvFMso11X79pVgJTQz5VRI7D6h272
 3GQxti8+m/GGdNEev3K7nb33GRIacl8FGFclb7j5rU1ck9Kx+1WC4hI1TxxS0r9UBbNr/YZvPd7kr
 solhM5vavi+t0YA5kYDp+lmoauC33dBuP4LNvmSj/ZlyseC2rtD9jre9SGN5kOmPu6HjpHNo92Os9
 de7Fc3T1CFg3knqe/KtjxUtosQomw1iyoX9X/pCC1PMSBu0/kwREycIEKeHRCm3i8fC5m4Ev8Fqof
 Odz/1DbAgNrg7dJRUyzVFV3AyuXzNnHRpuPeUrcEb1PaNhxIY2tgU77D34NuuNv/xtfZuzdFUTWtN
 URCPhciavxhpg6TDaP4xSxpOIr81I6M3K6SmSSs2HOIBaW5or8PNh3AHEPygBg=;
Message-ID: <3056b2f6089e97f799fe28fa34129b4b38eb50b7.1798020584.git.qemu_oss@crudebyte.com>
In-Reply-To: <cover.1798020584.git.qemu_oss@crudebyte.com>
References: <cover.1798020584.git.qemu_oss@crudebyte.com>
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
Date: Wed, 23 Dec 2026 11:09:44 +0100
Subject: [PULL 8/8] tests/9p: add FID type atomicity test cases
To: qemu-devel@nongnu.org
Cc: Greg Kurz <groug@kaod.org>,
 Richard Henderson <richard.henderson@linaro.org>
Received-SPF: pass client-ip=5.189.157.229;
 envelope-from=3056b2f6089e97f799fe28fa34129b4b38eb50b7@kylie.crudebyte.com;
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

  - 'synth/fid_type/atomic_claim'
  - 'local/fid_type/atomic_claim'

Both actually test the same thing (just on the 'synth' and 'local'
fs driver backend respectively):

  1. Clone an unopened directory FID.
  2. Send a Tlopen and a Txattrcreate request simultaneously.
  3. Collect both responses (no matter in which order they arrive).

The core verification is: Tlopen must have won the FID type
transition race, i.e. it must have been the request that assigned
the directory type to the FID, while the Txattrcreate request must
have been rejected (returning a Rlerror response with EINVAL).

Tlopen winning the race is not just the current, coincidental
behavior of the 9p server implementation, but rather the only valid
outcome:

  - Tlopen was the first of the two requests sent to 9p server.
  - 9p server (starts to) handle the requests in the order it
    receives them.
  - The atomic FID type transition (fixed by recent previous commit)
    claims the FID-type change right at the beginning when handling
    the request.

A different outcome would therefore indicate a broken 9p server, so
the test intentionally fails in this case.

Link: https://lore.kernel.org/qemu-devel/15a6f996f19ae031f7b05b997465411bf385771a.1796153898.git.qemu_oss@crudebyte.com
Signed-off-by: Christian Schoenebeck <qemu_oss@crudebyte.com>
---
 tests/qtest/virtio-9p-test.c | 71 ++++++++++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)

diff --git a/tests/qtest/virtio-9p-test.c b/tests/qtest/virtio-9p-test.c
index 22302bd2f8..97fac58cd7 100644
--- a/tests/qtest/virtio-9p-test.c
+++ b/tests/qtest/virtio-9p-test.c
@@ -299,6 +299,73 @@ static void do_readdir_split(QVirtio9P *v9p, uint32_t count)
     g_free(wnames[0]);
 }
 
+/* verify atomicity of 9p server's FID type assignments */
+static void fs_fid_type_atomic_claim(void *obj, void *data,
+                                     QGuestAllocator *t_alloc)
+{
+    QVirtio9P *v9p = obj;
+    v9fs_set_allocator(t_alloc);
+    P9Req *req_open, *req_xattr;
+    P9Hdr hdr[2];
+    struct V9fsDirent *entries = NULL;
+    uint32_t count, nentries, err;
+
+    tattach({ .client = v9p });
+
+    /* clone the root fid */
+    twalk({ .client = v9p, .fid = 0, .newfid = 1, .nwname = 0 });
+
+    /*
+     * By using .noSend = true the following two requests (Tlopen and
+     * Txattrcreate) are scheduled and eventually transmitted simultaneously to
+     * 9p server. This is mandatory for this test, as it is about concurrency
+     * of FID-type assigning requests.
+     */
+    req_open = tlopen({
+        .client = v9p, .fid = 1, .flags = O_RDONLY, .tag = 0, .noSend = true
+    }).req;
+
+    req_xattr = txattrcreate({
+        .client = v9p, .fid = 1, .name = "user.foo", .size = 1, .flags = 0,
+        .tag = 1, .requestOnly = true
+    }).req;
+
+    /*
+     * Collect both responses, whatever order they arrive in, and store them
+     * in the slot named by their request tag.
+     */
+    for (int i = 0; i < 2; i++) {
+        P9Hdr h = v9fs_resp_pop_next_hdr(v9p);
+        g_assert(h.tag == 0 || h.tag == 1); /* one of the two request tags */
+        hdr[h.tag] = h;
+    }
+
+    /*
+     * Tlopen was sent first and the FID type assignment is atomic, so Tlopen
+     * must have won the race and Txattrcreate must have been rejected. Any
+     * other outcome would indicate a broken FID-type transition by 9p server.
+     */
+    g_assert_cmpint(hdr[0].id, ==, P9_RLOPEN);
+    v9fs_rlopen(req_open, NULL, NULL);
+    g_assert_cmpint(hdr[1].id, ==, P9_RLERROR);
+    v9fs_rlerror(req_xattr, &err);
+    g_assert_cmpint(err, ==, EINVAL);
+
+    /*
+     * As we have a valid open directory FID, let's retrieve some directory
+     * entries (not mandatory for this test case, rather a bonus check).
+     */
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
@@ -1114,6 +1181,8 @@ static void register_virtio_9p_test(void)
                  fs_readdir_split_256,  &opts);
     qos_add_test("synth/readdir/split_128", "virtio-9p",
                  fs_readdir_split_128,  &opts);
+    qos_add_test("synth/fid_type/atomic_claim", "virtio-9p",
+                 fs_fid_type_atomic_claim, &opts);
     qos_add_test("synth/xattr_limit/default", "virtio-9p",
                  fs_synth_xattr_limit_default, &opts);
     opts.before = synth_max_xattr_custom_opt;
@@ -1138,6 +1207,8 @@ static void register_virtio_9p_test(void)
                  &opts);
     qos_add_test("local/use_after_unlink", "virtio-9p", fs_use_after_unlink,
                  &opts);
+    qos_add_test("local/fid_type/atomic_claim", "virtio-9p",
+                 fs_fid_type_atomic_claim, &opts);
     qos_add_test("local/deep_absolute_path", "virtio-9p",
                  fs_deep_absolute_path, &opts);
     qos_add_test("local/xattr_limit/default", "virtio-9p",
-- 
2.47.3


