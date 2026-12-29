Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64474606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 12:51:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O7gHzPXV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiWer-0000zB-H1; Tue, 29 Dec 2026 07:50:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <justiceupholdyqm@gmail.com>)
 id 1xiWTZ-00049N-7V
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 07:38:50 -0500
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <justiceupholdyqm@gmail.com>)
 id 1xiWTW-0005gK-QO
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 07:38:48 -0500
Received: by mail-dy1-x1329.google.com with SMTP id
 5a478bee46e88-38abd922fc3so9711386eec.0
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 04:38:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798547925; x=1799152725; darn=nongnu.org;
 h=mime-version:content-transfer-encoding:content-type:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=jlxrNuk+P2KnkWEtn1Vk9Hllplq9nFt3mmOgmNJ1gPQ=;
 b=O7gHzPXVa7zYw2ZBXVA81y4ysYu7uEalFNcdOLOMUjaq9of5U4KU+cQy7vKFaNDpht
 hOT0njvmxO9Mz2VrSP1Tqmcdmjyu0rt/qQZPPAH0ewSgqLaUrG2Ubr88BShBXsXTDVUp
 QUETLLwcFHTZlTcP5AN6HAofJUtc6VBD7W1/lisL+hU0kcAJ81wXXbIF7l5mmaB4bKrS
 Xzbim6ntp8TkBqOFxn+Y52HNP4ILd6yb0sCVzqZNO7ZmU0ce8BLHVFZsL9Evo6unEZlb
 HwedV9+ywBu9M34eBcXL7pQE90HUh/oDZKuDoZuYUOXWhl4ugh8dnG33EtlXIAXeblBb
 nhTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798547925; x=1799152725;
 h=mime-version:content-transfer-encoding:content-type:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=jlxrNuk+P2KnkWEtn1Vk9Hllplq9nFt3mmOgmNJ1gPQ=;
 b=BNuVB++Yg3kkUSJhVvhdtzzpvF9+o8/zFBIa5s3ID5Y5Moi0nec6w0TeBIFGYG0tRq
 J8Gb8R/0QVVuVjEvykkqH7egf/k577RGaNm6O8pDdhCtpZTdYl9j9iz2f2ueE/IyUl9q
 3F3oYQ75zMqpThUimLLrRZJqDBWZcTXnrVP1f47ugk6ZoRCua9+Djv68mmMfFy7+/y9R
 DN4kWA2oPJtvOO79cvho63z131zq4vYFzXJbe/N6RahBJA845Dv7Eu9CnX+m6bLMetar
 HPe0O4R4a838U++S+AvgJDjG3wLSl6ZovGc20yIyMUFmPA+VtBaDqP4ji7tsTqijnVqU
 92lw==
X-Gm-Message-State: AB4q+uGY2yQHXzd9HSHPufuKufInBfAP1OiHso7nkiySmU22pA0sV69D
 eVBkn4y3RG0Sf7z8A4i19Gla5GfMn01pKS6B7YhNaOV8OEiXEzcjcCUADjqr+xQGlauTVA==
X-Gm-Gg: AZFdTZdBtlsiF+fh05+17xAmp6u3i3Cj7cEBzNJxf/Nu2WTQOeB6lMg1XVbrKon5GSN
 Y69FwJ9dhNb+HvS7xJN8sZE2BKqwrciiWcyl9KJNj9JAcfm+VThNlhe2PFBBpp6PUiw3wukqi+F
 oTSALu4Nvjq0SezAilLS7Yc8x32wUIJxxXFXXdSOvYbNzoA9kIGUvIn9/4neyVHVhDScOyOoYKg
 VMBjQnjOLmh5pm5FC8qLbolgE6APoxYrMY0S/iJ7qmPIEaqLTwJlXuxzadwfuG1OurU33TL8eS8
 vAOGAb0lyAUr8isKd3a8WoS6yRpPprzJ9kr2yED2BlhGAMDfPTEDBsghg6+tj8liNGWv1ZAFHiq
 3qgkvn112WwQTDz3SYDG34khoKeOHeRgYeK/4g6n8tNeCDFHLOIK5iWqOr5ffLJbrz0usdOMZy0
 P06ar9Wxw6NTOvpUAROXv2TNDypFt0OX5hWHNcir12yo0FkYNWcskoACR8UJqpemJFWXsO4Uvcb
 e9H0ytcmAP224idnr+EKlBTeNZdpr0NBVQnQ/vs+OmlwF/wfjbrtX9ZvaTGkmauBvULeoAKEvDt
 z1uzNyUE2xUfjkdCL3K8OR3x/6+PKEDjukAGOyayWeioHSt0D1GwQAgiE770ceLA4Eb+73ni/lD
 /gR+XxjimU48UeoC3W2mDfMHP5GHtvddhNYbDIw==
X-Received: by 2002:a05:7300:7481:b0:361:167c:2364 with SMTP id
 5a478bee46e88-38b2783baeamr42787510eec.8.1798547924545; 
 Tue, 29 Dec 2026 04:38:44 -0800 (PST)
Received: from tmp28b4h2ya.eml (209-87-93-164.client.dsl.net. [209.87.93.164])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d032063cdsm61475689eec.29.2026.12.29.04.38.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 04:38:44 -0800 (PST)
From: Hanyang Zhou <justiceupholdyqm@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-block@nongnu.org, Stefan Hajnoczi <stefanha@redhat.com>
Subject: [PATCH RFC] virtio-blk: reject migration on logical block size
 mismatch
Date: Tue, 29 Dec 2026 20:38:38 +0800
Message-ID: <179854791848.43532.8107273673713394005@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1329;
 envelope-from=justiceupholdyqm@gmail.com; helo=mail-dy1-x1329.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 29 Dec 2026 07:50:15 -0500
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

virtio-blk advertises its logical block size to the guest through
virtio_blk_config.blk_size.  If the destination is started with a different
logical_block_size, migration currently completes, but the guest keeps the
block size it cached before migration.  The destination then rejects
requests that are not aligned to its local logical block size in
virtio_blk_sect_range_ok(), and the guest sees I/O errors after a migration
that reported success.

Reproducer (x86_64, QEMU 11.1.0): migrate a guest whose virtio-blk
device uses logical_block_size=512 to a destination using 4096.  Migration
reports "completed"; a subsequent 512-byte O_DIRECT read from the guest
fails with EIO.  A same-version control migration with 512 on both sides
succeeds.

Impact: guest-visible correctness/availability -- the guest loses access to
its disk after an otherwise successful migration.

Fix: after the virtio subsections are loaded, compare the source's migrated
blk_size (and physical_block_exp when VIRTIO_BLK_F_TOPOLOGY is negotiated)
with the destination's BlockConf.  On mismatch, error_report() and return
-EINVAL from vmstate_virtio_blk.post_load, so the destination refuses the
incoming stream instead of silently accepting an unusable configuration.
The source may still report the precopy migration as completed; the failure
is reported by the destination's load path.  Same-config migrations are
unchanged.

The check is in post_load rather than virtio_blk_load_device because
virtio_load() poisons device_endian until the endianness subsection is
loaded (hw/virtio/virtio.c); reading vdev->config in .load would misread
legacy big-endian configs.

Limitations: the check only fires when the source materialized its config
(the guest read blk_size, as a normal driver does); a source that never
read it has no cached value and is not rejected.  Guests that did not
negotiate VIRTIO_BLK_F_BLK_SIZE are also skipped.

The patch includes a qtest that migrates a virtio-blk-pci device with
logical_block_size=512 to a destination using 4096 (expected load failure
with the diagnostic above) and a 512/512 control (expected completion).

Signed-off-by: Hanyang Zhou <justiceupholdyqm@gmail.com>
---
 hw/block/virtio-blk.c         |  50 +++++++++
 tests/qtest/virtio-blk-test.c | 199 ++++++++++++++++++++++++++++++++++
 2 files changed, 249 insertions(+)

diff --git a/hw/block/virtio-blk.c b/hw/block/virtio-blk.c
index d9c3db3..ed9edbd 100644
--- a/hw/block/virtio-blk.c
+++ b/hw/block/virtio-blk.c
@@ -1479,6 +1479,55 @@ static void virtio_blk_save_device(VirtIODevice *vdev, QEMUFile *f)
     qemu_put_sbyte(f, 0);
 }
 
+static int virtio_blk_check_migrated_config(VirtIOBlock *s)
+{
+    VirtIODevice *vdev = VIRTIO_DEVICE(s);
+    const struct virtio_blk_config *blkcfg =
+        (const struct virtio_blk_config *)vdev->config;
+    uint32_t src_blk_size;
+
+    /*
+     * Without VIRTIO_BLK_F_BLK_SIZE the guest assumes 512-byte logical
+     * blocks and never reads blk_size.  Nothing was cached in the guest,
+     * so this narrow check has nothing to validate.
+     */
+    if (!virtio_vdev_has_feature(vdev, VIRTIO_BLK_F_BLK_SIZE)) {
+        return 0;
+    }
+
+    src_blk_size = virtio_ldl_p(vdev, &blkcfg->blk_size);
+    if (src_blk_size == 0) {
+        /*
+         * The source never materialized its config (the guest did not read
+         * it), so it cannot have cached a block size.  Do not reject.
+         */
+        return 0;
+    }
+
+    if (src_blk_size != s->conf.conf.logical_block_size) {
+        error_report("virtio-blk: source logical block size %" PRIu32
+                     " differs from destination %u",
+                     src_blk_size, s->conf.conf.logical_block_size);
+        return -EINVAL;
+    }
+
+    if (virtio_vdev_has_feature(vdev, VIRTIO_BLK_F_TOPOLOGY) &&
+        blkcfg->physical_block_exp != get_physical_block_exp(&s->conf.conf)) {
+        error_report("virtio-blk: source physical block exponent %u differs "
+                     "from destination %u", blkcfg->physical_block_exp,
+                     get_physical_block_exp(&s->conf.conf));
+        return -EINVAL;
+    }
+
+    return 0;
+}
+
+static int virtio_blk_post_load(void *opaque, int version_id)
+{
+    (void)version_id;
+    return virtio_blk_check_migrated_config(VIRTIO_BLK(opaque));
+}
+
 static int virtio_blk_load_device(VirtIODevice *vdev, QEMUFile *f,
                                   int version_id)
 {
@@ -2044,6 +2093,7 @@ static const VMStateDescription vmstate_virtio_blk = {
     .name = "virtio-blk",
     .minimum_version_id = 2,
     .version_id = 2,
+    .post_load = virtio_blk_post_load,
     .fields = (const VMStateField[]) {
         VMSTATE_VIRTIO_DEVICE,
         VMSTATE_END_OF_LIST()
diff --git a/tests/qtest/virtio-blk-test.c b/tests/qtest/virtio-blk-test.c
index a7e864e..d4721d1 100644
--- a/tests/qtest/virtio-blk-test.c
+++ b/tests/qtest/virtio-blk-test.c
@@ -10,6 +10,7 @@
 
 #include "qemu/osdep.h"
 #include "libqtest-single.h"
+#include "qobject/qdict.h"
 #include "qemu/bswap.h"
 #include "qemu/module.h"
 #include "standard-headers/linux/virtio_blk.h"
@@ -865,6 +866,192 @@ static void get_id_serial_short_trunc(void *obj, void *data,
     qvirtqueue_cleanup(blk_if->vdev->bus, vq, t_alloc);
 }
 
+static void *virtio_blk_migration_setup(GString *cmd_line, void *arg)
+{
+    g_string_append(cmd_line,
+                    " -drive if=none,id=drive0,file=null-co://,"
+                    "file.read-zeroes=on,format=raw ");
+    return arg;
+}
+
+static bool file_contains(const char *path, const char *needle)
+{
+    gchar *contents = NULL;
+    bool found;
+
+    if (!g_file_get_contents(path, &contents, NULL, NULL)) {
+        return false;
+    }
+    found = strstr(contents, needle) != NULL;
+    g_free(contents);
+    return found;
+}
+
+static void wait_for_migration_status(QTestState *s, const char *want,
+                                      const char *alt)
+{
+    char last[64] = "(none)";
+    int i;
+
+    for (i = 0; i < 300; i++) {
+        QDict *rsp = qtest_qmp(s, "{\"execute\": \"query-migrate\"}");
+        QDict *ret = qdict_get_qdict(rsp, "return");
+        const char *status = ret ? qdict_get_try_str(ret, "status") : NULL;
+
+        if (!g_strcmp0(status, want) ||
+            (alt && !g_strcmp0(status, alt))) {
+            qobject_unref(rsp);
+            return;
+        }
+        if (status) {
+            g_strlcpy(last, status, sizeof(last));
+        } else {
+            g_strlcpy(last, "(no status)", sizeof(last));
+        }
+        qobject_unref(rsp);
+        g_usleep(100 * 1000);
+    }
+    g_test_message("timed out waiting for %s, last status %s", want, last);
+    g_assert_not_reached();
+}
+
+/*
+ * Migrate a virtio-blk-pci device to a destination whose
+ * logical_block_size is either identical (mismatch == false) or 4096
+ * instead of 512 (mismatch == true).  The latter must fail the load
+ * with the block size diagnostic.
+ */
+static void test_migrate_block_size(void *obj, bool mismatch,
+                                    QGuestAllocator *t_alloc)
+{
+    QVirtioBlkPCI *blk = obj;
+    QVirtioPCIDevice *pdev = &blk->pci_vdev;
+    QVirtioDevice *dev = &pdev->vdev;
+    const char *src_cmd = qos_get_current_command_line();
+    const char *needle = "logical_block_size=512";
+    const char *pos;
+    g_autofree gchar *tmpfs = NULL;
+    g_autofree gchar *mig_path = NULL;
+    g_autofree gchar *uri = NULL;
+    g_autofree gchar *dst_cmd = NULL;
+    g_autofree gchar *dst_args = NULL;
+    QTestState *to;
+    QDict *rsp;
+    uint64_t features;
+    uint32_t blk_size;
+    GError *err = NULL;
+    int i;
+#ifndef _WIN32
+    g_autofree gchar *dst_log = NULL;
+    g_autofree gchar *dst_bin = NULL;
+    g_autofree gchar *saved_bin = NULL;
+#endif
+
+    features = qvirtio_get_features(dev);
+    g_assert_true(features & (1ULL << VIRTIO_BLK_F_BLK_SIZE));
+    g_assert_true(features & (1ULL << VIRTIO_F_VERSION_1));
+    features &= ~(QVIRTIO_F_BAD_FEATURE | (1u << VIRTIO_BLK_F_SCSI));
+    qvirtio_set_features(dev, features);
+
+    /*
+     * Read blk_size once.  This materializes the source config, as a
+     * guest driver probe would, so the migrated config carries 512.
+     */
+    blk_size = qvirtio_config_readl(dev,
+                    offsetof(struct virtio_blk_config, blk_size));
+    g_assert_cmpuint(blk_size, ==, 512);
+
+    tmpfs = g_dir_make_tmp("virtio-blk-migrate-XXXXXX", &err);
+    g_assert_no_error(err);
+    g_assert_nonnull(tmpfs);
+    mig_path = g_strdup_printf("%s/socket.mig", tmpfs);
+    uri = g_strdup_printf("unix:%s", mig_path);
+
+    pos = strstr(src_cmd, needle);
+    g_assert_nonnull(pos);
+    if (mismatch) {
+        dst_cmd = g_strdup_printf("%.*slogical_block_size=4096,physical_block_size=4096%s",
+                                  (int)(pos - src_cmd), src_cmd,
+                                  pos + strlen(needle));
+    } else {
+        dst_cmd = g_strdup(src_cmd);
+    }
+    dst_args = g_strdup_printf("%s%s -incoming %s", dst_cmd,
+                               strstr(dst_cmd, "id=drive0") ? "" :
+                               " -drive if=none,id=drive0,"
+                               "file=null-co://,"
+                               "file.read-zeroes=on,format=raw",
+                               uri);
+
+#ifndef _WIN32
+    /*
+     * libqtest does not capture QEMU stderr and spawns QEMU through a
+     * shell on POSIX, so redirect the destination stderr to a file to
+     * check the error_report() diagnostic.  Windows uses CreateProcess,
+     * where this redirection is unavailable; the migration status check
+     * below still runs there.
+     */
+    saved_bin = g_strdup(g_getenv("QTEST_QEMU_BINARY"));
+    dst_log = g_strdup_printf("%s/destination.stderr", tmpfs);
+    dst_bin = g_strdup_printf("%s 2>%s", qtest_qemu_binary(NULL), dst_log);
+    g_setenv("QTEST_QEMU_BINARY", dst_bin, TRUE);
+#endif
+    to = qtest_init(dst_args);
+#ifndef _WIN32
+    g_setenv("QTEST_QEMU_BINARY", saved_bin, TRUE);
+#endif
+
+    if (mismatch) {
+        /* The destination exits after rejecting the migration stream. */
+        qtest_set_expected_status(to, 1);
+    }
+
+    rsp = qtest_qmp(global_qtest,
+                    "{\"execute\": \"migrate\", \"arguments\": "
+                    "{\"uri\": %s}}", uri);
+    g_assert(qdict_haskey(rsp, "return"));
+    qobject_unref(rsp);
+
+    /*
+     * A destination post_load failure does not revert the source precopy
+     * status; the authoritative evidence is the destination log and its
+     * exit status below.  Accept either terminal status on the source.
+     */
+    wait_for_migration_status(global_qtest, "completed",
+                              mismatch ? "failed" : NULL);
+
+    if (mismatch) {
+#ifndef _WIN32
+        for (i = 0; i < 50; i++) {
+            if (file_contains(dst_log, "virtio-blk: source logical block "
+                              "size 512 differs from destination 4096")) {
+                break;
+            }
+            g_usleep(100 * 1000);
+        }
+        g_assert_cmpint(i, <, 50);
+#endif
+    } else {
+        qtest_qmp_eventwait(to, "RESUME");
+    }
+
+    qtest_quit(to);
+    g_unlink(mig_path);
+    g_rmdir(tmpfs);
+}
+
+static void test_migrate_block_size_mismatch(void *obj, void *data,
+                                             QGuestAllocator *t_alloc)
+{
+    test_migrate_block_size(obj, true, t_alloc);
+}
+
+static void test_migrate_block_size_same(void *obj, void *data,
+                                         QGuestAllocator *t_alloc)
+{
+    test_migrate_block_size(obj, false, t_alloc);
+}
+
 static void *virtio_blk_test_setup(GString *cmd_line, void *arg)
 {
     char *tmp_path = drive_create();
@@ -898,6 +1085,18 @@ static void register_virtio_blk_test(void)
     qos_add_test("hotplug", "virtio-blk-pci", pci_hotplug, &opts);
 
     /* serial number tests */
+    {
+        QOSGraphTestOptions mig_opts = {
+            .before = virtio_blk_migration_setup,
+            .edge.extra_device_opts = "logical_block_size=512",
+        };
+
+        qos_add_test("migrate/block-size-mismatch", "virtio-blk-pci",
+                     test_migrate_block_size_mismatch, &mig_opts);
+        qos_add_test("migrate/block-size-same", "virtio-blk-pci",
+                     test_migrate_block_size_same, &mig_opts);
+    }
+
     opts.edge.extra_device_opts = "serial=abc";
     qos_add_test("get_id/serial_short", "virtio-blk",
                  get_id_serial_short, &opts);
-- 
2.34.1


