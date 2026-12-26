Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39B0A606A31F
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 13:07:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w5foU/Or
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhRU6-0002cv-1j; Sat, 26 Dec 2026 08:06:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <koazy271@gmail.com>)
 id 1xhQVz-0008EQ-0o
 for qemu-devel@nongnu.org; Sat, 26 Dec 2026 07:04:47 -0500
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <koazy271@gmail.com>)
 id 1xhQVx-00050T-3x
 for qemu-devel@nongnu.org; Sat, 26 Dec 2026 07:04:46 -0500
Received: by mail-pl1-x634.google.com with SMTP id
 d9443c01a7336-2f74b3a1c2bso28064735ad.1
 for <qemu-devel@nongnu.org>; Sat, 26 Dec 2026 04:04:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798286681; x=1798891481; darn=nongnu.org;
 h=mime-version:content-transfer-encoding:content-type:message-id:date
 :subject:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=FUIIWr7TOC6EHp7lWtKNK/6FENuYhgwoiHaWiIvB9Mk=;
 b=w5foU/OrkzECkBLJ9u3FANEQ/02HI+OyO1eA75khY0VOVMBfK9G7zavBwWIWQGD2vz
 UdBd5KJdoYlX86BRimkfgfYpot0VjCuvX1P3DsunCRN2ITFcH2Ox0nfWrazR7GN8nKP/
 /1xZU1itwFxWASG6pQhCp30chR9Jl1fppI7CxuuXyqVziUP/Q6MOnWpCzc8FELAYKXut
 rXBCvoHlx/06HW2tjN8MdRt1yIs3QroWk7t6MvRuUGfCRPCpnYCrHv33N/XTHsrJQsI1
 AmVPO3rcEcw5wO98bqTTEm+F1hddUII0Awb1u/WWCHvD/nI7zdblHlYR/vPGVtPsNMNl
 KcBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798286681; x=1798891481;
 h=mime-version:content-transfer-encoding:content-type:message-id:date
 :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FUIIWr7TOC6EHp7lWtKNK/6FENuYhgwoiHaWiIvB9Mk=;
 b=TL5pdyeqiiOUf5qnoVHYrbKwPaVoZR2KJqChmEYXsdLMECqkKoiZH/fcKCvwEfHCQv
 UQ33JUQpxWJvpw6XLxC70TNwXD9PyOtOgh6whFaxhB5GfyrS4v8iDcYYRjPebCyC630W
 jtbNwMbCxUa26+mth9XA0PCCcErR9AUo6uXRXVtuRSAFlucHf4kX1qFt7QaSz4xlUKMM
 5pioKnPQkhv8IYFNl5cF2zI4L7ZBjVebTVTdWAYpM2Zo6oMMKl0nfGEYwHBEwsHIn2LW
 epZu24eqOkV+N5DDRW9jPzAnz/SkFADPsdPOE6D4u1S9mHpNIZM/H/uVKqthHpQKotB+
 4erA==
X-Gm-Message-State: AB4q+uFgK2O6jmwAiik2EYTaXaDK00TvOxZiXEqN/MAtjGMaecko7JcH
 qt/DDnKP8KosfPjmMoJOFOBnLFYXEpN4lxz7Hwt1yhlXUcMk7HzO12aJILc1JChwWFI=
X-Gm-Gg: AZFdTZesUwLgMk2nAAgEF64j0mzkYw+Ayk1aSg5G2hi9g92NzkTN0DIINstwb7tqZ3G
 PuV0V2bq0gYPbD6TtvvCyp0h24dq4ukV7+TjybGvxRX45m2zDF+5nHgWQU6f1yCOHz74Przmkte
 Cud3kLNsp59mAZdS6knQkeuc1QqeySM3pp2u2SmGmgULFwP3iMpjxvq4zUR45oUHfKVSzKztNwe
 fuZIp13zfFYm/OoVVg/NXQ4RoZ0yEvNi/NCaWEOdF5Q6A2ywwhGXOdurAtftK/7mMb5choJh57b
 Ej15eQZcD59IJXkfc6SLIjyZlMMyCfTFDup8S+79jqzsfLfAOzO0IpcGJ70fw5DM4fx81XdkmkV
 6QGKqXKfz4OQbD2zBHIskG4RMnAjNoroeajT70EqILfQopopxOUwEVAHcdLjB59AEK45PSqEmiK
 wbYl9W8IGn2m64TWJwICMc9FWYV9I3fLxIErXo8lqaVI5zEUtXZz1Syl5zYr/5NeK+/dC7CIwCP
 sogJ5x4IWIpbLWK33COfq2Q/XN+6sr1AXMvpfYWsXDxuzNu8vBYvUaGdoP6VZudY94P4l3Q8SLG
 uKoKHMzELqS2bBB+u3h2y2OFj31Cy0CDV8qjpQxcXFZFagNUgWjqpCfh4RGggmDkCXM=
X-Received: by 2002:a17:902:ce01:b0:2f5:3364:727a with SMTP id
 d9443c01a7336-2f7722e76camr109628835ad.17.1798286681144; 
 Sat, 26 Dec 2026 04:04:41 -0800 (PST)
Received: from [192.168.1.100] ([116.170.9.196])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f74e12be35sm113642685ad.68.2026.12.26.04.04.39
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 04:04:40 -0800 (PST)
From: koazy <koazy271@gmail.com>
To: qemu-devel@nongnu.org
Subject: [PATCH RESEND] tests/qtest: Add KVM CET XSS consistency test
Date: Sat, 26 Dec 2026 20:04:35 +0800
Message-ID: <179828667579.6316.543693005969321986@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::634;
 envelope-from=koazy271@gmail.com; helo=mail-pl1-x634.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sat, 26 Dec 2026 08:06:18 -0500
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

