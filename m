Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17F3A606A31F
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 08:15:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xi5oG-0007J1-16; Mon, 28 Dec 2026 03:10:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maobibo@loongson.cn>)
 id 1xi5nP-0006Eu-7s
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 03:09:40 -0500
Received: from mail.loongson.cn ([114.242.206.163])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <maobibo@loongson.cn>) id 1xi5nL-00054n-8D
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 03:09:28 -0500
Received: from loongson.cn (unknown [10.40.46.54])
 by gateway (Coremail) with SMTP id _____8BxuLUrGTJr7+QsAA--.26878S3;
 Mon, 28 Dec 2026 16:09:15 +0800 (CST)
Received: from fedora.loongson.cn (unknown [127.0.0.1])
 by front1 (Coremail) with SMTP id qMiowJDxE+QqGTJrezZDAA--.62545S4;
 Mon, 28 Dec 2026 16:09:15 +0800 (CST)
From: Bibo Mao <maobibo@loongson.cn>
To: qemu-devel@nongnu.org
Cc: Yemu Lu <luyemu@loongson.cn>
Subject: [PULL 22/24] tests/data/acpi/loongarch64: Update expected DSDT.*
Date: Mon, 28 Dec 2026 16:10:30 +0800
Message-ID: <20261228081032.2627954-23-maobibo@loongson.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261228081032.2627954-1-maobibo@loongson.cn>
References: <20261228081032.2627954-1-maobibo@loongson.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: qMiowJDxE+QqGTJrezZDAA--.62545S4
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBj93XoWxWw4fXr47Jw1fuF4xtw47trc_yoWrGFyDp3
 43A3sakr4IyFn7Ga4DGr1DXFn7JFZF9FsxWFWFq34fCFZIkr98Xw1Sqr97Ka4jy345Xa18
 ZFykWr1rJF95WFcCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
 sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
 0xBIdaVrnRJUUUkIb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
 IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
 e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
 0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAF
 wI0_Gr1j6F4UJwAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07AIYIkI8VC2zVCFFI
 0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWrXVW3AwAv7VC2z280
 aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JMxAIw28Icx
 kI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2Iq
 xVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUXVWUAwCIc40Y0x0EwIxGrwCI42
 IY6xIIjxv20xvE14v26ryj6F1UMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY
 6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280aV
 CY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU0lPfDUUUUU==
Received-SPF: pass client-ip=114.242.206.163; envelope-from=maobibo@loongson.cn;
 helo=mail.loongson.cn
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Update DSDT table with pci native and acpi hotplug feature enabled.

The disassembled differences with tests/data/acpi/loongarch64/virt/DSDT*
like this:
-    Device (L000)
+    Scope (_SB)
     {
-        Name (_HID, "PNP0C0F" /* PCI Interrupt Link Device */)  // _HID: Hardware ID
-        Name (_UID, Zero)  // _UID: Unique ID
-        Name (_PRS, ResourceTemplate ()  // _PRS: Possible Resource Settings
+        Device (L000)
         {
-            Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, ,, )
+            Name (_HID, "PNP0C0F" /* PCI Interrupt Link Device */)  // _HID: Hardware ID
+            Name (_UID, Zero)  // _UID: Unique ID
+            Name (_PRS, ResourceTemplate ()  // _PRS: Possible Resource Settings
             {
-                0x00000050,
-            }
-        })
-        Name (_CRS, ResourceTemplate ()  // _CRS: Current Resource Settings
-        {
-            Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, ,, )
+                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, ,, )
+                {
+                    0x00000050,
+                }
+            })
+            Name (_CRS, ResourceTemplate ()  // _CRS: Current Resource Settings
+            {
+                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, ,, )
+                {
+                    0x00000050,
+                }
+            })
+            Method (_SRS, 1, NotSerialized)  // _SRS: Set Resource Settings

Signed-off-by: Bibo Mao <maobibo@loongson.cn>
Reviewed-by: Yemu Lu <luyemu@loongson.cn>
---
 tests/data/acpi/loongarch64/virt/DSDT         | Bin 4351 -> 4358 bytes
 tests/data/acpi/loongarch64/virt/DSDT.memhp   | Bin 5572 -> 5579 bytes
 tests/data/acpi/loongarch64/virt/DSDT.numamem | Bin 4357 -> 4364 bytes
 .../data/acpi/loongarch64/virt/DSDT.topology  | Bin 4653 -> 4660 bytes
 tests/qtest/bios-tables-test-allowed-diff.h   |   4 ----
 5 files changed, 4 deletions(-)

diff --git a/tests/data/acpi/loongarch64/virt/DSDT b/tests/data/acpi/loongarch64/virt/DSDT
index 9850873cfe67a9397149967c66690933f2b69d94..322ad747cb09d94f898bddef21fd8c7e4a6f7b7e 100644
GIT binary patch
delta 39
vcmeyb*rvqg66_MfCdk0RxPBwo21a%PrzP>hPVt*}F*b8D%5S#gKFA6H;ROp}

delta 31
ncmZou`mf0466_N4Ux0yuk#Qr}2FA??8Jjs7<u<!=A7ljpoD&IX

diff --git a/tests/data/acpi/loongarch64/virt/DSDT.memhp b/tests/data/acpi/loongarch64/virt/DSDT.memhp
index 5a6a3bc29e75ff5a20b7aa1d87dfff0cf8595668..6bd3306467cbf20d8336647aad479311263091fe 100644
GIT binary patch
delta 39
vcmX@2eOjB#CD<k8v?v1u<JOH_8yMLIoR-7~JH>C_#n{ZrD8Jc`yNwF~{BR5x

delta 31
ncmX@DeMFnfCD<k8h$sUCBilx<4UC%)GB$HE%58S#ZsP&~n;;1u

diff --git a/tests/data/acpi/loongarch64/virt/DSDT.numamem b/tests/data/acpi/loongarch64/virt/DSDT.numamem
index 3a6580b4ee93f9d2a44faffd6ffe9d3ae9ecd4d2..7efed75dd8ae0761eade875f1f9e729182210550 100644
GIT binary patch
delta 39
vcmZow>QUly33dtL5oBOswBE?IfstLnX-RyrQ~c&#jLn>k@|*3rkFx>*#NP^r

delta 31
mcmeBCYE|NL33dr#6=Yyw?Age*fpPOe#%4}Nxy`QJ$5{b__Xv#u

diff --git a/tests/data/acpi/loongarch64/virt/DSDT.topology b/tests/data/acpi/loongarch64/virt/DSDT.topology
index 7901fd9e07225a9d726f94e83e11724d9daae013..b4701a4054bbfba3d0b4261c86575799798adbb1 100644
GIT binary patch
delta 39
vcmZ3hvPFf<CD<jzM2LZbQF$ZR21a%PrzP>hPVt*}F*b8D%5S#ge$NH~)ENsD

delta 31
ncmdm@vQ~x5CD<iISBQauv1B9H2FA??8Jjs7<u<!=zh?sgj|mAI

diff --git a/tests/qtest/bios-tables-test-allowed-diff.h b/tests/qtest/bios-tables-test-allowed-diff.h
index 2ed837faee..dfb8523c8b 100644
--- a/tests/qtest/bios-tables-test-allowed-diff.h
+++ b/tests/qtest/bios-tables-test-allowed-diff.h
@@ -1,5 +1 @@
 /* List of comma-separated changed AML files to ignore */
-"tests/data/acpi/loongarch64/virt/DSDT",
-"tests/data/acpi/loongarch64/virt/DSDT.memhp",
-"tests/data/acpi/loongarch64/virt/DSDT.numamem",
-"tests/data/acpi/loongarch64/virt/DSDT.topology",
-- 
2.54.0


