Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C11DC606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 02:19:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nWxeMt4A
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiMnN-00087p-LH; Mon, 28 Dec 2026 21:18:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <koazy271@gmail.com>)
 id 1xiMnI-00087a-BC
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 21:18:32 -0500
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <koazy271@gmail.com>)
 id 1xiMnG-0005Go-Fs
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 21:18:31 -0500
Received: by mail-pf1-x429.google.com with SMTP id
 d2e1a72fcca58-8e1a4dbdabfso3819077b3a.2
 for <qemu-devel@nongnu.org>; Mon, 28 Dec 2026 18:18:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798510708; x=1799115508; darn=nongnu.org;
 h=mime-version:content-transfer-encoding:content-type:message-id:date
 :subject:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=3Gl1UHYUivxy4gPQxrb4MHHj8sPZy5USZGD82wSPI/0=;
 b=nWxeMt4AN5F35kauPpsIlL8n9/boIgMaoTcPNKCUwonP328sx6S56shMJTaLUYQyI+
 okzqqQ8iTQgDcDuzAaRW4N3xDWG4Tq4XJ3Nppq8yNyn7IuWLov+JzDVdETJcneki9v5P
 yqYSVTeLwgv7Sf8ioUy1jIHEaDIQNn/I/s9wXL7++/54X/px0y0+X313J6H51bwBz+HB
 aRXToVm+ieoL3ggDoN111IfDomVcdYf2BSwDO8syXexdaex4ODxRms46GZIm2QKSDiDe
 QdhEotcpEKptS+lNthqv3RY+PCST7XdBow/OamJpwINnOCKkt2Nd3Wkrz3m0v6tPVwxj
 I7pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798510708; x=1799115508;
 h=mime-version:content-transfer-encoding:content-type:message-id:date
 :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3Gl1UHYUivxy4gPQxrb4MHHj8sPZy5USZGD82wSPI/0=;
 b=WE4ZRO6D+lH4+oKTIvaLslPz5DCSAqZ3Jql7zOtQNiwAcF/EI4dKGVPiL0W8vIKeNO
 vrqiQcHRBx0MdWsofMDYriAIHlhCiTu0bllzMQI3S/C0Xz5+d9RASUvqOpmQAFKy1pg1
 2W0YEH1iK+2sYqRpxR5TxUdDUgncnBx0WQMb3bIEt/eQU2Vs/OVT8UGmy4dYp/gTrcQZ
 Z3u8GdJgNmEHCiE+LKTw5MHPrf2BoWuXqAm62/zK1xmM0+iVmwlCp7t/u1k9VaV0+6L5
 R3+d0bQvPj1xr818Ar1g3jYcah6qtmADL3vzjcTLSpYB367jIUGFQOkpV2O7pdmdzh3a
 McBA==
X-Gm-Message-State: AB4q+uH86deQ10PdloQWeLO9BzHcObVXm+6R5EaNAyo666AEHLAXVzKy
 0H8K3TzSB5y8kx+rIQ5tMA53RfYj9su86n2oOUGVc63oyrBKUzKy3jvRcTcNY3OriOQ=
X-Gm-Gg: AZFdTZcIb/Mn9cGZAeh5Uxpor/5zGKmdLRvpHJ2frWo5Ofz1nTuwYl4WjXMipJ+7A2C
 IqAtpPQS5jAs9/+BcD5YJLluXDmzPJ43BkhmJZFn20aWDRrHezERHrjKoy67qoHrkG6V95AoZe/
 9YfLrasXWTQQv5sdmhcinxyf53YTD/U77FYFxEQXuW11NBDuofUYn+WXf0+hRYxHTRkgAm1sivK
 ly2h2ZoefP/HfFmNO53sy/rYJCSwou8iX+B+qxX/PBhDDr+upkqkAyOZ3nfZKAyaT00Z8IJvweP
 usBiB7GgJzrHntKehOKWamae0W65hhRVqLsux51coxP1/tNRCGmJRboWZybQ/kw3N9j2CFw57Ah
 V5DPXLNzSoI49dsxZ4bNJw7imDueWWPmDeyXwJw15DFcpbn0zE3OQvmVeG4JkZVzBkmBsAXfSSx
 orSN81f1DwPhF1SNMc7pSx3vohJmYkFoPjKIo2GbSYnGEJYDuRFddDClqrxdX2D7c9VOlgf5d3D
 ZsAipSdor/sawGbZ912aSjB3Z+A3IU9j/iW4ciXz9yYb6eR5KnBm5cNxkYnw5fwOR8XfrBv1ffq
 BgcohOe9TprGSjQWuYMOdT8628ibCjTLU59OsHRz4GXfbAmMSO6elzic+mWdK/5w5Ro=
X-Received: by 2002:a05:6a00:a589:b0:8f2:26c8:7ca9 with SMTP id
 d2e1a72fcca58-8f274e01fe8mr16722758b3a.40.1798510707622; 
 Mon, 28 Dec 2026 18:18:27 -0800 (PST)
Received: from [192.168.1.100] ([116.170.9.196])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24628fc32sm21233964b3a.49.2026.12.28.18.18.26
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 18:18:27 -0800 (PST)
From: koazy <koazy271@gmail.com>
To: qemu-devel@nongnu.org
Subject: [PATCH v2] tests/qtest: Add KVM CET XSS consistency test
Date: Tue, 29 Dec 2026 10:18:22 +0800
Message-ID: <179851070289.3908.3820623612895187635@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::429;
 envelope-from=koazy271@gmail.com; helo=mail-pf1-x429.google.com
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: koazy <koazy_0@163.com>

When running with '-cpu host,migratable=off', QEMU may expose CET shadow
stack (SHSTK) to the guest.  A consistent CPU model must also enumerate
the corresponding user CET state component (IA32_XSS bit 11, CET_USER)
when XSAVES is available, so the guest can correctly save and restore CET
state across context switches.

Older QEMU versions expose SHSTK without CET_USER, which can cause
unexpected shadow stack faults in the guest.  Add a qtest case that checks
this consistency with KVM.  The test is skipped when KVM is unavailable or
when the host does not support CET-SS/XSAVES.

AI-used-for: tests
Signed-off-by: koazy <koazy_0@163.com>
---
Changes in v2:
- Restore the git format-patch footer. No code changes.
- v1: https://lore.kernel.org/qemu-devel/179828667579.6316.543693005969321986@gmail.com/

 tests/qtest/test-x86-cpuid-compat.c | 31 +++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/tests/qtest/test-x86-cpuid-compat.c b/tests/qtest/test-x86-cpuid-compat.c
index 17c09658..2ba0709d 100644
--- a/tests/qtest/test-x86-cpuid-compat.c
+++ b/tests/qtest/test-x86-cpuid-compat.c
@@ -140,6 +140,36 @@ static uint32_t get_feature_word(QList *features, uint32_t eax, uint32_t ecx,
     return 0;
 }
 
+/* Check the realized CPU, excluding features filtered out by KVM. */
+static void test_kvm_cet_xss(void)
+{
+    g_autofree char *path = NULL;
+    QList *words;
+    uint32_t ecx, eax, xss;
+
+    if (!qtest_has_accel("kvm")) {
+        g_test_skip("KVM is not available");
+        return;
+    }
+
+    qtest_start("-accel kvm -S -cpu host,migratable=off");
+    path = get_cpu0_qom_path();
+    words = qobject_to(QList, qom_get(path, "feature-words"));
+    ecx = get_feature_word(words, 7, 0, "ECX");
+    eax = get_feature_word(words, 0xd, 1, "EAX");
+    xss = get_feature_word(words, 0xd, 1, "ECX");
+    qobject_unref(words);
+    qtest_end();
+
+    if (!(ecx & (1U << 7)) || !(eax & (1U << 3))) {
+        g_test_skip("Requires CET-SS and XSAVES");
+        return;
+    }
+
+    /* IA32_XSS bit 11 enumerates the user CET state. */
+    g_assert_cmphex(xss & (1U << 11), ==, 1U << 11);
+}
+
 static void test_feature_flag(const void *data)
 {
     const FeatureTestArgs *args = data;
@@ -413,6 +443,7 @@ int main(int argc, char **argv)
 {
     g_test_init(&argc, &argv, NULL);
 
+    qtest_add_func("x86/cpuid/kvm/cet-xss", test_kvm_cet_xss);
     g_test_add_func("/x86/cpuid/parsing-plus-minus/subprocess",
                     test_plus_minus_subprocess);
     g_test_add_func("/x86/cpuid/parsing-plus-minus", test_plus_minus);
-- 
2.52.0.windows.1


