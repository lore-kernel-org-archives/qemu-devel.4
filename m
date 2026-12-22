Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70934606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 21:23:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=O+tzmE5h
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg7Kk-0004FE-70; Tue, 22 Dec 2026 16:23:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xg7Kb-0004Bg-Fu
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 16:23:39 -0500
Received: from msg-4.mailo.com ([213.182.54.15] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xg7KY-0007F0-5N
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 16:23:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1797974612; bh=+a+LPoU/c1LcE/OrlrE3R0K85hTjig4rbvAMdcZpvZE=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=O+tzmE5hLx1Nyr4zOW1gng0c8oBxkVewQgtEWfAbxFvoBDUE1XzKdlHNZyZ0Ey4H9
 xo1ctNWkTbKmh6HHOHzbZ5v4hIW6KjT3ukRZwW0rXzwIfKWouiwAuYWdZ80S6OVHR9
 TkYZlo8AdJesys9bFa4glKsgCsbFEYTZO/c+iRCM=
Received: by be1-7.in.mailobj.net [192.168.91.17] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 22 Dec 2026 22:23:32 +0100 (CET)
X-EA-Auth: glOQhimRN89zGBRdFY2AkZ6Zim4AKcgjE4xNFd3y4ZXpUOy6R6RJwNG4QOOKQwxC/VUj1mtxP2PILgpLl1gJRW/ic6ZOTSu5
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Markus Armbruster <armbru@pond.sub.org>,
 =?UTF-8?q?Oscar=20Alejandro=20S=C3=A1nchez=20Lucero?= <aleszlucero@gmail.com>
Subject: [RFC PATCH v2 03/13] system/qdev-monitor: Accept QOM child names in
 bus= paths
Date: Tue, 22 Dec 2026 22:23:08 +0100
Message-ID: <20261222212318.14753-4-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222212318.14753-1-philmd@mailo.com>
References: <20261222212318.14753-1-philmd@mailo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.15; envelope-from=philmd@mailo.com;
 helo=mailo.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

A bus= path element selects a device by its ID, type name or
alias. Devices created by board code usually have no ID, so
several of the same type cannot be told apart, e.g. the
SMBus devices of the npcm7xx and npcm8xx SoCs, whose buses
are all named "i2c-bus".

Also match the QOM child name, after the existing matches.
This keeps such paths working once boards stop assigning IDs.

Cc: qemu-stable@nongnu.org
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 system/qdev-monitor.c            |  9 +++++++++
 tests/qtest/npcm7xx_smbus-test.c | 18 ++++++++++++++++++
 2 files changed, 27 insertions(+)

diff --git a/system/qdev-monitor.c b/system/qdev-monitor.c
index b3ca619f3c9f..86eb4245a771 100644
--- a/system/qdev-monitor.c
+++ b/system/qdev-monitor.c
@@ -424,6 +424,7 @@ static DeviceState *qbus_find_dev(BusState *bus, char *elem)
      *   (1) instance id, if present
      *   (2) driver name
      *   (3) driver alias, if present
+     *   (4) QOM child name
      */
     QTAILQ_FOREACH(kid, &bus->children, sibling) {
         DeviceState *dev = kid->child;
@@ -446,6 +447,14 @@ static DeviceState *qbus_find_dev(BusState *bus, char *elem)
             return dev;
         }
     }
+    QTAILQ_FOREACH(kid, &bus->children, sibling) {
+        DeviceState *dev = kid->child;
+
+        if (g_strcmp0(object_get_canonical_path_component(OBJECT(dev)),
+                      elem) == 0) {
+            return dev;
+        }
+    }
     return NULL;
 }
 
diff --git a/tests/qtest/npcm7xx_smbus-test.c b/tests/qtest/npcm7xx_smbus-test.c
index a878cdc00142..430c3f55ff27 100644
--- a/tests/qtest/npcm7xx_smbus-test.c
+++ b/tests/qtest/npcm7xx_smbus-test.c
@@ -466,6 +466,22 @@ static void test_fifo_mode(gconstpointer data)
     qtest_quit(qts);
 }
 
+/* A bus= path element can be the QOM child name of a device */
+static void test_bus_path(void)
+{
+    QTestState *qts = qtest_init("-machine npcm750-evb "
+                                 "-device tmp105,id=t,address=0x42,"
+                                 "bus=/smbus[3]/i2c-bus");
+    QDict *rsp = qtest_qmp(qts, "{ 'execute': 'qom-get', 'arguments': {"
+                                "'path': '/machine/peripheral/t', "
+                                "'property': 'parent_bus' } }");
+
+    g_assert_cmpstr(qdict_get_str(rsp, "return"), ==,
+                    "/machine/soc/smbus[3]/i2c-bus");
+    qobject_unref(rsp);
+    qtest_quit(qts);
+}
+
 static void smbus_add_test(const char *name, int index, GTestDataFunc fn)
 {
     g_autofree char *full_name = g_strdup_printf(
@@ -481,6 +497,8 @@ int main(int argc, char **argv)
     g_test_init(&argc, &argv, NULL);
     g_test_set_nonfatal_assertions();
 
+    qtest_add_func("npcm7xx_smbus/bus_path", test_bus_path);
+
     for (i = 0; i < NR_SMBUS_DEVICES; ++i) {
         add_test(disable_bus, i);
         add_test(invalid_addr, i);
-- 
2.55.0




