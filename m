Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0047606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 25 Dec 2026 18:48:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uo+ofiaW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhAJt-0002vH-OZ; Fri, 25 Dec 2026 13:47:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kaynak.oguzhan0@gmail.com>)
 id 1xhAJr-0002v6-VK
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 13:47:11 -0500
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <kaynak.oguzhan0@gmail.com>)
 id 1xhAJq-00010K-6U
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 13:47:11 -0500
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso29449155e9.1
 for <qemu-devel@nongnu.org>; Fri, 25 Dec 2026 10:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798224428; x=1798829228; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=8lzBYHeGM8+Hv+V8jMyHvyEN6KibQvhafvLIfGwQVQ4=;
 b=uo+ofiaWDQh/gb/1gJIgTPERVaAU12LPWTXbpjLRpK027mHmexWbwIWqvPW03XRlr6
 BXwwEImdQZD7VLjbUqxn+hVVbu3/cWAxuB4tNsm6YuG4SAipj/71/J+mS8Ja9Js4dGOc
 gz+y7TnKkh3Gri9EhEndi60cz2IoLP2VeegV3XhmEAtGPZedn8jngFaYKSD6/eUHAHc2
 HprfLLdO8QhfKDqc1a5N54roBMmGg99OWmzAOB2+qRthspxrmbneo8AjXxeCJyrP54+C
 vWCzsmTD5UqZa3fNp9pku+NMXEnbWbqMFULPNgbSqdtsZ5mHsBbGsu9XTrcrmyXxHRZh
 yWcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798224428; x=1798829228;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8lzBYHeGM8+Hv+V8jMyHvyEN6KibQvhafvLIfGwQVQ4=;
 b=HMuinz//LHJvgU9L1Vj5FtOPcwP1WoxSQY6gWzaesMl542BuWD/EfC59J5uN6roJnw
 0L8Mf4nOhfZyMIK/kTVaCPz+u5B0WdJ3Y5CWOGI/hvtGHrZUZSMQgPc8meL5ZiDazPZX
 3mdUTyIJYpjuhorifDkKmD1iadVuDOsd9L/iXxJJZe9N0gwN9dRqt9LCIWBZVa0i48li
 SZS4ejh58JWGmYSeXwozHzSb55yg6EJNV0q9yG/4TjSUUFWHB9LVJaKDcLMVm31YXd+L
 Q5xRZmmrJYPXz9hhexNZQ4jijFY1y4kAjG/+OgN491uo2TrhzvQ/UHQlmi0JKA0RYr05
 f0pg==
X-Gm-Message-State: AB4q+uGritCWzp/NQ6XXg7bybKXPXroS+H3dEZOPUvdU5F5L1+IryvJF
 WAH0j/Y6IXx6d/izEmNAMr6txklxYeejpEMxdpGzhIWDSMMlN1hWlbYEgKaealHP
X-Gm-Gg: AZFdTZdlbHLOEbx9dBPkH8MeZ5OXgtwRgjgyAHzuBI8Ehxn4kfgVpkxYOJNdoP9ecnY
 bxv12wGmLwfr6A8MlasWiswZD7LmcBgwXn55vQrgSxLxueDzlm6OVBnq6USLcQhSajW+PubIk8e
 CNTmBttzTKPmZly8raQuA91EcLvErdYvzI9pBnEDua9dEi3+g7NXk4N4W7cVFuCzw7r70tHchhm
 MwxKdhO6jgNhvj/h+0iwczkukOouJ2f4BMSoGBG9ZUjSpJKKhzGtqOAZCdxgZkFLofzMqYp3a79
 Voe88lcKNpB+k32kggCnp9sFn5PCpv5XR+xmpFjfOTUJ2zogvQH7xxzxHmorL9qCejTAS0U05Dz
 JaSKZxYigCGP9gG2hIlcC7OZ/lzWvD2A4/WvFKm9R7epRokk8RXed8W5IXJOJXxbVJeikdP92gS
 K4ePOTupWeQQKCYXJgQMQdoRUAoBSY98PC7kHQf1dkd+66Rvmnyt2PGaKx+qhB3bjykciZ1oHtl
 o3jcOD9E5cet3b7V822YvLgYqnl7pgI8A1l1nOWm333M5ZS5LGohodb+wtTpJB8ssmfwp7ZcQ9f
 xRDKArcayGaBa4Q1L09TZet7cm8J3iIk8iW9YKNmhnawPCLzi4ihXXThEpXHtkyQ+4PBQR4uYHh
 VXDihkd1wNv5A+TWz8++tfMJXL5uY9wUtq6bQWpPKL56gam/BibbcG7WlEPf2umiwlfJ7Uxx0N/
 fNQo4XaCRrPFREG949y3yDsN7Uw1NQDow9Hs8nt8hwvl69x3tTl5M13+c9
X-Received: by 2002:a05:600c:c167:b0:4bd:81fa:b086 with SMTP id
 5b1f17b1804b1-4bdcf8d6318mr223028095e9.20.1798224427985; 
 Fri, 25 Dec 2026 10:47:07 -0800 (PST)
Received: from localhost.localdomain ([31.223.72.176])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efc12e8f12sm36236575f8f.37.2026.12.25.10.47.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 10:47:07 -0800 (PST)
From: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
To: qemu-devel@nongnu.org
Cc: Jiri Slaby <jslaby@suse.cz>, Fabiano Rosas <farosas@suse.de>,
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>
Subject: [PATCH] hw/misc/edu: fix deadlock on unplug while factorial thread is
 running
Date: Fri, 25 Dec 2026 21:46:52 +0300
Message-Id: <20261225184652.1031910-1-kaynak.oguzhan0@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::336;
 envelope-from=kaynak.oguzhan0@gmail.com; helo=mail-wm1-x336.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pci_edu_uninit() waits for the thread while holding the BQL, while the
thread waits for the BQL to send the interrupt, causing QEMU to deadlock.
The factorial worker thread should not acquire the BQL. Schedule the
interrupt through a bottom half instead, allowing EDU uninitialization
to join the worker thread safely while holding the BQL.

Add a qtest covering EDU unplug during an active factorial calculation.

Fixes: b30934cb52a7 ("hw: misc, add educational driver")
AI-used-for: code, tests
Signed-off-by: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
---
 hw/misc/edu.c                  | 15 ++++++++++++---
 tests/qtest/device-plug-test.c | 35 ++++++++++++++++++++++++++++++++++
 2 files changed, 47 insertions(+), 3 deletions(-)

diff --git a/hw/misc/edu.c b/hw/misc/edu.c
index a4b01269e8..bf83159c62 100644
--- a/hw/misc/edu.c
+++ b/hw/misc/edu.c
@@ -51,6 +51,7 @@ struct EduState {
     QemuThread thread;
     QemuMutex thr_mutex;
     QemuCond thr_cond;
+    QEMUBH *irq_bh;
     bool stopping;
 
     uint32_t addr4;
@@ -318,6 +319,11 @@ static const MemoryRegionOps edu_mmio_ops = {
 
 };
 
+static void edu_fact_irq_bh(void *opaque)
+{
+    edu_raise_irq(opaque, FACT_IRQ);
+}
+
 /*
  * We purposely use a thread, so that users are forced to wait for the status
  * register.
@@ -361,9 +367,8 @@ static void *edu_fact_thread(void *opaque)
         smp_mb__after_rmw();
 
         if (qatomic_read(&edu->status) & EDU_STATUS_IRQFACT) {
-            bql_lock();
-            edu_raise_irq(edu, FACT_IRQ);
-            bql_unlock();
+            /* Do not take the BQL here, pci_edu_uninit() joins us under it. */
+            qemu_bh_schedule(edu->irq_bh);
         }
     }
 
@@ -383,6 +388,9 @@ static void pci_edu_realize(PCIDevice *pdev, Error **errp)
 
     timer_init_ms(&edu->dma_timer, QEMU_CLOCK_VIRTUAL, edu_dma_timer, edu);
 
+    edu->irq_bh = qemu_bh_new_guarded(edu_fact_irq_bh, edu,
+                                      &DEVICE(edu)->mem_reentrancy_guard);
+
     qemu_mutex_init(&edu->thr_mutex);
     qemu_cond_init(&edu->thr_cond);
     qemu_thread_create(&edu->thread, "edu", edu_fact_thread,
@@ -402,6 +410,7 @@ static void pci_edu_uninit(PCIDevice *pdev)
     qemu_mutex_unlock(&edu->thr_mutex);
     qemu_cond_signal(&edu->thr_cond);
     qemu_thread_join(&edu->thread);
+    qemu_bh_delete(edu->irq_bh);
 
     qemu_cond_destroy(&edu->thr_cond);
     qemu_mutex_destroy(&edu->thr_mutex);
diff --git a/tests/qtest/device-plug-test.c b/tests/qtest/device-plug-test.c
index 650956fa11..b67ae4c995 100644
--- a/tests/qtest/device-plug-test.c
+++ b/tests/qtest/device-plug-test.c
@@ -12,6 +12,7 @@
 
 #include "qemu/osdep.h"
 #include "libqtest.h"
+#include "libqos/pci-pc.h"
 #include "qobject/qdict.h"
 #include "qobject/qstring.h"
 
@@ -127,6 +128,36 @@ static void test_pci_unplug_json_request(void)
     qtest_quit(qtest);
 }
 
+static void test_edu_unplug_busy(void)
+{
+    QTestState *qtest;
+    QPCIBus *bus;
+    QPCIDevice *dev;
+    QPCIBar bar;
+
+    if (!qtest_has_device("edu") || !qtest_has_machine("pc")) {
+        g_test_skip("Device edu or machine 'pc' not available");
+        return;
+    }
+
+    qtest = qtest_init("-machine pc -device edu,id=dev0,addr=04.0");
+    bus = qpci_new_pc(qtest, NULL);
+    dev = qpci_device_find(bus, QPCI_DEVFN(4, 0));
+    g_assert_nonnull(dev);
+    qpci_device_enable(dev);
+    bar = qpci_iomap(dev, 0, NULL);
+
+    /* Interrupt after the factorial; the large value keeps the thread busy */
+    qpci_io_writel(dev, bar, 0x20, 0x80);
+    qpci_io_writel(dev, bar, 0x08, 0x20000000);
+
+    process_device_remove(qtest, "dev0");
+
+    g_free(dev);
+    qpci_free_pc(bus);
+    qtest_quit(qtest);
+}
+
 static void test_q35_pci_unplug_json_request(void)
 {
     QTestState *qtest;
@@ -225,6 +256,10 @@ int main(int argc, char **argv)
     qtest_add_func("/device-plug/pci-unplug-json-request",
                    test_pci_unplug_json_request);
 
+    if (!strcmp(arch, "x86_64")) {
+        qtest_add_func("/device-plug/edu-unplug-busy", test_edu_unplug_busy);
+    }
+
     if (!strcmp(arch, "s390x")) {
         qtest_add_func("/device-plug/ccw-unplug",
                        test_ccw_unplug);
-- 
2.34.1


