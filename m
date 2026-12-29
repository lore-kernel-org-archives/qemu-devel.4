Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 818C4606A682
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 20:38:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kGlU3Fq8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xidxx-0003Zk-QT; Tue, 29 Dec 2026 15:38:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xidxZ-0003ED-Kh
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 15:38:19 -0500
Received: from sea.source.kernel.org ([172.234.252.31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xidxX-0008FQ-HH
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 15:38:17 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 961AC42399;
 Tue, 29 Dec 2026 20:38:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17A981F000D9;
 Tue, 29 Dec 2026 20:38:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798576694;
 bh=+EY42ENeYE25AOtMtjl24Hh8xVgyJHbh5tDclrEgDXI=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=kGlU3Fq8iQ/Wfh9cLGoEL/PLnefaO12hX6NHZ1ooy1IjZWvxyekDOTJOi54uXt6Z1
 8ljBxYj19nMylQKBjTvjYPd6cQanI5gK+RMiVbIIlofkUqrkWma63uY6mhb7tANWYb
 Lt74hvm5A36Z5CnvvtsxuL9e/M3YSHH3sqY12VxpjlyUsEswexXOM99SB39Sga7Gwc
 X8zphUNKT331ixA70dyiocckXOg1bKaH4ythXY9KAyTuTw5OdaqpZmgPMiJBCwy0Vt
 BuDeW1WbvrdkdKvMvkD9wWz8E0tnrFwOgn7msvYPb52MDYRK/UnJNZpaGY/nKAoc2Z
 M3f0x8ISNU/Sw==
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
Subject: [PULL 7/7] tests/qtest/lsi53c895a: Test SFBR, STIME1 and ISTAT0.SRST
Date: Tue, 29 Dec 2026 21:37:50 +0100
Message-ID: <20261229203750.48144-8-deller@kernel.org>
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

Check SFBR readback, STIME1 readback, expiry and cancellation,
and that ISTAT0.SRST resets the operating registers but keeps
DCNTL.COM and the PCI configuration.

Reported-by: Jens von Bulow <jens@tnt.co.za>
Signed-off-by: Craig Lalley <mr_lalley@yahoo.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@mailo.com>
Signed-off-by: Helge Deller <deller@gmx.de>
---
 tests/qtest/fuzz-lsi53c895a-test.c | 66 ++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)

diff --git a/tests/qtest/fuzz-lsi53c895a-test.c b/tests/qtest/fuzz-lsi53c895a-test.c
index da44bf7e2b..a1199cc6fa 100644
--- a/tests/qtest/fuzz-lsi53c895a-test.c
+++ b/tests/qtest/fuzz-lsi53c895a-test.c
@@ -148,6 +148,69 @@ static void lsi_write_dsp(QTestState *s, uint64_t mmio, uint32_t dsp)
     qtest_writeb(s, mmio + 0x2f, (dsp >> 24) & 0xff);
 }
 
+/*
+ * Verify register 0x08 (SFBR) readback, STIME1 general-purpose timer
+ * readback/expiry/cancel (80 MHz 100 us base), and ISTAT0.SRST resetting
+ * operating registers while preserving DCNTL.COM and PCI configuration
+ * space.
+ */
+static void test_lsi_reg_srst_sfbr_stime1(void)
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
+    /* SFBR (0x08) reads back written value rather than 0x00 */
+    qtest_writeb(s, mmio + 0x08, 0x5a);
+    g_assert_cmphex(qtest_readb(s, mmio + 0x08), ==, 0x5a);
+
+    /*
+     * STIME1 (0x49) stores value and fires SIST1.GEN after the 80 MHz
+     * period elapses: GENSF | GEN=4 -> 800 us * 16 = 12.8 ms (discriminates
+     * from 16.0 ms under the older 40 MHz 125 us base).
+     */
+    qtest_writeb(s, mmio + 0x49, 0x24);
+    g_assert_cmphex(qtest_readb(s, mmio + 0x49), ==, 0x24);
+    g_assert_cmphex(qtest_readb(s, mmio + 0x43) & 0x02, ==, 0x00);
+    qtest_clock_step(s, 10000000); /* 10 ms: must not have expired yet */
+    g_assert_cmphex(qtest_readb(s, mmio + 0x43) & 0x02, ==, 0x00);
+    qtest_clock_step(s, 4000000);  /* 14 ms total (< 16 ms): expired */
+    g_assert_cmphex(qtest_readb(s, mmio + 0x43) & 0x02, ==, 0x02);
+
+    /* Clearing STIME1 disarms timer and reads back 0x00 */
+    qtest_writeb(s, mmio + 0x49, 0x00);
+    g_assert_cmphex(qtest_readb(s, mmio + 0x49), ==, 0x00);
+
+    /* ISTAT0.SRST resets operating registers, keeps DCNTL.COM and PCI BARs */
+    qtest_writeb(s, mmio + 0x38, 0x12); /* DMODE */
+    qtest_writeb(s, mmio + 0x3b, 0x11); /* DCNTL: SSM | COM */
+    qtest_writeb(s, mmio + 0x49, 0x25); /* STIME1: GENSF | GEN=5 -> 25.6 ms */
+    qtest_writeb(s, mmio + 0x14, 0x40); /* ISTAT0.SRST */
+
+    qtest_outl(s, 0xcf8, 0x80000814);
+    g_assert_cmphex(qtest_inl(s, 0xcfc), ==, mmio);
+    qtest_outl(s, 0xcf8, 0x80000804);
+    g_assert_cmphex(qtest_inw(s, 0xcfc) & 0x0007, ==, 0x0007);
+
+    g_assert_cmphex(qtest_readb(s, mmio + 0x14), ==, 0x00);
+    g_assert_cmphex(qtest_readb(s, mmio + 0x38), ==, 0x00);
+    g_assert_cmphex(qtest_readb(s, mmio + 0x3b), ==, 0x01);
+    g_assert_cmphex(qtest_readb(s, mmio + 0x49), ==, 0x00);
+
+    /* SRST stopped gp_timer, so advancing virtual time must not raise GEN */
+    qtest_clock_step(s, 60000000);
+    g_assert_cmphex(qtest_readb(s, mmio + 0x43) & 0x02, ==, 0x00);
+
+    qtest_quit(s);
+}
+
 /*
  * Verify that Select stops SCRIPTS immediately while SIST1.STO is already
  * latched (with SIEN1.STO masked), and that SCRIPTS resumes normally once
@@ -221,6 +284,9 @@ int main(int argc, char **argv)
     qtest_add_func("fuzz/lsi53c895a/lsi_dma_reentrancy",
                    test_lsi_dma_reentrancy);
 
+    qtest_add_func("fuzz/lsi53c895a/reg_srst_sfbr_stime1",
+                   test_lsi_reg_srst_sfbr_stime1);
+
     qtest_add_func("fuzz/lsi53c895a/select_latched_sto",
                    test_lsi_select_latched_sto);
 
-- 
2.98.0


