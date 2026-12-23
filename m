Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B925F606A333
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 10:18:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=Yzg2upXF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgJPi-0000IE-TK; Wed, 23 Dec 2026 05:17:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <6c661da66fed7a9b69b0e6e2eb5a4fc9573c1473@kylie.crudebyte.com>)
 id 1xgJPb-0000HV-Mt
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 05:17:37 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <6c661da66fed7a9b69b0e6e2eb5a4fc9573c1473@kylie.crudebyte.com>)
 id 1xgJPX-0006Zc-UA
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 05:17:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Cc:To:Subject:Date:From:References:In-Reply-To:
 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:Content-ID:
 Content-Description; bh=nUDbDQ6oFPUwRgxeM1z92xxL/O27JWgu7zUmK+rxkn8=; b=Yzg2u
 pXFuQHpBBJcXNip9KyNL3B668+j1P7vHA8+v7c/+YFOo10ASY01jvjTNLZXbEtcEr+4yiHoWMZwgG
 IcLxSdmpnfjEmDHXunXvj1qenQuG9D0GgQsPu/M/Zs2YyOZxCR5rQ02OYiuxtPlCCe6lonPYbKZci
 ihedBLJh7XZjfdzLV4oJej6asQp0wFMmb2AmEG7++asyZ0YJfM8siplOUvlWSKJTwzXYOteniRbBW
 UzEK8ZhZBNer1w8qmY9TCkZzd1jFIBAa6aS3fcBmrjfkG4BazKJEcg2M6MuDY2MrAIfjAcE5HBIAG
 xq/qwPBqZyEPt5dYEy6WktVXvBR8ay9NjANL4us4YjSOqTcmrdIuOZnXsuFZwHrg+78hOMXqpyJ7e
 KyR2FSHcu8Cov6LwUqInEeEluqgZQArqIDGU6xa6bYSaEsAgyf2XXlXQOJ890/cJpgFRfbrJCq0XA
 WGgjMmCmRWGzr/2IAyWKpYBpmgZsjfDE3jNUZG5kQpL05PShTp8mLiN43r++g8jSLk+ZyY+h8uSHQ
 vuooHHYiZuvFAlD9Q8lVkeed8i7vOlI/DbJhLGWKwYOvYp+47w6PGtl6r2TcYNxUur4VKtgH92w/S
 u1b+IeCRl4zmnWUduzEYYybiM87lasbEE0xnYtXefu8FnXNh4U2mtwfKu1Qw+A=;
Message-ID: <6c661da66fed7a9b69b0e6e2eb5a4fc9573c1473.1798020584.git.qemu_oss@crudebyte.com>
In-Reply-To: <cover.1798020584.git.qemu_oss@crudebyte.com>
References: <cover.1798020584.git.qemu_oss@crudebyte.com>
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
Date: Wed, 23 Dec 2026 11:09:44 +0100
Subject: [PULL 1/8] tests/unit/forktest: disable core dumps for expected aborts
To: qemu-devel@nongnu.org
Cc: Greg Kurz <groug@kaod.org>,
 Richard Henderson <richard.henderson@linaro.org>,
 Fabiano Rosas <farosas@suse.de>
Received-SPF: pass client-ip=5.189.157.229;
 envelope-from=6c661da66fed7a9b69b0e6e2eb5a4fc9573c1473@kylie.crudebyte.com;
 helo=kylie.crudebyte.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The test-9p-internals test suite is expecting certain individual tests to
abort() the running (sub)process. So process abortion is the sane result.

Therefore disable core dumps specifically for those subprocesses running
those tests expected to abort(), to prevent them from spilling the
test directory with useless core dumps.

Core dumps are not disabled for tests that are not expected to abort. So
these would still rightfully generate core dumps.

To actually disable the core dumps:

  - Linux: call prctl(PR_SET_DUMPABLE, 0)

  - other POSIX systems: call setrlimit(RLIMIT_CORE, ...) to set it to 0

This distinguishment addresses a quirk with the Linux kernel. The latter
supports setting RLIMIT_CORE as well, however by setting it to zero it
would cause the Linux kernel to ignore this setting if core dumps are
piped (i.e. if /proc/sys/kernel/core_pattern contains a pipe command).

An alternative would be setting RLIMIT_CORE to one, which would disable
core dumps also with piped dumps, however that would still cause them to
generate messages in dmesg on Linux.

One downside of prctl(PR_SET_DUMPABLE, 0): it also disallows attaching
to the running process for debugging purposes. Already attached ones
should not be affected though, so we should be fine.

And prctl() is a Linux-specific API. So we can't use it on other systems,
therefore the used fallback to setrlimit(RLIMIT_CORE, ...).

Fixes: 02ef1ea11190 ("tests/unit: add test-9p-internals.c")
Reported-by: Fabiano Rosas <farosas@suse.de>
Tested-by: Fabiano Rosas <farosas@suse.de>
Link: https://lore.kernel.org/qemu-devel/E1xfiyN-00000000VEb-1Vdp@kylie.crudebyte.com
Signed-off-by: Christian Schoenebeck <qemu_oss@crudebyte.com>
---
 meson.build           |  2 ++
 tests/unit/forktest.h | 25 +++++++++++++++++++++++++
 2 files changed, 27 insertions(+)

diff --git a/meson.build b/meson.build
index 54b9cafd12..45c4f2daa4 100644
--- a/meson.build
+++ b/meson.build
@@ -2707,6 +2707,8 @@ config_host_data.set('CONFIG_GETCPU',
 config_host_data.set('CONFIG_GETRANDOM',
                      cc.has_function('getrandom') and
                      cc.has_header_symbol('sys/random.h', 'GRND_NONBLOCK'))
+config_host_data.set('CONFIG_PRCTL_PR_SET_DUMPABLE',
+                     cc.has_header_symbol('sys/prctl.h', 'PR_SET_DUMPABLE'))
 config_host_data.set('CONFIG_PRCTL_PR_SET_TIMERSLACK',
                      cc.has_header_symbol('sys/prctl.h', 'PR_SET_TIMERSLACK'))
 config_host_data.set('CONFIG_RTNETLINK',
diff --git a/tests/unit/forktest.h b/tests/unit/forktest.h
index ece5ccd835..149d5b2e00 100644
--- a/tests/unit/forktest.h
+++ b/tests/unit/forktest.h
@@ -12,6 +12,12 @@
 
 #include <signal.h>
 #include <sys/wait.h>
+#ifdef CONFIG_POSIX
+# include <sys/resource.h>
+#endif
+#ifdef CONFIG_PRCTL_PR_SET_DUMPABLE
+# include <sys/prctl.h>
+#endif
 
 /* Test case passed without aborting, as expected. */
 #define FORKTEST_EXIT_OK 0
@@ -30,6 +36,21 @@ static inline void forktest_exit(int code)
     _exit(code);
 }
 
+/* disable core dumps in caller's process */
+static inline void forktest_disable_coredumps(void)
+{
+#ifdef CONFIG_PRCTL_PR_SET_DUMPABLE
+    prctl(PR_SET_DUMPABLE, 0L);
+#elif defined(CONFIG_POSIX)
+    struct rlimit rlim;
+
+    if (getrlimit(RLIMIT_CORE, &rlim) == 0) {
+        rlim.rlim_cur = 0;
+        setrlimit(RLIMIT_CORE, &rlim);
+    }
+#endif
+}
+
 /* Wraps the actual test code to run, forked into a subprocess. */
 typedef struct {
     /* entry point of the test case (to be executed on a subprocess) */
@@ -63,6 +84,10 @@ static inline void forktest_run(ForkTest test)
         g_error("fork failed: %s", g_strerror(errno));
     }
     if (pid == 0) {
+        if (test.expect_abort) {
+            /* prevent test's expected abort() from writing a core dump */
+            forktest_disable_coredumps();
+        }
         test.child_fn(test.opaque);
         forktest_exit(FORKTEST_EXIT_MISSED);
     }
-- 
2.47.3


