Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E688606A680
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 07:50:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t4ebJ6d/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgH6M-0000ba-IB; Wed, 23 Dec 2026 02:49:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frgnd5433@gmail.com>)
 id 1xgH6L-0000bM-6u
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 02:49:33 -0500
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frgnd5433@gmail.com>)
 id 1xgH6J-0006n0-Hu
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 02:49:32 -0500
Received: by mail-pf1-x42b.google.com with SMTP id
 d2e1a72fcca58-8e62bd929acso801244b3a.1
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 23:49:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798012169; x=1798616969; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=VwcV6QDgAzJ3DylGxa7/fPV+eHs8v0b1Njl7Wvm6aFA=;
 b=t4ebJ6d/rtG2M45KAnh83jwZSmh86+pCLASC51w2KU0f0u/+u6mONrxy7mzi5XZaaD
 5Y2B4BgHrFEWE3thS6b0De3GubfC0/CbASNa1oxjrqKv4MBHyHKqhZyqh+8cPeuKi1RN
 t4prbFG/cd9/XqMasAGTqEhqiIppgZqKvrnptcc/PgP16ZSSGG+9gV1Hrl04uAFC33/g
 1O1uZRLLQPCe7ayxkNrud8XgPhnSz4dYwM9v+0Mh7o7RKuFODPqlMpmSRvRbCXrYrLA+
 V6peNmV/q9fI01KQ2xDmtIs1Jvs7eWliycySl6S8YP0lFx5g+s0TBSG+Ytz5WbDysWGS
 V1RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798012169; x=1798616969;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VwcV6QDgAzJ3DylGxa7/fPV+eHs8v0b1Njl7Wvm6aFA=;
 b=1OWhiqPTuUFzvcTNf6hpbXt2N4DE6Zp84KVuqf/v15RNzlWB7DERFW3vi3Y1dm8+bW
 Y4MNWw88RiaLzhs0IZss971JpDXboTFYmsLbFCOFELaqFncnZkGD0DJciHTGUCcKtq8/
 yyhPsc977tnJ+4rxWUdwwwspRgzzYJ6W4EN8Wbl1vVxZJgMm4rlq9dgPfP+qzT2FlMPd
 tndf+WKzP4f1H+DN85EhN73rJiXBXsOLJfPq2aTkhwLdNGHMhD49FfNBhxl84nXqnJkY
 twsWR2mVIhvPUoqtele6PyVmw5cJt3bXQ8HlgV6oVHQKGoiGbDf0XK8Lgs22hbpX511n
 2+iQ==
X-Gm-Message-State: AB4q+uHCUSnN1WBDlhamY2EuStQk8JybFKFFxlyw3MoFXBDZAQc9gT35
 Gf/lf/ZvzbumeES71fWmAFMw8a6SH0uSrB/DjXCE8jZU2mazR6jliTbYnYdlAZoB
X-Gm-Gg: AZFdTZfxxY+npXgoJK7GrqYTeW0Cm4yoYx1xpwmDNkzd3+61VCBw6bpgjGBQYDSxPKg
 /8nAOVghIgBPnW1RYZK7MEVibCOPURcB5KuSH7gM58ZsxvAH/RuKw8cd+xd75ooHOi089nbDM0v
 lrQLfdL2N+scc6EXfPkern/zN5px2IYvYU2ovJZ7qBmbEXRzM58gOsDp5/5qltQvgy5Z2JETrfw
 4QNm2QV9uEY2yskNeKa9qZCzQArwHwMTDCFooMEWBvpxvecwt8Z6PstqP1d7+7oka8/PxjRAkx0
 IPK6WI8SvSxJFscWxdCFVOcIZuC9fya0YYTYw7Sa/Vgt2IE9Nu/V5jjZKtChpOjU+NY21Ba2F+8
 Tfo2+tyuAJDZnfvfeG7anuSILb6q9oquTYL5nPbVyRmFW37vgaErPdV2qGWj0QGhJKEFdq9y6zV
 UtdNtIgzhp1+vH3CzNEkPk8ccRUyV1N8VAWEfRwdHkI1b9hPjdRBx14zCE7PaqmdCqR7AU+HKOx
 TgF93irzTN8RbPg32QBfCCirfo5rOqfmPRzUqKZ+vneoibBPMBSzvys6/Es4K8N7130e0DPyuMw
 66ULmEbL7zwqwOKTH7x0rR1wE02zQvJVDpY1B9Lz8hx/d6bqEwdI/hrwl6n8eTaV6nQJfSDmVQh
 dGX+obWVG3OdIBmEK9C+uPgXZXqVd4dEahudGYRxYaotdRVnlDuuMIZN0etlhr+M4ofeTCQ==
X-Received: by 2002:aa7:88c1:0:b0:8e2:a121:fe2d with SMTP id
 d2e1a72fcca58-8f274e26541mr4199771b3a.48.1798012169305; 
 Tue, 22 Dec 2026 23:49:29 -0800 (PST)
Received: from IDLab.localdomain ([150.107.57.112])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24628fd41sm9967290b3a.50.2026.12.22.23.49.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 23:49:28 -0800 (PST)
From: ccoliu <frgnd5433@gmail.com>
To: qemu-devel@nongnu.org
Cc: ccoliu <frgnd5433@gmail.com>, Titus Rwantare <titusr@google.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>
Subject: [PATCH] hw/sensor/max34451: fix the STATUS_WORD bit set by
 max34451_write_data()
Date: Wed, 23 Dec 2026 15:49:11 +0800
Message-Id: <20261223074912.2771179-1-frgnd5433@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42b;
 envelope-from=frgnd5433@gmail.com; helo=mail-pf1-x42b.google.com
X-Spam_score_int: 3
X-Spam_score: 0.3
X-Spam_bar: /
X-Spam_report: (0.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FORGED_GMAIL_RCVD=1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HK_RANDOM_ENVFROM=0.124,
 HK_RANDOM_FROM=0.998, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In max34451_write_data(), status_word is set with PMBUS_STATUS_CML
instead of PB_STATUS_CML. However, PMBUS_STATUS_CML is the command
code of the STATUS_CML register, not the CML fault bit itself, which
causes other fault bits to be set.

Similar to my patch for pmbus_cml_error() in hw/i2c/pmbus, set only the
PB_STATUS_CML bit instead of PMBUS_STATUS_CML.

Add a max34451 test to check that a write to a read-only register only
sets PB_STATUS_CML and PB_CML_FAULT_INVALID_DATA.

Fixes: 7215456a4fe6 ("hw/misc: add MAX34451 device")
AI-used-for: code, tests
Signed-off-by: ccoliu <frgnd5433@gmail.com>
---
 hw/sensor/max34451.c        |  2 +-
 tests/qtest/max34451-test.c | 20 ++++++++++++++++++++
 2 files changed, 21 insertions(+), 1 deletion(-)

diff --git a/hw/sensor/max34451.c b/hw/sensor/max34451.c
index 9e3ebf72bed..2685a16f7ec 100644
--- a/hw/sensor/max34451.c
+++ b/hw/sensor/max34451.c
@@ -559,7 +559,7 @@ static int max34451_write_data(PMBusDevice *pmdev, const uint8_t *buf,
     case MAX34451_MFR_FW_SERIAL:
     case MAX34451_MFR_IOUT_AVG:
         /* Read only commands */
-        pmdev->pages[index].status_word |= PMBUS_STATUS_CML;
+        pmdev->pages[index].status_word |= PB_STATUS_CML;
         pmdev->pages[index].status_cml |= PB_CML_FAULT_INVALID_DATA;
         qemu_log_mask(LOG_GUEST_ERROR,
                       "%s: writing to read-only register 0x%02x\n",
diff --git a/tests/qtest/max34451-test.c b/tests/qtest/max34451-test.c
index 5e0878c9239..11ce8e648d6 100644
--- a/tests/qtest/max34451-test.c
+++ b/tests/qtest/max34451-test.c
@@ -23,6 +23,7 @@
 #define MAX34451_MFR_IOUT_PEAK          0xD5
 #define MAX34451_MFR_TEMPERATURE_PEAK   0xD6
 #define MAX34451_MFR_VOUT_MIN           0xD7
+#define MAX34451_MFR_NV_FAULT_LOG       0xDC
 
 #define DEFAULT_VOUT                    0
 #define DEFAULT_UV_LIMIT                0
@@ -338,6 +339,24 @@ static void test_all_pages(void *obj, void *data, QGuestAllocator *alloc)
     }
 }
 
+/* test that writing a read-only register only raises a CML fault */
+static void test_ro_write_fault(void *obj, void *data, QGuestAllocator *alloc)
+{
+    QI2CDevice *i2cdev = (QI2CDevice *)obj;
+    uint16_t status_word;
+    uint8_t i2c_byte;
+
+    i2c_set8(i2cdev, PMBUS_PAGE, 0);
+    i2c_set8(i2cdev, PMBUS_CLEAR_FAULTS, 0);
+
+    i2c_set8(i2cdev, MAX34451_MFR_NV_FAULT_LOG, 0);
+    status_word = max34451_i2c_get16(i2cdev, PMBUS_STATUS_WORD);
+    g_assert_cmphex(status_word, ==, PB_STATUS_CML);
+
+    i2c_byte = i2c_get8(i2cdev, PMBUS_STATUS_CML);
+    g_assert_cmphex(i2c_byte, ==, PB_CML_FAULT_INVALID_DATA);
+}
+
 static void max34451_register_nodes(void)
 {
     QOSGraphEdgeOptions opts = {
@@ -356,5 +375,6 @@ static void max34451_register_nodes(void)
     qos_add_test("test_ov_faults", "max34451", test_ov_faults, NULL);
     qos_add_test("test_ot_faults", "max34451", test_ot_faults, NULL);
     qos_add_test("test_all_pages", "max34451", test_all_pages, NULL);
+    qos_add_test("test_ro_write_fault", "max34451", test_ro_write_fault, NULL);
 }
 libqos_init(max34451_register_nodes);
-- 
2.34.1


