Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C23DB606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:36:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zYQkgats
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfvL9-0001gE-N4; Tue, 22 Dec 2026 03:35:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frgnd5433@gmail.com>)
 id 1xfvL9-0001g4-1E
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 03:35:23 -0500
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frgnd5433@gmail.com>)
 id 1xfvL6-0002li-Q7
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 03:35:22 -0500
Received: by mail-pf1-x432.google.com with SMTP id
 d2e1a72fcca58-8e62bd929acso277613b3a.1
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 00:35:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797928519; x=1798533319; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=S96ki6s4rwgwbmLO1Y3O+t7jYo6V9ZSZNVe422MRy/Y=;
 b=zYQkgatspVdUUPBt/HGkQgelXpo5ih1buGJlPWUiTc+IwMtmbsMT6itnB2HcRRt1cN
 kqtDCMterpqZ5qYU69ArNZQQYSaFEhwuerTd7J4XrT9elRAtToTnRc6gozvnRlbtleLQ
 061QBrxaDwLPEhfB06UcOTST5ndIO2Bl9lDeyToJNs67aPQx+fdDCyNWWz/Ntn4e3c8E
 +FCu5HYInA9U1VXRNjuXHan9umnOi7FCMIU+dk+EG2sMCrY5EF3Oe/bBdY9rYn1zPzSy
 WUyd6A8mHltvGsYNhLI1o/2OEHCmYpQZIbl5hDtZqLbpeZBlVen6+GAWgX8pCyitofSX
 0YUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797928519; x=1798533319;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=S96ki6s4rwgwbmLO1Y3O+t7jYo6V9ZSZNVe422MRy/Y=;
 b=OF49ve03sAQebUzajU4M19lZLrx+/KXNMhcs9obhWRa41yRnL+vwu19Sg5GTiRxgLj
 XdIFvv2Z54Nf4A1CaZnhDDg1jbAX6tfOZ+FFxNvVFAG0F9p3POwPdHwI6vh/4OiS9Jal
 iVsmJEw0Yzn8sTGu8BbVolZI1aymUQTFEbR3vOqYZ4uE6sURReDcJ36etfD1vQXFyb1p
 aspUwjpqcmZUIKsmeZqtHasaDfFDN7ueJClJJFljrDyJLlN95IaKHRCGOiNWKh9p8iEs
 JCgtZZFxXDkjqG/mma89Wez2rf/pJD0rU1UIMUKEatxpDdu2iIt7gcpUSkU0X9xi+hme
 P0pA==
X-Gm-Message-State: AB4q+uHjmJDg3fBNrmswtgyZKq8ieQ+ehooZiat61MhJ6W9pKIxGrJdG
 izDeDrThgWLpPt7z5GwJ8f41Au6ISvvBYfVPjHJYUVPpAzwFdslZQWxSLHZ8eYe9
X-Gm-Gg: AZFdTZcsFR1do1Q7BDvDqyKWBUcz+6ZDDFVLo6pGkwhtH2qOi66TrLW+txo7s7ydb0g
 b+/0tEQ4M69IipO2pP/17m2Y0Mvt9vXvwyPT08BX6H+nvo3nfuLRgv9PYpBaFbpg5K4/B572Edx
 U4F+vUuHWy7GU/yJOhQs1D8cWdKWdJsd8fai3X7f41UICjqKTMFK9Y6GxRLSoy2Ci0rAnegUpd/
 kD/SBK4QWaAGdi4HY6bWHci1oOHFfwvSBcbd3YRSiXZdkMpZfS4Wv7JcD67FHCoc5DgSrS1FaIz
 gad+a8xnZWncMS9BE/QResH2PwDiSt0bAzbG9sEAmSUM5Rquv8CUIcYifc+1viGfoK7FL04gvIC
 17d7VqeeI+gu4izJSHTBC0lPMU35Ls7T92xzeIY8F5goEUTydu8fl50reBgJFoA1rmxdsvRftRk
 lMSno+eux10RO8SU3rbvXjgQju5+aav2Lar1dauCX6+S0DwLQ4euCG3HNmJIkD+S0Z16vSu4jiy
 4VH4vH/xFGkrufTI+fgtdgawm5Wey0JovNuUKDKa57PGKVB3WK8HqwPg+6XyKYkf1FBamqXKPqH
 s9ACLjK3olXJbv5VRLhWiGZx16ebUGHyTR1Rt3DkN0MUQTxvLszWFO2sjBoCQwElolWJxk21V2Z
 oj11pwDPYifkjfRc4Olm4+6aTKIKB3KjFxZ9P6JEJw+XbtW3a1penj6KG0XOShpWzng9zpw==
X-Received: by 2002:a17:90a:c2c5:b0:3b9:48dd:29b7 with SMTP id
 98e67ed59e1d1-3bbbaeb582amr1455716a91.5.1797928518961; 
 Tue, 22 Dec 2026 00:35:18 -0800 (PST)
Received: from IDLab.localdomain ([150.107.57.112])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24623c3casm7698071b3a.16.2026.12.22.00.35.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 00:35:18 -0800 (PST)
From: ccoliu <frgnd5433@gmail.com>
To: qemu-devel@nongnu.org
Cc: ccoliu <frgnd5433@gmail.com>, Titus Rwantare <titusr@google.com>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>
Subject: [PATCH] hw/i2c/pmbus: fix STATUS register writes wiping other bits
Date: Tue, 22 Dec 2026 16:33:00 +0800
Message-Id: <20261222083300.2524197-1-frgnd5433@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::432;
 envelope-from=frgnd5433@gmail.com; helo=mail-pf1-x432.google.com
X-Spam_score_int: -7
X-Spam_score: -0.8
X-Spam_bar: /
X-Spam_report: (-0.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HK_RANDOM_ENVFROM=0.016,
 HK_RANDOM_FROM=0.999, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

According to PMBus 1.3.1 Part II 10.2.4, a bit should be cleared when
1 is written to it in a PMBus status register. However, in
pmbus_write_data(), the written bit is kept when writing to a STATUS_*
register, which wipes all the other bits. As a result, when Linux
clears one alarm, the other alarms in the same register are lost.

To fix this problem, AND the register with ~(written value), which keeps
the other bits from being wiped out. STATUS_BYTE and STATUS_WORD are not
changed, because 10.2.4 excludes them.

Add an adm1272 test that checks three kinds of writes.

AI-used-for: code, tests
Signed-off-by: ccoliu <frgnd5433@gmail.com>
---
 hw/i2c/pmbus_device.c      | 14 +++++++-------
 tests/qtest/adm1272-test.c | 29 +++++++++++++++++++++++++++++
 2 files changed, 36 insertions(+), 7 deletions(-)

diff --git a/hw/i2c/pmbus_device.c b/hw/i2c/pmbus_device.c
index 1ca117bd3c1..0c823f73306 100644
--- a/hw/i2c/pmbus_device.c
+++ b/hw/i2c/pmbus_device.c
@@ -1757,7 +1757,7 @@ static int pmbus_write_data(SMBusDevice *smd, uint8_t *buf, uint8_t len)
 
     case PMBUS_STATUS_VOUT:               /* R/W byte */
         if (pmdev->pages[index].page_flags & PB_HAS_VOUT) {
-            pmdev->pages[index].status_vout = pmbus_receive8(pmdev);
+            pmdev->pages[index].status_vout &= ~pmbus_receive8(pmdev);
         } else {
             goto passthrough;
         }
@@ -1765,34 +1765,34 @@ static int pmbus_write_data(SMBusDevice *smd, uint8_t *buf, uint8_t len)
 
     case PMBUS_STATUS_IOUT:               /* R/W byte */
         if (pmdev->pages[index].page_flags & PB_HAS_IOUT) {
-            pmdev->pages[index].status_iout = pmbus_receive8(pmdev);
+            pmdev->pages[index].status_iout &= ~pmbus_receive8(pmdev);
         } else {
             goto passthrough;
         }
         break;
 
     case PMBUS_STATUS_INPUT:              /* R/W byte */
-        pmdev->pages[index].status_input = pmbus_receive8(pmdev);
+        pmdev->pages[index].status_input &= ~pmbus_receive8(pmdev);
         break;
 
     case PMBUS_STATUS_TEMPERATURE:        /* R/W byte */
         if (pmdev->pages[index].page_flags & PB_HAS_TEMPERATURE) {
-            pmdev->pages[index].status_temperature = pmbus_receive8(pmdev);
+            pmdev->pages[index].status_temperature &= ~pmbus_receive8(pmdev);
         } else {
             goto passthrough;
         }
         break;
 
     case PMBUS_STATUS_CML:                /* R/W byte */
-        pmdev->pages[index].status_cml = pmbus_receive8(pmdev);
+        pmdev->pages[index].status_cml &= ~pmbus_receive8(pmdev);
         break;
 
     case PMBUS_STATUS_OTHER:              /* R/W byte */
-        pmdev->pages[index].status_other = pmbus_receive8(pmdev);
+        pmdev->pages[index].status_other &= ~pmbus_receive8(pmdev);
         break;
 
     case PMBUS_STATUS_MFR_SPECIFIC:        /* R/W byte */
-        pmdev->pages[index].status_mfr_specific = pmbus_receive8(pmdev);
+        pmdev->pages[index].status_mfr_specific &= ~pmbus_receive8(pmdev);
         break;
 
     case PMBUS_STATUS_FANS_1_2:           /* R/W byte */
diff --git a/tests/qtest/adm1272-test.c b/tests/qtest/adm1272-test.c
index 2abda8d5be4..34ecceedb5e 100644
--- a/tests/qtest/adm1272-test.c
+++ b/tests/qtest/adm1272-test.c
@@ -426,6 +426,34 @@ static void test_voltage_faults(void *obj, void *data, QGuestAllocator *alloc)
 
 }
 
+/* test that writing a STATUS register only clears the bits written as 1 */
+static void test_status_write(void *obj, void *data, QGuestAllocator *alloc)
+{
+    QI2CDevice *i2cdev = (QI2CDevice *)obj;
+    uint8_t i2c_byte;
+
+    i2c_set8(i2cdev, PMBUS_CLEAR_FAULTS, 0);
+
+    /* selecting an invalid page raises a CML fault */
+    i2c_set8(i2cdev, PMBUS_PAGE, 1);
+    i2c_byte = i2c_get8(i2cdev, PMBUS_STATUS_CML);
+    g_assert_cmphex(i2c_byte, ==, PB_CML_FAULT_INVALID_CMD);
+
+    /* a bit written as 0 is unchanged */
+    i2c_set8(i2cdev, PMBUS_STATUS_CML, PB_CML_FAULT_INVALID_DATA);
+    i2c_byte = i2c_get8(i2cdev, PMBUS_STATUS_CML);
+    g_assert_cmphex(i2c_byte, ==, PB_CML_FAULT_INVALID_CMD);
+
+    /* a bit written as 1 is cleared */
+    i2c_set8(i2cdev, PMBUS_STATUS_CML, PB_CML_FAULT_INVALID_CMD);
+    i2c_byte = i2c_get8(i2cdev, PMBUS_STATUS_CML);
+    g_assert_cmphex(i2c_byte, ==, 0);
+
+    i2c_set8(i2cdev, PMBUS_STATUS_OTHER, 1);
+    i2c_byte = i2c_get8(i2cdev, PMBUS_STATUS_OTHER);
+    g_assert_cmphex(i2c_byte, ==, 0);
+}
+
 static void adm1272_register_nodes(void)
 {
     QOSGraphEdgeOptions opts = {
@@ -441,5 +469,6 @@ static void adm1272_register_nodes(void)
     qos_add_test("test_rw_regs", "adm1272", test_rw_regs, NULL);
     qos_add_test("test_ro_regs", "adm1272", test_ro_regs, NULL);
     qos_add_test("test_ov_faults", "adm1272", test_voltage_faults, NULL);
+    qos_add_test("test_status_write", "adm1272", test_status_write, NULL);
 }
 libqos_init(adm1272_register_nodes);
-- 
2.34.1


