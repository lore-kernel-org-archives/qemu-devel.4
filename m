Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25162606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 20:56:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Fx8wiNui
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjjfF-0007sy-5Q; Fri, 01 Jan 2027 15:55:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjjfE-0007sJ-7c
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:55:52 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjjfC-0005fz-5r
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:55:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798836949;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=hR/S+efcFKJar5ezDOrunlSiUsGe6nv+PYXGndi7+Qs=;
 b=Fx8wiNui2T7W957wH4SSX3CtxexEtznz9Sc+4eM727ZTLb0ZoCAlfx8hApwhyi+bLjI7kN
 nQ2jT+fa2O9zSGoYMM9v58aVKwazt0stzFkhF46ZH6HFsas98TEXc0XOeJb6PvQOBd8es3
 7qwoc/UC6JdfIyWGc4PB9/U+MUJ7CRE=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-82-wJW0XBN_Nvq-xqlSAOJqyQ-1; Fri,
 1 Jan 2027 20:55:45 +0000
X-MC-Unique: wJW0XBN_Nvq-xqlSAOJqyQ-1
X-Mimecast-MFC-AGG-ID: wJW0XBN_Nvq-xqlSAOJqyQ_1798836944
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 9B3B7195608C; Fri,  1 Jan 2027 20:55:44 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id B485F1956088; Fri,  1 Jan 2027 20:55:43 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: qemu-devel@nongnu.org
Cc: Quintin Kong <quintin.kong@foxmail.com>
Subject: [PULL 15/29] linux-user/i386: Clear the direction flag for signal
 handlers
Date: Fri,  1 Jan 2027 21:54:59 +0100
Message-ID: <20270101205514.2322866-16-pbonzini@redhat.com>
In-Reply-To: <20270101205514.2322866-1-pbonzini@redhat.com>
References: <20270101205514.2322866-1-pbonzini@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.133.124; envelope-from=pbonzini@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -5
X-Spam_score: -0.6
X-Spam_bar: /
X-Spam_report: (-0.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.134,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-21.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Quintin Kong <quintin.kong@foxmail.com>

The direction flag (DF) in x86 sets the direction of string
instructions: the addresses go up if DF is clear, and down if it is set.

When a signal arrives while DF is set, QEMU leaves it set for the signal
handler. For example, if the memory holds "1234567message" and the
handler copies "message" with "rep movsb", QEMU copies "234567m" instead:
the "m" and the six bytes before it. This also overwrites the memory
before the destination.

Linux clears DF before it calls the handler, as the ABI requires on
function entry. Do the same in setup_frame() and setup_rt_frame(), and
add a test.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5306
AI-used-for: tests
Signed-off-by: Quintin Kong <quintin.kong@foxmail.com>

Link: https://lore.kernel.org/r/tencent_F8AC626A8674543A53087E9CC3D1A8F5CE0A@qq.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 linux-user/i386/signal.c     |  4 +--
 tests/tcg/i386/signal-df.c   | 48 ++++++++++++++++++++++++++++++++++++
 tests/tcg/i386/meson.build   |  1 +
 tests/tcg/x86_64/meson.build |  1 +
 4 files changed, 52 insertions(+), 2 deletions(-)
 create mode 100644 tests/tcg/i386/signal-df.c

diff --git a/linux-user/i386/signal.c b/linux-user/i386/signal.c
index 9650fac9400..ad00cd17880 100644
--- a/linux-user/i386/signal.c
+++ b/linux-user/i386/signal.c
@@ -522,7 +522,7 @@ void setup_frame(int sig, struct target_sigaction *ka,
     cpu_x86_load_seg(env, R_ES, __USER_DS);
     cpu_x86_load_seg(env, R_SS, __USER_DS);
     cpu_x86_load_seg(env, R_CS, __USER_CS);
-    env->eflags &= ~TF_MASK;
+    env->eflags &= ~(TF_MASK | DF_MASK);
 }
 #endif
 
@@ -613,7 +613,7 @@ void setup_rt_frame(int sig, struct target_sigaction *ka,
     cpu_x86_load_seg(env, R_ES, __USER_DS);
     cpu_x86_load_seg(env, R_CS, __USER_CS);
     cpu_x86_load_seg(env, R_SS, __USER_DS);
-    env->eflags &= ~TF_MASK;
+    env->eflags &= ~(TF_MASK | DF_MASK);
     return;
 
 give_sigsegv:
diff --git a/tests/tcg/i386/signal-df.c b/tests/tcg/i386/signal-df.c
new file mode 100644
index 00000000000..c0fe2964fe2
--- /dev/null
+++ b/tests/tcg/i386/signal-df.c
@@ -0,0 +1,48 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+/*
+ * Test that the direction flag is clear on entry to a signal handler,
+ * and that it is restored on return.
+ */
+#include <assert.h>
+#include <signal.h>
+#include <stdio.h>
+#include <string.h>
+
+static const char text[] = "1234567message";
+static char buf[17];
+
+static void handler(int sig)
+{
+    const char *from = text + 7;    /* "message" */
+    char *to = buf + 8;
+    long len = 7;
+
+    /* If DF is set, this copies "234567m" to buf + 2 instead. */
+    asm volatile("rep movsb\n\tcld"
+                 : "+S"(from), "+D"(to), "+c"(len) : : "memory", "cc");
+}
+
+static void test(int flags)
+{
+    struct sigaction sa = { .sa_handler = handler, .sa_flags = flags };
+    char c[2], *p = c + 1;
+
+    memset(buf, '.', 16);
+    assert(sigaction(SIGTRAP, &sa, NULL) == 0);
+
+    /* The handler runs at int3.  DF must be set again for stosb. */
+    asm volatile("std\n\tint3\n\tstosb\n\tcld"
+                 : "+D"(p) : "a"(0) : "memory", "cc");
+
+    fprintf(stderr, "%s\n", buf);
+    assert(strcmp(buf, "........message.") == 0);
+    assert(p == c);
+}
+
+int main(void)
+{
+    /* On i386, these use different signal frames. */
+    test(0);
+    test(SA_SIGINFO);
+    return 0;
+}
diff --git a/tests/tcg/i386/meson.build b/tests/tcg/i386/meson.build
index d80522ad347..d11527d20f2 100644
--- a/tests/tcg/i386/meson.build
+++ b/tests/tcg/i386/meson.build
@@ -9,6 +9,7 @@ tests += {
     'cflags': ['-ffreestanding', '-fno-stack-protector', '-nostdlib'],
   },
   'modify-ldt.c': {},
+  'signal-df.c': {},
   'test-aes.c': {'cflags': ['-O1', '-msse2', '-maes']},
   'test-i386-adcox.c': {'cflags': ['-O2']},
   'test-i386-blendv.c': {'cflags': ['-msse4.1']},
diff --git a/tests/tcg/x86_64/meson.build b/tests/tcg/x86_64/meson.build
index d19dd95bf45..6899775720c 100644
--- a/tests/tcg/x86_64/meson.build
+++ b/tests/tcg/x86_64/meson.build
@@ -27,6 +27,7 @@ test_mmx_h = custom_target('test_mmx_h',
 
 tests += {
   '../i386/modify-ldt.c': {},
+  '../i386/signal-df.c': {},
   '../i386/test-i386-ssse3.c': {},
   '../i386/test-3dnow.c': {
     'cflags': ['-I', meson.current_build_dir(),
-- 
2.98.0



