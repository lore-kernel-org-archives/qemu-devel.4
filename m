Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73DD5606A335
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:51:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ufR3mz/0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xinWH-0002nZ-1B; Wed, 30 Dec 2026 01:50:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <equinoxisadev@gmail.com>)
 id 1xinWE-0002ZV-13
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 01:50:42 -0500
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <equinoxisadev@gmail.com>)
 id 1xinWB-0004LM-Fm
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 01:50:41 -0500
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2f7726a6457so32494925ad.2
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 22:50:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798613438; x=1799218238; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5gPNudGX0ISz/2c/OpMpkb+66ZeHeySaR1PWj6rwJto=;
 b=ufR3mz/0HsQyldqQHKspXWBCRe4wtYXlEhBE12+75va91b1vLFHfniKEvkO+bBj3Hz
 AIH8n/aEMrR801OIVQE69h0jw9fAcostUGdVxCTHJyCaWFQLsZwJySfTuiBT8t/US+/l
 hBueAIq3Rnaufp6uddHIbwUxSoGzPVQbsyc2LXduixszyFf76mLLf+50o5rWYA2+zqMg
 QtQOtWp6WPfRoIZ0JjRo00KLPj1dy5XW5yh2k3sMxVsXVAQJKWKSx6+aMRQMD1wWNv0S
 n6csCIQtu6tfi4R3gZLThn2JnszS+DWThT1AHueay2cR6pRlvZU0H2sPFcS1tdr+evjH
 ytgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798613438; x=1799218238;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=5gPNudGX0ISz/2c/OpMpkb+66ZeHeySaR1PWj6rwJto=;
 b=2uDspVjAneu7iFSS3VyOU5JdyCboVloWj56pXJbqZ5yXB1GSyAtk4adzuO7k1RQ0x9
 OWSCjQLoSYkMZgSjcXtao24aXgkWquT9Au/WjIorHtT+6w4JnD+UX8LPbJs9T7Low4hO
 bFkSDMk9l9vGzryRnOaSfgHuSEb844XdaZtI5xFTsKCpK8Mji2mGQY0HRAXdqD4xkTuC
 6ubjIMADYqXXn31IvUtAupkxzgLxmTrpgjC7FV4Zx+w6C9bhz1bPLkCX5mFFOH3zKy5i
 WF6ZKlTPNIlgT3SUAcIcCSsvWWOTMEN8RY1I17KYAqNBzcLNeGDL6xMMCJges1Q+W1sA
 nnkA==
X-Gm-Message-State: AB4q+uFOeyeQ0MT93zXCay8xJGc7yIyk7/UlWhAG0tCYSMJUCYk0e+z5
 M4JOFN8Vn6SyE0xYeylDWDyS7O94nV/cgMUmGr46sisoUOhq5/FeJbrHBn6wQocczdk=
X-Gm-Gg: AZFdTZes1ImHzMZcqbCPKI3VwXSRPP+qMHJicoHSf9V51pUWTxWKDMAFHYrt+VXd4+R
 tck3PUJDtnu7952htsvGb6uOSIEDIMRLdN9YhBrSvt601qv+gx+C5Fou+et0uZzHYz5Wi3cfreg
 JjIk8pa7S3ynMRpVMSSJs+s9JexILDyo2A9uNCEGQwos5Z7z0XDMTrc3xeopQJ0MrI73bwdjLv+
 qBLMylJysmckHtIA69US+WQgOwzXP6I3aZmvJjZBd16TTR2UtKw1/jXoMPptK3JdE13zo5qx3Iv
 zFFqQdZ19N8i1Q2kLF1GHkLC8BZEjTwGaa6y3ZmI+Mdajpjw6DzLtdVz05d1OATGOkGix4uNTo0
 3quridEd87L52+jNYRgMPMtxGm3N+D1i1Ll206i9i2qFkQ35F7fUofQ7aAO9IdKumF0+3CouAyy
 Pug5iUbsXGbrU/mCww/9lpoEd4EarL7TNFr+bIH2k0gKWcZb/6XRGbPtrNrHNucnPJNMm/13znl
 xymGp9V4WoXHR8GihwPCDbIm39t+M6hYxgJhAlZz/WF/L18NUqziby8fhgSBBc2s7/H2fCueQFh
 ah2tbFxzNVI1VJbku990L4klTu3/hTIJn19UbL7sCULkujSP9xpkkqi29yiQEHXCDdyshi8NE0X
 NEl7L6xO2
X-Received: by 2002:a17:902:ce81:b0:2f0:2250:7abd with SMTP id
 d9443c01a7336-2f77228eb5cmr217498165ad.10.1798613437964; 
 Tue, 29 Dec 2026 22:50:37 -0800 (PST)
Received: from omarchy ([183.82.109.90]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7c58b880fsm103366795ad.15.2026.12.29.22.50.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 22:50:37 -0800 (PST)
From: Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
To: qemu-devel@nongnu.org
Cc: deller@gmx.de, mr_lalley@yahoo.com, pbonzini@redhat.com, fam@euphon.net,
 farosas@suse.de, lvivier@redhat.com, pierrick.bouvier@oss.qualcomm.com,
 Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
Subject: [PATCH 17/17] tests/qtest/virtio-scsi: add scsi-tape EOM and I/O
 error tests
Date: Wed, 30 Dec 2026 12:17:54 +0530
Message-ID: <88e675e133f9087f3c42b3d80b5c0e96bf678056.1798611984.git.equinoxisadev@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798611984.git.equinoxisadev@gmail.com>
References: <cover.1798611984.git.equinoxisadev@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::633;
 envelope-from=equinoxisadev@gmail.com; helo=mail-pl1-x633.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add three virtio-scsi qtests (tape-eom-io-error, tape-write-io-error,
and tape-volume-overflow) using blkdebug write error injection and
capacity-mb=1 to verify IO_ERROR vs VOLUME_OVERFLOW handling.

Signed-off-by: Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
AI-used-for: tests
Reviewed-by: Helge Deller <deller@gmx.de>
---
 tests/qtest/virtio-scsi-test.c | 238 +++++++++++++++++++++++++++++++++
 1 file changed, 238 insertions(+)

diff --git a/tests/qtest/virtio-scsi-test.c b/tests/qtest/virtio-scsi-test.c
index 55feb9e222..be8b3b0141 100644
--- a/tests/qtest/virtio-scsi-test.c
+++ b/tests/qtest/virtio-scsi-test.c
@@ -775,6 +775,185 @@ static void test_tape_early_warning(void *obj, void *data,
     tape_finish(vs);
 }
 
+/*
+ * Inject write errors at sector boundaries (512, 1024, 1536) so the
+ * data/marker writes succeed and only the trailing end-of-medium marker
+ * write in scsi_tape_mark_end() fails.  Each command must report
+ * ABORTED COMMAND (IO_ERROR) rather than GOOD.
+ */
+static void test_tape_eom_io_error(void *obj, void *data,
+                                   QGuestAllocator *t_alloc)
+{
+    QVirtioSCSI *scsi = obj;
+    QVirtioSCSIQueues *vs;
+    struct virtio_scsi_cmd_resp resp;
+    const uint8_t write_504[VIRTIO_SCSI_CDB_SIZE] = { WRITE_6, 0, 0, 1, 0xf8 };
+    const uint8_t write_500[VIRTIO_SCSI_CDB_SIZE] = { WRITE_6, 0, 0, 1, 0xf4 };
+    const uint8_t wfm_1[VIRTIO_SCSI_CDB_SIZE] = { WRITE_FILEMARKS, 0, 0, 0, 1 };
+    const uint8_t erase_short[VIRTIO_SCSI_CDB_SIZE] = { ERASE, 0 };
+    const uint8_t erase_long[VIRTIO_SCSI_CDB_SIZE] = { ERASE, 1 };
+    uint8_t buf[504];
+
+    memset(buf, 0x55, sizeof(buf));
+
+    alloc = t_alloc;
+    vs = qvirtio_scsi_init_queues(scsi->vdev);
+    tape_start(vs);
+
+    /*
+     * WRITE(6) of 504 bytes occupies [0, 512); the EOM marker at 512
+     * hits blkdebug's sector 1 error rule (once=on).
+     */
+    tape_cmd(vs, write_504, NULL, 0, buf, 504, &resp);
+    tape_assert_sense(&resp, ABORTED_COMMAND, 0x00, 0x06);
+
+    /*
+     * Advance to offset 1020 with a 500-byte record (512 + 508 = 1020,
+     * EOM at [1020, 1024) succeeds), then WRITE FILEMARKS puts the
+     * filemark at [1020, 1024) and its EOM at 1024 (sector 2, once=on).
+     */
+    g_assert_cmphex(tape_cmd(vs, write_500, NULL, 0, buf, 500, &resp),
+                    ==, GOOD);
+    tape_cmd(vs, wfm_1, NULL, 0, NULL, 0, &resp);
+    tape_assert_sense(&resp, ABORTED_COMMAND, 0x00, 0x06);
+
+    /*
+     * Advance to offset 1532 with a 500-byte record (1024 + 508 = 1532,
+     * EOM at [1532, 1536) succeeds), then short ERASE puts the gap at
+     * [1532, 1536) and its EOM at 1536 (sector 3, once=off).
+     */
+    g_assert_cmphex(tape_cmd(vs, write_500, NULL, 0, buf, 500, &resp),
+                    ==, GOOD);
+    tape_cmd(vs, erase_short, NULL, 0, NULL, 0, &resp);
+    tape_assert_sense(&resp, ABORTED_COMMAND, 0x00, 0x06);
+
+    /*
+     * Long ERASE at offset 1536 truncates cleanly, then its EOM write
+     * at 1536 hits the persistent sector 3 rule again.
+     */
+    tape_cmd(vs, erase_long, NULL, 0, NULL, 0, &resp);
+    tape_assert_sense(&resp, ABORTED_COMMAND, 0x00, 0x06);
+
+    tape_finish(vs);
+}
+
+/*
+ * Inject write errors inside scsi_tape_write_record() and
+ * scsi_tape_write_marker(): host I/O failures must report ABORTED COMMAND
+ * (IO_ERROR), not VOLUME_OVERFLOW.
+ */
+static void test_tape_write_io_error(void *obj, void *data,
+                                     QGuestAllocator *t_alloc)
+{
+    QVirtioSCSI *scsi = obj;
+    QVirtioSCSIQueues *vs;
+    struct virtio_scsi_cmd_resp resp;
+    const uint8_t select_6[VIRTIO_SCSI_CDB_SIZE] = { MODE_SELECT, 0x10,
+                                                     0, 0, 12 };
+    uint8_t select_256[12] = { 0, 0, 0x10, 8, 0, 0, 0, 0, 0, 0, 1, 0 };
+    const uint8_t write_100[VIRTIO_SCSI_CDB_SIZE] = { WRITE_6, 0, 0, 0, 100 };
+    const uint8_t write_2blk[VIRTIO_SCSI_CDB_SIZE] = { WRITE_6, 1, 0, 0, 2 };
+    const uint8_t write_748[VIRTIO_SCSI_CDB_SIZE] = { WRITE_6, 0, 0,
+                                                      0x02, 0xec };
+    const uint8_t wfm_2[VIRTIO_SCSI_CDB_SIZE] = { WRITE_FILEMARKS, 0, 0, 0, 2 };
+    const uint8_t erase_short[VIRTIO_SCSI_CDB_SIZE] = { ERASE, 0 };
+    uint8_t buf[748];
+    bool bop;
+
+    memset(buf, 0xaa, sizeof(buf));
+
+    alloc = t_alloc;
+    vs = qvirtio_scsi_init_queues(scsi->vdev);
+    tape_start(vs);
+
+    /*
+     * Variable WRITE(6) at pos 0 hits blkdebug sector 0 (once=on) on the
+     * record header write; position must remain at BOP.
+     */
+    tape_cmd(vs, write_100, NULL, 0, buf, 100, &resp);
+    tape_assert_sense(&resp, ABORTED_COMMAND, 0x00, 0x06);
+    g_assert_cmpuint(tape_read_position(vs, &bop), ==, 0);
+    g_assert(bop);
+
+    /*
+     * Fixed WRITE(6) of two 256-byte blocks: block 0 writes [0, 264)
+     * cleanly, block 1 crosses offset 512 (sector 1, once=on) and fails
+     * with IO_ERROR rather than VOLUME_OVERFLOW.
+     */
+    g_assert_cmphex(tape_cmd(vs, select_6, NULL, 0, select_256,
+                             sizeof(select_256), &resp), ==, GOOD);
+    tape_cmd(vs, write_2blk, NULL, 0, buf, 512, &resp);
+    tape_assert_sense(&resp, ABORTED_COMMAND, 0x00, 0x06);
+    g_assert_cmpuint(tape_read_position(vs, &bop), ==, 1);
+
+    /*
+     * Advance from offset 264 to 1020 with a 748-byte record (756 bytes
+     * on medium, EOM at [1020, 1024)), then WRITE FILEMARKS count=2 writes
+     * the first filemark at [1020, 1024) and fails the second at 1024
+     * (sector 2, once=off).
+     */
+    g_assert_cmphex(tape_cmd(vs, write_748, NULL, 0, buf, 748, &resp),
+                    ==, GOOD);
+    tape_cmd(vs, wfm_2, NULL, 0, NULL, 0, &resp);
+    tape_assert_sense(&resp, ABORTED_COMMAND, 0x00, 0x06);
+    g_assert_cmpuint(tape_read_position(vs, &bop), ==, 3);
+
+    /* Short ERASE at offset 1024 hits persistent sector 2 on the gap write. */
+    tape_cmd(vs, erase_short, NULL, 0, NULL, 0, &resp);
+    tape_assert_sense(&resp, ABORTED_COMMAND, 0x00, 0x06);
+
+    tape_finish(vs);
+}
+
+/*
+ * Exceeding capacity-mb=1 must still report VOLUME_OVERFLOW + EOM with
+ * the unwritten residue for WRITE(6), WRITE FILEMARKS, and short ERASE.
+ */
+static void test_tape_volume_overflow(void *obj, void *data,
+                                      QGuestAllocator *t_alloc)
+{
+    QVirtioSCSI *scsi = obj;
+    QVirtioSCSIQueues *vs;
+    struct virtio_scsi_cmd_resp resp;
+    const uint8_t write_512k[VIRTIO_SCSI_CDB_SIZE] = { WRITE_6, 0,
+                                                       0x08, 0x00, 0x00 };
+    const uint8_t write_fill[VIRTIO_SCSI_CDB_SIZE] = { WRITE_6, 0,
+                                                       0x07, 0xff, 0xe8 };
+    const uint8_t wfm_2[VIRTIO_SCSI_CDB_SIZE] = { WRITE_FILEMARKS, 0, 0, 0, 2 };
+    const uint8_t erase_short[VIRTIO_SCSI_CDB_SIZE] = { ERASE, 0 };
+    g_autofree uint8_t *big = g_malloc0(524288);
+
+    alloc = t_alloc;
+    vs = qvirtio_scsi_init_queues(scsi->vdev);
+    tape_start(vs);
+
+    /* 512 KiB record (524296 bytes on medium): fits, triggers early warning. */
+    tape_cmd(vs, write_512k, NULL, 0, big, 524288, &resp);
+    tape_assert_sense(&resp, 0x40 | NO_SENSE, 0x00, 0x02);
+    g_assert_cmpuint(tape_sense_info(&resp), ==, 0);
+
+    /* A second 512 KiB record exceeds 1 MiB: VOLUME_OVERFLOW, residue 512K. */
+    tape_cmd(vs, write_512k, NULL, 0, big, 524288, &resp);
+    tape_assert_sense(&resp, 0x40 | VOLUME_OVERFLOW, 0x00, 0x02);
+    g_assert_cmpuint(tape_sense_info(&resp), ==, 524288);
+
+    /* Fill up to 1048568 bytes (8 bytes left: room for 1 marker + EOM). */
+    tape_cmd(vs, write_fill, NULL, 0, big, 524264, &resp);
+    tape_assert_sense(&resp, 0x40 | NO_SENSE, 0x00, 0x02);
+
+    /* WRITE FILEMARKS count=2 writes 1 filemark and overflows (residue 1). */
+    tape_cmd(vs, wfm_2, NULL, 0, NULL, 0, &resp);
+    tape_assert_sense(&resp, 0x40 | VOLUME_OVERFLOW, 0x00, 0x02);
+    g_assert_cmpuint(tape_sense_info(&resp), ==, 1);
+
+    /* Short ERASE has no room left (only 4 bytes for EOM): VOLUME_OVERFLOW. */
+    tape_cmd(vs, erase_short, NULL, 0, NULL, 0, &resp);
+    tape_assert_sense(&resp, 0x40 | VOLUME_OVERFLOW, 0x00, 0x02);
+    g_assert_cmpuint(tape_sense_info(&resp), ==, 0);
+
+    tape_finish(vs);
+}
+
 static void tape_setup(GString *cmd_line, const char *options)
 {
     int fd;
@@ -807,6 +986,57 @@ static void *virtio_scsi_setup_tape_capacity(GString *cmd_line, void *arg)
     return arg;
 }
 
+static void *virtio_scsi_setup_tape_eom_io_error(GString *cmd_line, void *arg)
+{
+    int fd;
+
+    fd = g_file_open_tmp("qtest-tape.XXXXXX", &tape_path, NULL);
+    g_assert(fd >= 0);
+    close(fd);
+    g_string_append_printf(
+        cmd_line,
+        " -blockdev driver=file,filename=%s,node-name=tape-file"
+        " -blockdev driver=blkdebug,image=tape-file,node-name=tape-dbg"
+        ",inject-error.0.event=none,inject-error.0.iotype=write"
+        ",inject-error.0.errno=5,inject-error.0.sector=1"
+        ",inject-error.0.once=on"
+        ",inject-error.1.event=none,inject-error.1.iotype=write"
+        ",inject-error.1.errno=5,inject-error.1.sector=2"
+        ",inject-error.1.once=on"
+        ",inject-error.2.event=none,inject-error.2.iotype=write"
+        ",inject-error.2.errno=5,inject-error.2.sector=3"
+        ",inject-error.2.once=off"
+        " -device scsi-tape,drive=tape-dbg,lun=0,scsi-id=1",
+        tape_path);
+    return arg;
+}
+
+static void *virtio_scsi_setup_tape_write_io_error(GString *cmd_line,
+                                                   void *arg)
+{
+    int fd;
+
+    fd = g_file_open_tmp("qtest-tape.XXXXXX", &tape_path, NULL);
+    g_assert(fd >= 0);
+    close(fd);
+    g_string_append_printf(
+        cmd_line,
+        " -blockdev driver=file,filename=%s,node-name=tape-file"
+        " -blockdev driver=blkdebug,image=tape-file,node-name=tape-dbg"
+        ",inject-error.0.event=none,inject-error.0.iotype=write"
+        ",inject-error.0.errno=5,inject-error.0.sector=0"
+        ",inject-error.0.once=on"
+        ",inject-error.1.event=none,inject-error.1.iotype=write"
+        ",inject-error.1.errno=5,inject-error.1.sector=1"
+        ",inject-error.1.once=on"
+        ",inject-error.2.event=none,inject-error.2.iotype=write"
+        ",inject-error.2.errno=5,inject-error.2.sector=2"
+        ",inject-error.2.once=off"
+        " -device scsi-tape,drive=tape-dbg,lun=0,scsi-id=1",
+        tape_path);
+    return arg;
+}
+
 static void *virtio_scsi_hotplug_setup(GString *cmd_line, void *arg)
 {
     g_string_append(cmd_line,
@@ -899,6 +1129,14 @@ static void register_virtio_scsi_test(void)
         opts.before = virtio_scsi_setup_tape_capacity;
         qos_add_test("tape-early-warning", "virtio-scsi",
                      test_tape_early_warning, &opts);
+        qos_add_test("tape-volume-overflow", "virtio-scsi",
+                     test_tape_volume_overflow, &opts);
+        opts.before = virtio_scsi_setup_tape_eom_io_error;
+        qos_add_test("tape-eom-io-error", "virtio-scsi",
+                     test_tape_eom_io_error, &opts);
+        opts.before = virtio_scsi_setup_tape_write_io_error;
+        qos_add_test("tape-write-io-error", "virtio-scsi",
+                     test_tape_write_io_error, &opts);
     }
 
     opts.before = virtio_scsi_setup_iothread;
-- 
2.56.1


