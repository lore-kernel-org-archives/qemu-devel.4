Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C3EC606A685
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 20:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e+jqvzMW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xidMG-0007F5-DO; Tue, 29 Dec 2026 14:59:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vaibhav.chahar26@gmail.com>)
 id 1xibMD-0004lF-EB
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 12:51:38 -0500
Received: from mail-dl1-x122b.google.com ([2607:f8b0:4864:20::122b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <vaibhav.chahar26@gmail.com>)
 id 1xibM3-0005lu-5Y
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 12:51:25 -0500
Received: by mail-dl1-x122b.google.com with SMTP id
 a92af1059eb24-1b5ffcf1681so8522277c88.1
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 09:51:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798566681; x=1799171481; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=0DSkLHB0inxLKw/mM/tkcTtOL0jnEDUJVYXXHSaVYME=;
 b=e+jqvzMWI20obN4Dro5yJsDAotFEeNOiXnlSpsqlbiVM9utgQNKMEbRZT8jItSsIHF
 58TekKOb53EG8D6sqRBth+4aqqhZjDEFXIjjH9fkXMI/P6ZZn5SCj28Hc0ZDBQ8d6goM
 uraUhcvG1Rrzp7W2irb62iQFcQgU7pn/2I5tu1iqUiH0QvOkHvP6kbrYkHMlmRpOItE4
 lM1W0lgRpZKkNNQ6yDjuvB5O+f3hVSy/QY9sm9r0q7drzBjI9KgLpl0lUy1Rowx+BNn1
 imU4xP0RM4UYb5wMxCstETjK9S3U6IAjaZuWRWVWNcvawkIkgC7lExECefWqgPkbQTKR
 odUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798566681; x=1799171481;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0DSkLHB0inxLKw/mM/tkcTtOL0jnEDUJVYXXHSaVYME=;
 b=jB04VSd7g1rEMk9m1rahRQFnpW1vWwceOL6+OV/AoeRy+aoHotJ+ArbZPox03opRkx
 yQ8YRITbUOqbr0vmWoR1HCIgrpcyYv30h+AX5+CCTgqTQctkJGy7U325S9ylmM3Kqkbo
 US4dyUJq/X+a+cu2SJ+w+oJDP0e7c0UsFx6veZe1KPYXq4WfZeCP0YI0+pDf/j2mrjlG
 OUO54n21auUrgvL6YIuz+1MCezrXjeIET7gOS7tSifjl7ghM0OQXHcmYCF+qmTOKNT97
 CT4sdv/luKY4PE4LSqjtvlApyOaX3/Fa14v+2XSeSBiJnSh4eg3H9ELjW29zZMveIWEa
 W+7Q==
X-Gm-Message-State: AB4q+uHz5ZqlPHsXLOBtaNGyIrlEoggIx++mOlQcvcqdCrXUb6gG0ZOm
 ELfbn4tvmCIr41TKXqwgF/OU/aIZXurxwsz0kX+iCWg2yOpQvggJbue/HqzFmbzt
X-Gm-Gg: AZFdTZc9p7nhUlSDZ1GVxq/X6NNU6/nHVrTIGcGqeJGanV9P3qmKH7RIOLjK7wh6DeS
 mD0uRvPn5r3G2B6RkYCM+W+z0tAzi2KjgBcbmnS3NwBefHNkguC54AWCyjQTHUr8TCBDTl5fB1B
 a6fBp90CTKVG/EVp1ZfuR+Lnj4dfHxZALYLuU8/aY3zyvXvkjT3q8LzuDEOigeWMRWRjjKb1+FI
 FRcQmRd1BAOQxe3GcQR3zFOal2RE4OkzAP7HuH7TK2ENpBv9vwH/ZEpPtZcLnkQ/GJLJYFWtkTc
 6/HGPfJXtkocfdAZfaLEohrz2acH0n2uPzg1coktQLz/4oIn7ilC5PQLk4DM6xkgoLFZ3FKkAlp
 Vn9onpgXLGQ57pq1szWgqlPkeSrqzUbLiaDcfg1A7z+ynnelubRMdLnIlbTzMQqegTxu1dG7Qa/
 xmbqDSVS/Y2rdrg+HEw/HsJaFIjAoOTmPZwXqxP1THwWwASL5aaoh1kW8YegM3QwNCyfVxL1ZUl
 u/I0P5gmLBAm7h9tlq5mUPEi2bgkNZrrOcqEPcFHrFQMwlr50Ox+TqQoHXas0qRwfFFLXoDVO6q
 HsDf6h2bE/bpQzm5CusUsJ6tVYKSnFMATaKMHQDQtoob9xJ0bQmUUuO3zA==
X-Received: by 2002:a05:7022:b162:10b0:185:33ab:4d55 with SMTP id
 a92af1059eb24-1c9ba353ef4mr20476050c88.29.1798566680778; 
 Tue, 29 Dec 2026 09:51:20 -0800 (PST)
Received: from omarchy ([2401:4900:4e18:7691:29c9:bd3f:b83e:e80a])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c452cdfcaesm81959577c88.2.2026.12.29.09.51.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 09:51:20 -0800 (PST)
From: Vaibhav Chahar <vaibhav.chahar26@gmail.com>
To: qemu-devel@nongnu.org
Cc: Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Vaibhav Chahar <vaibhav.chahar26@gmail.com>
Subject: [PATCH] tests/qtest: Add qtest for the Infineon DPS310 sensor
Date: Tue, 29 Dec 2026 23:20:45 +0530
Message-ID: <20261229175045.325489-1-vaibhav.chahar26@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::122b;
 envelope-from=vaibhav.chahar26@gmail.com; helo=mail-dl1-x122b.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 29 Dec 2026 14:59:40 -0500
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

Add a libqos qtest for the Infineon DPS310 I2C pressure and temperature
sensor (attached to I2C bus at address 0x76). It tests:

1. Default values for PRS_CFG, MEAS_CFG, TMP_CFG and CFG_REG on startup.
  (test_defaults())

2. Write and read to writable registers to confirm the write operation
  on PRS_CFG, MEAS_CFG, TMP_CFG and CFG_REG (0x06 - 0x09).
  (rw_regs_test())

3. Test reset behaviour and register values to confirm the change after
  register write (0x0c): a non-magic value is ignored and leaves
  registers unchanged, magic value resets them to defaults.
  (test_reset())

4. Test read-only protection for pressure and temperature output
  registers, all 18 calibration bytes (0x10-0x21), COEF_SRC (0x28) and
  undocumented register 0x32 (ro_regs_test())

5. Test that out of bounds write are ignored, read returns 0xff at 0x33,
  and 0x32 is always untouched (oob_test())

6. Test unimplemented register gaps across 0x00-0x32, returning 0xff on
  read (unimp_reg_test())

Signed-off-by: Vaibhav Chahar <vaibhav.chahar26@gmail.com>
---
FWIW,
Tested with:
  QTEST_QEMU_BINARY=./build/qemu-system-arm ./build/tests/qtest/qos-test

 tests/qtest/dps310-test.c | 179 ++++++++++++++++++++++++++++++++++++++
 tests/qtest/meson.build   |   1 +
 2 files changed, 180 insertions(+)
 create mode 100644 tests/qtest/dps310-test.c

diff --git a/tests/qtest/dps310-test.c b/tests/qtest/dps310-test.c
new file mode 100644
index 0000000..6557533
--- /dev/null
+++ b/tests/qtest/dps310-test.c
@@ -0,0 +1,179 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+/*
+ * QTest testcase for the Infineon DPS310 pressure and temperature sensor
+ *
+ * Copyright (c) 2026 Vaibhav Chahar <vaibhav.chahar26@gmail.com>
+ */
+
+#include "qemu/osdep.h"
+#include "libqos/qgraph.h"
+#include "libqos/i2c.h"
+
+#define DPS310_ADDR         0x76
+#define DPS310_RDY_ALL      0xf0 /* COEF_RDY | SENSOR_RDY | TMP_RDY | PRS_RDY */
+
+#define DPS310_PRS_B2       0x00
+#define DPS310_PRS_B1       0x01
+#define DPS310_PRS_B0       0x02
+#define DPS310_TMP_B2       0x03
+#define DPS310_TMP_B1       0x04
+#define DPS310_TMP_B0       0x05
+#define DPS310_PRS_CFG      0x06
+#define DPS310_TMP_CFG      0x07
+#define DPS310_MEAS_CFG     0x08
+#define DPS310_CFG_REG      0x09
+#define DPS310_RESET        0x0c
+#define DPS310_COEF_BASE    0x10
+#define DPS310_COEF_SRC     0x28
+#define DPS310_UNDOC_REG    0x32
+
+#define DPS310_RESET_MAGIC  0x09 /* BIT(0) | BIT(3) */
+
+/* verify default values of registers at startup */
+static void test_defaults(void *obj, void *data, QGuestAllocator *alloc)
+{
+    QI2CDevice *i2cdev = (QI2CDevice *)obj;
+
+    g_assert_cmphex(i2c_get8(i2cdev, DPS310_MEAS_CFG), ==, DPS310_RDY_ALL);
+    g_assert_cmphex(i2c_get8(i2cdev, DPS310_CFG_REG), ==, 0x00);
+    g_assert_cmphex(i2c_get8(i2cdev, DPS310_TMP_CFG), ==, 0x80);
+    g_assert_cmphex(i2c_get8(i2cdev, DPS310_PRS_CFG), ==, 0x00);
+}
+
+static void rw_regs_test(void *obj, void *data, QGuestAllocator *alloc)
+{
+    QI2CDevice *i2cdev = (QI2CDevice *)obj;
+
+    i2c_set8(i2cdev, DPS310_CFG_REG, 0x33);
+    g_assert_cmphex(i2c_get8(i2cdev, DPS310_CFG_REG), ==, 0x33);
+
+    i2c_set8(i2cdev, DPS310_TMP_CFG, 0x44);
+    g_assert_cmphex(i2c_get8(i2cdev, DPS310_TMP_CFG), ==, 0x44);
+
+    i2c_set8(i2cdev, DPS310_MEAS_CFG, 0x55);
+    g_assert_cmphex(i2c_get8(i2cdev, DPS310_MEAS_CFG), ==, 0x55);
+
+    i2c_set8(i2cdev, DPS310_PRS_CFG, 0x66);
+    g_assert_cmphex(i2c_get8(i2cdev, DPS310_PRS_CFG), ==, 0x66);
+}
+
+static void test_reset(void *obj, void *data, QGuestAllocator *alloc)
+{
+    QI2CDevice *i2cdev = (QI2CDevice *)obj;
+
+    /* pass values to registers */
+    i2c_set8(i2cdev, DPS310_CFG_REG, 0x33);
+    i2c_set8(i2cdev, DPS310_TMP_CFG, 0x44);
+    i2c_set8(i2cdev, DPS310_MEAS_CFG, 0x55);
+    i2c_set8(i2cdev, DPS310_PRS_CFG, 0x66);
+
+    /*
+     * pass any non-magic value to reset reg and confirm values of reg
+     * remain same
+     */
+    i2c_set8(i2cdev, DPS310_RESET, 0x01);
+
+    g_assert_cmphex(i2c_get8(i2cdev, DPS310_CFG_REG), ==, 0x33);
+    g_assert_cmphex(i2c_get8(i2cdev, DPS310_TMP_CFG), ==, 0x44);
+    g_assert_cmphex(i2c_get8(i2cdev, DPS310_MEAS_CFG), ==, 0x55);
+    g_assert_cmphex(i2c_get8(i2cdev, DPS310_PRS_CFG), ==, 0x66);
+
+    /* Pass magic value to reset reg */
+    i2c_set8(i2cdev, DPS310_RESET, DPS310_RESET_MAGIC);
+
+    /* confirm that it reset the registers to default values */
+    g_assert_cmphex(i2c_get8(i2cdev, DPS310_CFG_REG), ==, 0x00);
+    g_assert_cmphex(i2c_get8(i2cdev, DPS310_TMP_CFG), ==, 0x80);
+    g_assert_cmphex(i2c_get8(i2cdev, DPS310_MEAS_CFG), ==, DPS310_RDY_ALL);
+    g_assert_cmphex(i2c_get8(i2cdev, DPS310_PRS_CFG), ==, 0x00);
+}
+
+static void ro_regs_test(void *obj, void *data, QGuestAllocator *alloc)
+{
+    QI2CDevice *i2cdev = (QI2CDevice *)obj;
+
+    /* passing the set command should have no effect on the read-only regs */
+    i2c_set8(i2cdev, DPS310_PRS_B2, 0x33);
+    i2c_set8(i2cdev, DPS310_PRS_B1, 0x44);
+    i2c_set8(i2cdev, DPS310_PRS_B0, 0x66);
+    i2c_set8(i2cdev, DPS310_TMP_B2, 0x55);
+    i2c_set8(i2cdev, DPS310_TMP_B1, 0x77);
+    i2c_set8(i2cdev, DPS310_TMP_B0, 0x88);
+    i2c_set8(i2cdev, DPS310_COEF_SRC, 0xcc);
+    i2c_set8(i2cdev, DPS310_UNDOC_REG, 0xdd);
+
+    g_assert_cmphex(i2c_get8(i2cdev, DPS310_PRS_B2), ==, 0xfe);
+    g_assert_cmphex(i2c_get8(i2cdev, DPS310_PRS_B1), ==, 0x2f);
+    g_assert_cmphex(i2c_get8(i2cdev, DPS310_PRS_B0), ==, 0xee);
+    g_assert_cmphex(i2c_get8(i2cdev, DPS310_TMP_B2), ==, 0x02);
+    g_assert_cmphex(i2c_get8(i2cdev, DPS310_TMP_B1), ==, 0x69);
+    g_assert_cmphex(i2c_get8(i2cdev, DPS310_TMP_B0), ==, 0xa6);
+    g_assert_cmphex(i2c_get8(i2cdev, DPS310_COEF_SRC), ==, 0x90);
+    g_assert_cmphex(i2c_get8(i2cdev, DPS310_UNDOC_REG), ==, 0x02);
+
+    /*
+     * makes sure that any of the 18 calibration bytes isn't overwritten,
+     * also tests COEF_BASE
+     */
+    static const uint8_t coef_defaults[] = {
+        0x0e, 0x1e, 0xdd, 0x13, 0xca, 0x5f, 0x21, 0x52,
+        0xf9, 0xc6, 0x04, 0xd1, 0xdb, 0x47, 0x00, 0x5b,
+        0xfb, 0x3a
+    };
+
+    for (size_t i = 0; i < sizeof(coef_defaults); i++) {
+        uint8_t reg = DPS310_COEF_BASE + i;
+
+        /* set the flipped default bit value and confirm it ignores it */
+        i2c_set8(i2cdev, reg, coef_defaults[i] ^ 0xff);
+        g_assert_cmphex(i2c_get8(i2cdev, reg), ==, coef_defaults[i]);
+    }
+}
+
+static void oob_test(void *obj, void *data, QGuestAllocator *alloc)
+{
+    QI2CDevice *i2cdev = (QI2CDevice *)obj;
+
+    /* any out of bounds write on reg are ignored and returns 0xff */
+    i2c_set8(i2cdev, 0x33, 0x55);
+    g_assert_cmphex(i2c_get8(i2cdev, 0x33), ==, 0xff);
+
+    /* last reg must remain untouched */
+    g_assert_cmphex(i2c_get8(i2cdev, DPS310_UNDOC_REG), ==, 0x02);
+}
+
+/* handles the default branch in dps310_read() */
+static void unimp_reg_test(void *obj, void *data, QGuestAllocator *alloc)
+{
+    QI2CDevice *i2cdev = (QI2CDevice *)obj;
+
+    /* across 0x00...0x32 there are 21 addresses missing from dps310_read() */
+    static const uint8_t unimp_regs[] = {
+        0x0a, 0x0b, DPS310_RESET, 0x0d, 0x0e, 0x0f,
+        0x22, 0x23, 0x24, 0x25, 0x26, 0x27,
+        0x29, 0x2a, 0x2b, 0x2c, 0x2d, 0x2e, 0x2f, 0x30, 0x31
+    };
+
+    for (size_t i = 0; i < sizeof(unimp_regs); i++) {
+        g_assert_cmphex(i2c_get8(i2cdev, unimp_regs[i]), ==, 0xff);
+    }
+}
+
+static void dps310_register_nodes(void)
+{
+    QOSGraphEdgeOptions opts = {
+        .extra_device_opts = "address=0x76"
+    };
+    add_qi2c_address(&opts, &(QI2CAddress) {DPS310_ADDR});
+
+    qos_node_create_driver("dps310", i2c_device_create);
+    qos_node_consumes("dps310", "i2c-bus", &opts);
+
+    qos_add_test("defaults_test", "dps310", test_defaults, NULL);
+    qos_add_test("rw_regs_test", "dps310", rw_regs_test, NULL);
+    qos_add_test("reset_test", "dps310", test_reset, NULL);
+    qos_add_test("ro_regs_test", "dps310", ro_regs_test, NULL);
+    qos_add_test("oob_test", "dps310", oob_test, NULL);
+    qos_add_test("unimp_reg_test", "dps310", unimp_reg_test, NULL);
+}
+libqos_init(dps310_register_nodes);
diff --git a/tests/qtest/meson.build b/tests/qtest/meson.build
index 0b2b27a..300e5a1 100644
--- a/tests/qtest/meson.build
+++ b/tests/qtest/meson.build
@@ -343,6 +343,7 @@ qos_test_ss.add(
   'adc128d818-test.c',
   'adm1272-test.c',
   'adm1266-test.c',
+  'dps310-test.c',
   'ds1338-test.c',
   'e1000-test.c',
   'eepro100-test.c',
-- 
2.56.1


