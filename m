Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D559606A31F
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 16:44:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zv3HCdGO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiDpm-0004Ye-Qc; Mon, 28 Dec 2026 11:44:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rohit.kuma1313@gmail.com>)
 id 1xiDph-0004YC-Dz
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 11:44:25 -0500
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <rohit.kuma1313@gmail.com>)
 id 1xiDpf-0005l1-8G
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 11:44:24 -0500
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-4ef23c94113so3471679f8f.1
 for <qemu-devel@nongnu.org>; Mon, 28 Dec 2026 08:44:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798476259; x=1799081059; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Qv9D0hG+4UjeHtCkPZjHMG12XmHITu6EfQsxC8MKPiY=;
 b=Zv3HCdGOBlQeAK8UwVD6m4gn4N+JT2Vy232OEpvfNlAjD5X4oWDjy5Jd+B0wJMPhrz
 s63jiNj4KfwpRsMK/Prh57JfG2eJTp2H0P9lkrYr8k7snyz4+HP/OtzYojve5GDrJIpf
 jSLq53Hr9Z2if8wul/GE+hs+ictu/Fkx+xz+BZny02/4l3Aa27EONs14XBXdUZFQmdsu
 6elI4wf24HM+MR2DuANe0H2GTsFlP3gv3oWRvT8uQ19rF9196kvAVcF2OciAQD8ZZFb0
 d1YS2sS7PvItUgyrev6pLET9MhSszAUEOzND04BFQDxNIAG/YrbxLML1JUGhpNRBHEi8
 ECSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798476259; x=1799081059;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Qv9D0hG+4UjeHtCkPZjHMG12XmHITu6EfQsxC8MKPiY=;
 b=iOjxBiN8CF2SlZZ2W7ke6kAloikBKtVtD495QKFuFSN6wstWgpkSU8nYML6necF6S0
 rabVuc4aq4Q3QJLdf3+lyFlMHHu/8LVCbfvRVeYMq6FJE0sfuTDst6XcGctyTeDgl/ku
 ANnEfzDtepr4sZogsfCrIbANLmFtRSalWJKOX+1tTYK4xktGfePfKv+fKnMcdNDaB0Y5
 2du7MZeaz7vLiSJfeQDlVofUQE5bOPvJFS6rFVyKUfG1t5u8hX6o5FxPVQCWwyplblsx
 kVqlb55cX0GnLXSp8bBG9HG/haHu5xY9J9dSpMfR9ZfXSYrUHB47Hrhl2Hyd3K6AUZGi
 fzCQ==
X-Gm-Message-State: AB4q+uGv/jncfAzAicNRVS4C9b/wZk8rozO2Mr42tlU9JI/01UwpOp9N
 02atIEjZS6HpX4nfUIuQaO7E08UdE9NYrFe3v5J9E24UfYhA0MytC2Aa4AJe3ai+FjNCEA==
X-Gm-Gg: AZFdTZdzKn+C5Rk5pRRehE1xE4VHXVoWgedAZw3KAGDlJBlrX7yqOQo/wRapf9D1nHA
 v8t2TV7L6SRJAPbXIEfb2zgcw4N3DuhSsx0cTe+d6mCOkgRFyUj7npyWQIL9gIo/6jd6p/SdU8S
 7UpF4SOXjwAsy6FX8vy1kPiI344bMWgmtHzK+v6bETSlwHeUdLHcqSEWEjKb3GOrPY5etSfiSNx
 FFJOpUr16fjK/U37XP2VxKuUpEdpZLdcDshlNuDbdtNN1JoN72kLwGCQpqEjn1E+1MOFCPYDelE
 Ke6yP2g46boC8/sldGcFFwFcuOA8I91MPQbwKUv6DZr3LmkyhjfVzprlecgg+eya+iT6qkXhC8t
 Rr52wlAPvN675w58J6gmIV048JNcUMdZBE2E6496YR7CMfDXezrc9VQZpGnjY62ftFQ0zONZuC0
 VsDHVvGZPCAti6++xD3t027+nd7RcXcuaHRwe/srEGLn4Dqa4MT/gI2iw+HVfLyeGcCeDATbPkj
 ITX2IoocncWsKWSPTU0K6uHTUyY7R+VLIRcF4J/aASI0VYj5CxOz2Eo5/uDZWo7klol6uhMeiGL
 VxWOE3apPEOgJ0aLiZ0A2ORVOSsX3rzL7q8uDQWil3VmSzN1ryhcMqOP9mXWfsRIgSx58f4DDeN
 +ZFHh7e3lCXImgYnp7OA3nUOwoBVe0w+6TBco/2L7fIbv948oC2Gfkg==
X-Received: by 2002:a05:6000:2109:b0:4f1:490f:d653 with SMTP id
 ffacd0b85a97d-4f1490fd7a1mr21375169f8f.12.1798476259210; 
 Mon, 28 Dec 2026 08:44:19 -0800 (PST)
Received: from dev-dsk-roohiit-1b-afdcb9b2.eu-west-1.amazon.com
 (54-240-197-233.amazon.com. [54.240.197.233])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef133a58cesm61609047f8f.17.2026.12.28.08.44.18
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Mon, 28 Dec 2026 08:44:18 -0800 (PST)
From: Rohitashv Kumar <rohit.kuma1313@gmail.com>
X-Google-Original-From: Rohitashv Kumar <roohiit@amazon.de>
To: qemu-devel@nongnu.org
Cc: den@openvz.org, Rohitashv Kumar <roohiit@amazon.de>,
 qemu-stable@nongnu.org,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Ani Sinha <anisinha@redhat.com>, Fabiano Rosas <farosas@suse.de>,
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>
Subject: [PATCH] tests/qtest/dump: handle builds without CONFIG_WINDUMP
Date: Mon, 28 Dec 2026 16:43:16 +0000
Message-ID: <20261228164316.23614-1-roohiit@amazon.de>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42e;
 envelope-from=rohit.kuma1313@gmail.com; helo=mail-wr1-x42e.google.com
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The win-dmp tests assume the Windows crashdump code is built in.
CONFIG_WINDUMP is only "default y", so a --without-default-devices build
that does not select it gets the win_dump stubs, which reject every
win-dmp request with "x86-64 Windows guest dump not built-in":

  - win-dmp-unavailable asserts that the error mentions "vmcoreinfo" and
    aborts on the stub's message;
  - win-dmp-available can never see win-dmp advertised, since the stub
    win_dump_available() always returns false.

Factor the failing win-dmp request out of win-dmp-unavailable into a
helper. win-dmp-unavailable keeps running in both configurations: it
only requires the "vmcoreinfo" wording when the real implementation is
built in, and still checks that the VM stays usable after the rejected
request. win-dmp-available uses the same request to detect the stub and
skips itself.

Fixes: 62ef6152ab4a ("tests/qtest/dump: reject win-dmp without vmcoreinfo")
Fixes: 49854252fc9f ("tests/qtest/dump: cover win-dmp availability via vmcoreinfo")
Cc: qemu-stable@nongnu.org
Signed-off-by: Rohitashv Kumar <roohiit@amazon.de>
---
 tests/qtest/dump-test.c | 50 +++++++++++++++++++++++++++++++++--------
 1 file changed, 41 insertions(+), 9 deletions(-)

diff --git a/tests/qtest/dump-test.c b/tests/qtest/dump-test.c
index 30c95a3528..a830e31d10 100644
--- a/tests/qtest/dump-test.c
+++ b/tests/qtest/dump-test.c
@@ -180,19 +180,16 @@ static void test_dump_invalid_protocol(void)
 }
 
 /*
- * Requesting win-dmp without a Windows dump header in vmcoreinfo must be
- * rejected with a clear error -- and must leave the VM usable, rather than
- * produce a bogus dump.
+ * Request win-dmp on a guest that has not exposed a Windows dump header,
+ * which must fail. Returns the error description (caller frees).
  */
-static void test_dump_win_dmp_unavailable(void)
+static char *win_dmp_request_error(QTestState *qts)
 {
-    QTestState *qts = dump_test_start();
     g_autofree char *tmp = NULL;
     g_autofree char *proto = NULL;
-    g_autofree char *path = NULL;
     GError *err = NULL;
     QDict *resp, *error;
-    const char *desc;
+    char *desc;
     int fd;
 
     fd = g_file_open_tmp("dump-test-XXXXXX", &tmp, &err);
@@ -206,12 +203,38 @@ static void test_dump_win_dmp_unavailable(void)
         "                 'format': 'win-dmp' } }", proto);
     error = qdict_get_qdict(resp, "error");
     g_assert_nonnull(error);
-    desc = qdict_get_try_str(error, "desc");
+    desc = g_strdup(qdict_get_try_str(error, "desc"));
     g_assert_nonnull(desc);
-    g_assert_nonnull(strstr(desc, "vmcoreinfo"));
     qobject_unref(resp);
     unlink(tmp);
 
+    return desc;
+}
+
+/*
+ * Without CONFIG_WINDUMP (e.g. a --without-default-devices build that does
+ * not select it) the win_dump stubs reject every win-dmp request.
+ */
+static bool win_dmp_not_built_in(const char *desc)
+{
+    return strstr(desc, "not built-in") != NULL;
+}
+
+/*
+ * Requesting win-dmp without a Windows dump header in vmcoreinfo must be
+ * rejected with a clear error -- and must leave the VM usable, rather than
+ * produce a bogus dump.
+ */
+static void test_dump_win_dmp_unavailable(void)
+{
+    QTestState *qts = dump_test_start();
+    g_autofree char *desc = win_dmp_request_error(qts);
+    g_autofree char *path = NULL;
+
+    if (!win_dmp_not_built_in(desc)) {
+        g_assert_nonnull(strstr(desc, "vmcoreinfo"));
+    }
+
     /* the failed request must not wedge the VM: a plain dump still works */
     path = do_dump(qts, NULL);
     assert_valid_elf_core(path);
@@ -264,6 +287,7 @@ static void test_dump_win_dmp_available(void)
     g_autofree uint8_t *note = g_malloc0(notesz);
     Elf64_Nhdr *nhdr = (Elf64_Nhdr *)note;
     WinDumpHeader64 *hdr;
+    g_autofree char *desc = NULL;
     FWCfgVMCoreInfo info;
     QFWCFG *fw_cfg;
     QOSState *qs;
@@ -281,6 +305,14 @@ static void test_dump_win_dmp_available(void)
     memcpy(hdr->ValidDump, "DU64", sizeof(hdr->ValidDump));
 
     qs = qtest_pc_boot("-device vmcoreinfo -m 16");
+
+    desc = win_dmp_request_error(qs->qts);
+    if (win_dmp_not_built_in(desc)) {
+        g_test_skip("win-dmp support not built in");
+        qtest_shutdown(qs);
+        return;
+    }
+
     fw_cfg = pc_fw_cfg_init(qs->qts);
 
     /* with no guest note yet, win-dmp must not be advertised */
-- 
2.47.3


