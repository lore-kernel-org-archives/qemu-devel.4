Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FCD7606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 20:39:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bbTdGTkx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xidxr-0003ON-Hm; Tue, 29 Dec 2026 15:38:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xidxX-0003Do-0N
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 15:38:17 -0500
Received: from sea.source.kernel.org ([172.234.252.31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xidxV-0007zu-1q
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 15:38:14 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C02CB423D1;
 Tue, 29 Dec 2026 20:38:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 435A81F000D9;
 Tue, 29 Dec 2026 20:38:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798576691;
 bh=W7e59i+SMBeLFiki9SjPLQr9o6oPBb+JhsJGr11kq54=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=bbTdGTkxGTJ0ID8O9Pj8fUUt9Q7/pAU25QwImebDpNQCFGmwQFwIlnaioAFSOTS1B
 jMXb0PQnW6VNhiCkKda+16Lg8SvDzWeR0TNrHHQRMEV6A8KefNF7Ey9OwvfnCPQDf7
 GUlJO1TGg/pwX6uNrvi/PPZ+Adjws8GhbPmOnXzpFFWjs1J1RjiMqL81u5I1N17KO/
 Ogw/P7joK/HHl+CJ1GPMIrgZ5d4kDHIj2+yw3xBoE7FlhM485uo8zVI4ZlheKKldaE
 +hlQwyezHTXQvMypG+rseqt3rnhE23B9up/ZHuYuqvG6XnSm2yZ5l66A1Tpe7q0VXI
 2zABIeq9aG7wg==
From: Helge Deller <deller@kernel.org>
To: qemu-devel@nongnu.org
Cc: Fabiano Rosas <farosas@suse.de>, Alexander Bulekov <alxndr@bu.edu>,
 Stefan Hajnoczi <stefanha@redhat.com>, Fam Zheng <fam@euphon.net>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Darren Kenny <darren.kenny@oracle.com>,
 Laurent Vivier <lvivier@redhat.com>, Craig Lalley <mr_lalley@yahoo.com>,
 Jens von Bulow <jens@tnt.co.za>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>,
 Helge Deller <deller@gmx.de>
Subject: [PULL 6/7] hw/scsi/lsi53c895a: Do not execute Select while STO is
 latched
Date: Tue, 29 Dec 2026 21:37:49 +0100
Message-ID: <20261229203750.48144-7-deller@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229203750.48144-1-deller@kernel.org>
References: <20261229203750.48144-1-deller@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=172.234.252.31; envelope-from=deller@kernel.org;
 helo=sea.source.kernel.org
X-Spam_score_int: -29
X-Spam_score: -3.0
X-Spam_bar: ---
X-Spam_report: (-3.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.914,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Craig Lalley <mr_lalley@yahoo.com>

Block Move and Transfer Control stop SCRIPTS while SIST1.STO is
latched. Do the same for Select, so a script does not run past a
selection time-out which is masked in SIEN1. Add a qtest.

Reported-by: Jens von Bulow <jens@tnt.co.za>
Signed-off-by: Craig Lalley <mr_lalley@yahoo.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@mailo.com>
Signed-off-by: Helge Deller <deller@gmx.de>
---
 hw/scsi/lsi53c895a.c               |  5 +++
 hw/scsi/trace-events               |  1 +
 tests/qtest/fuzz-lsi53c895a-test.c | 67 ++++++++++++++++++++++++++++++
 3 files changed, 73 insertions(+)

diff --git a/hw/scsi/lsi53c895a.c b/hw/scsi/lsi53c895a.c
index 077fa3e6eb..84e555e42d 100644
--- a/hw/scsi/lsi53c895a.c
+++ b/hw/scsi/lsi53c895a.c
@@ -1302,6 +1302,11 @@ again:
             s->dnad = addr;
             switch (opcode) {
             case 0: /* Select */
+                if (s->sist1 & LSI_SIST1_STO) {
+                    trace_lsi_execute_script_select_delayed_sto(id);
+                    lsi_stop_script(s);
+                    break;
+                }
                 s->sdid = id;
                 if (s->scntl1 & LSI_SCNTL1_CON) {
                     trace_lsi_execute_script_io_alreadyreselected();
diff --git a/hw/scsi/trace-events b/hw/scsi/trace-events
index 1eb233a8d8..9a46327707 100644
--- a/hw/scsi/trace-events
+++ b/hw/scsi/trace-events
@@ -281,6 +281,7 @@ lsi_wait_reselect(void) "Wait Reselect"
 lsi_execute_script(uint32_t dsp, uint32_t insn, uint32_t addr) "SCRIPTS dsp=0x%"PRIx32" opcode 0x%"PRIx32" arg 0x%"PRIx32
 lsi_execute_script_blockmove_delayed(void) "Delayed select timeout"
 lsi_execute_script_blockmove_badphase(const char *phase, const char *expected) "Wrong phase got %s expected %s"
+lsi_execute_script_select_delayed_sto(uint32_t id) "Select of target %u stopped: STO still latched"
 lsi_gp_timer(uint8_t stime1, int64_t period_us) "General purpose timer armed: STIME1 0x%02x period %"PRId64" us"
 lsi_gp_timer_expired(void) "General purpose timer expired, raising SIST1.GEN"
 lsi_execute_script_io_alreadyreselected(void) "Already reselected, jumping to alternative address"
diff --git a/tests/qtest/fuzz-lsi53c895a-test.c b/tests/qtest/fuzz-lsi53c895a-test.c
index 1b55928b9f..da44bf7e2b 100644
--- a/tests/qtest/fuzz-lsi53c895a-test.c
+++ b/tests/qtest/fuzz-lsi53c895a-test.c
@@ -140,6 +140,70 @@ static void test_lsi_do_dma_empty_queue(void)
     qtest_quit(s);
 }
 
+static void lsi_write_dsp(QTestState *s, uint64_t mmio, uint32_t dsp)
+{
+    qtest_writeb(s, mmio + 0x2c, dsp & 0xff);
+    qtest_writeb(s, mmio + 0x2d, (dsp >> 8) & 0xff);
+    qtest_writeb(s, mmio + 0x2e, (dsp >> 16) & 0xff);
+    qtest_writeb(s, mmio + 0x2f, (dsp >> 24) & 0xff);
+}
+
+/*
+ * Verify that Select stops SCRIPTS immediately while SIST1.STO is already
+ * latched (with SIEN1.STO masked), and that SCRIPTS resumes normally once
+ * the driver reads SIST1 to clear STO.
+ */
+static void test_lsi_select_latched_sto(void)
+{
+    QTestState *s;
+    const uint64_t mmio = 0xff100000;
+
+    s = qtest_init("-M q35 -m 64M -nodefaults "
+                   "-device lsi53c895a,addr=0x1");
+
+    qtest_outl(s, 0xcf8, 0x80000814); /* PCI BAR1 (MMIO) */
+    qtest_outl(s, 0xcfc, mmio);
+    qtest_outl(s, 0xcf8, 0x80000804); /* PCI Command Register */
+    qtest_outw(s, 0xcfc, 0x0007);     /* Enable I/O, Memory, Bus Master */
+
+    /* Keep STO masked in SIEN1 */
+    qtest_writeb(s, mmio + 0x41, 0x00);
+
+    /* Script at 0x10000: Select absent target 2, followed by INT */
+    qtest_writel(s, 0x10000, 0x40020000);
+    qtest_writel(s, 0x10004, 0x00000000);
+    qtest_writel(s, 0x10008, 0x98080000);
+    qtest_writel(s, 0x1000c, 0x00000000);
+
+    lsi_write_dsp(s, mmio, 0x10000);
+    g_assert_cmphex(qtest_readb(s, mmio + 0x15) & 0x02, ==, 0x00);
+    g_assert_cmphex(qtest_readb(s, mmio + 0x0c) & 0x04, ==, 0x00);
+    g_assert_cmphex(qtest_readb(s, mmio + 0x06), ==, 0x02);
+
+    /*
+     * Without reading SIST1, run a new Select (target 1) + INT script at
+     * 0x10020. Select must stop immediately on the latched SIST1.STO
+     * without updating SDID or reaching INT at 0x10028.
+     */
+    qtest_writel(s, 0x10020, 0x40010000);
+    qtest_writel(s, 0x10024, 0x00000000);
+    qtest_writel(s, 0x10028, 0x98080000);
+    qtest_writel(s, 0x1002c, 0x00000000);
+
+    lsi_write_dsp(s, mmio, 0x10020);
+    g_assert_cmphex(qtest_readb(s, mmio + 0x15) & 0x02, ==, 0x00);
+    g_assert_cmphex(qtest_readb(s, mmio + 0x0c) & 0x04, ==, 0x00);
+    g_assert_cmphex(qtest_readb(s, mmio + 0x06), ==, 0x02);
+    g_assert_cmphex(qtest_readb(s, mmio + 0x2c), ==, 0x28);
+
+    /* Reading SIST1 acknowledges and clears STO; INT now raises DSTAT.SIR */
+    g_assert_cmphex(qtest_readb(s, mmio + 0x43) & 0x04, ==, 0x04);
+    lsi_write_dsp(s, mmio, 0x10028);
+    g_assert_cmphex(qtest_readb(s, mmio + 0x0c) & 0x04, ==, 0x04);
+
+    qtest_quit(s);
+}
+
 int main(int argc, char **argv)
 {
     g_test_init(&argc, &argv, NULL);
@@ -157,5 +221,8 @@ int main(int argc, char **argv)
     qtest_add_func("fuzz/lsi53c895a/lsi_dma_reentrancy",
                    test_lsi_dma_reentrancy);
 
+    qtest_add_func("fuzz/lsi53c895a/select_latched_sto",
+                   test_lsi_select_latched_sto);
+
     return g_test_run();
 }
-- 
2.98.0


