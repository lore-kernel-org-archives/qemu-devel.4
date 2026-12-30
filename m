Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E505606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 20:23:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shaner.life header.i=@shaner.life header.a=rsa-sha256 header.s=protonmail3 header.b=rjhfFeQp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xj0Bx-00068A-9E; Wed, 30 Dec 2026 15:22:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <shane@shaner.life>) id 1xizhY-00022C-B7
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 14:51:13 -0500
Received: from mail-07.mail-europe.com ([37.187.220.204])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <shane@shaner.life>) id 1xizhV-0000fA-Ih
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 14:51:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shaner.life;
 s=protonmail3; t=1798660253; x=1798919453;
 bh=2o10rcZwOt2kCUvCZucGXJAftPCdE7XoNcggTVTOoAc=;
 h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=rjhfFeQpIHgKfxcXuzhSJin48ioqLMjhu0NdKvy4bhORumhnP0jI1PstCrCUzuQ2+
 zKJhwshm+ITiIqpy0lfgHIKtpa2W8WpG4NennL719Osvo652wrmtJNGYF1onY4qieW
 TFIIUKxPG5RZhla6djdWTWs4f2FzuFrYbx8vOlyslX42WHls13QNXBMnNnhInBEJ8w
 C4xyQWqV/AMb9K5RQRGJ0jGDfMHB9Pr95Q3n9zb2a0/f3ftGPYvJEahrD9j/rXnXfD
 ntOqWJaSk39L/2QotJTjj+eIP+0Jgta7Uwxcp1zZuwOSG75JQ5lmdmJgQIVixSaKgS
 icYETotdMDucA==
X-Pm-Submission-Id: 4k010B5vkjz1DDKv
From: Shane Peters <shane@shaner.life>
To: qemu-devel@nongnu.org
Cc: qemu-block@nongnu.org, eblake@redhat.com, vsementsov@yandex-team.ru,
 kwolf@redhat.com, hreitz@redhat.com, Shane Peters <shane@shaner.life>
Subject: [PATCH] nbd/server: Send hole replies for allocated extents that read
 as zero
Date: Wed, 30 Dec 2026 19:50:29 +0000
Message-ID: <20261230195029.3992198-1-shane@shaner.life>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=37.187.220.204; envelope-from=shane@shaner.life;
 helo=mail-07.mail-europe.com
X-Spam_score_int: 4
X-Spam_score: 0.4
X-Spam_bar: /
X-Spam_report: (0.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FROM_SUSPICIOUS_NTLD=0.498,
 FROM_SUSPICIOUS_NTLD_FP=1.997, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_PDS_OTHER_BAD_TLD=0.01 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 30 Dec 2026 15:22:35 -0500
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FROM_SUSPICIOUS_NTLD,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,T_PDS_OTHER_BAD_TLD,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some storage backends, including ZFS zvols, report extents as
allocated even when their contents are entirely zero. As a result,
the NBD server transmits these zeroes in full, even when the client
has negotiated structured replies.

This is particularly noticeable during full VM backups, where a
mostly empty virtual disk can consume as much network bandwidth as
a fully populated one.

Use buffer_is_zero() to check the contents of an extent after
blk_co_pread() and send NBD_REPLY_TYPE_OFFSET_HOLE when the entire
buffer is zero.

Preserve the existing BDRV_BLOCK_ZERO fast path, which avoids
reading the extent altogether. No additional disk reads are needed,
and allocation reporting, simple replies and requests specifying
NBD_CMD_FLAG_DF remain unchanged.

In a local test using a fully allocated 128 MiB qcow2 image with
nonzero data in two 4 MiB extents, structured read reply traffic
dropped from approximately 128 MiB to 8 MiB. Fully populated
images showed no reduction in transferred bytes.

Extend the nbd-commands iotest to cover allocated zero-filled
clusters and verify that a single nonzero byte near the end of
a cluster still results in a data reply.

AI-used-for: code, tests
Signed-off-by: Shane Peters <shane@shaner.life>
---
 nbd/server.c                              | 23 +++++++++++++++--------
 tests/qemu-iotests/tests/nbd-commands     | 16 ++++++++++++++++
 tests/qemu-iotests/tests/nbd-commands.out |  4 ++--
 3 files changed, 33 insertions(+), 10 deletions(-)

diff --git a/nbd/server.c b/nbd/server.c
index 8c45f9fc43..1e1d15a159 100644
--- a/nbd/server.c
+++ b/nbd/server.c
@@ -23,6 +23,7 @@
 #include "block/export.h"
 #include "block/dirty-bitmap.h"
 #include "qapi/error.h"
+#include "qemu/cutils.h"
 #include "qemu/queue.h"
 #include "trace.h"
 #include "nbd-internal.h"
@@ -2225,7 +2226,7 @@ static int coroutine_fn nbd_co_send_sparse_read(NBDClient *client,
                                                offset + progress,
                                                size - progress, &pnum, NULL,
                                                NULL);
-        bool final;
+        bool final, zero;
 
         if (status < 0) {
             char *msg = g_strdup_printf("unable to check for holes: %s",
@@ -2237,7 +2238,19 @@ static int coroutine_fn nbd_co_send_sparse_read(NBDClient *client,
         }
         assert(pnum && pnum <= size - progress);
         final = progress + pnum == size;
-        if (status & BDRV_BLOCK_ZERO) {
+        zero = status & BDRV_BLOCK_ZERO;
+        if (!zero) {
+            ret = blk_co_pread(exp->common.blk, offset + progress, pnum,
+                               data + progress, 0);
+            if (ret < 0) {
+                error_setg_errno(errp, -ret, "reading from file failed");
+                break;
+            }
+            /* Allocated extents can also read as zeroes. */
+            zero = buffer_is_zero(data + progress, pnum);
+        }
+
+        if (zero) {
             NBDReply hdr;
             NBDStructuredReadHole chunk;
             struct iovec iov[] = {
@@ -2254,12 +2267,6 @@ static int coroutine_fn nbd_co_send_sparse_read(NBDClient *client,
             stl_be_p(&chunk.length, pnum);
             ret = nbd_co_send_iov(client, iov, 2, errp);
         } else {
-            ret = blk_co_pread(exp->common.blk, offset + progress, pnum,
-                               data + progress, 0);
-            if (ret < 0) {
-                error_setg_errno(errp, -ret, "reading from file failed");
-                break;
-            }
             ret = nbd_co_send_chunk_read(client, request, offset + progress,
                                          data + progress, pnum, final, errp);
         }
diff --git a/tests/qemu-iotests/tests/nbd-commands b/tests/qemu-iotests/tests/nbd-commands
index adfd4a495c..f76f07435c 100755
--- a/tests/qemu-iotests/tests/nbd-commands
+++ b/tests/qemu-iotests/tests/nbd-commands
@@ -192,6 +192,22 @@ class TestNbdCommands(iotests.QMPTestCase):
         self.assertEqual(self.h.pread(CLUSTER, CLUSTER), bytes(CLUSTER))
         self.assertEqual(self.h.pread(CLUSTER, 0), b'z' * CLUSTER)
 
+    def test_read_allocated_zeroes(self):
+        # A regular write leaves the cluster allocated.
+        data = bytearray(CLUSTER)
+        self.h.pwrite(data, 0)
+        self.assertEqual(self.block_status(CLUSTER)['base:allocation'],
+                         [(CLUSTER, 0)])
+        self.assertEqual(self.read_chunks(CLUSTER, 0),
+                         [(0, CLUSTER, nbd.READ_HOLE)])
+
+        # Leave the first, middle and last bytes zero.
+        data[CLUSTER - 512] = 1
+        self.h.pwrite(data, 0)
+        self.assertEqual(self.read_chunks(CLUSTER, 0),
+                         [(0, CLUSTER, nbd.READ_DATA)])
+        self.assertEqual(self.h.pread(CLUSTER, 0), data)
+
     def test_read_dont_fragment(self):
         self.make_sparse()
 
diff --git a/tests/qemu-iotests/tests/nbd-commands.out b/tests/qemu-iotests/tests/nbd-commands.out
index 281b69efea..fa16b5ccef 100644
--- a/tests/qemu-iotests/tests/nbd-commands.out
+++ b/tests/qemu-iotests/tests/nbd-commands.out
@@ -1,5 +1,5 @@
-............
+.............
 ----------------------------------------------------------------------
-Ran 12 tests
+Ran 13 tests
 
 OK
-- 
2.47.3


