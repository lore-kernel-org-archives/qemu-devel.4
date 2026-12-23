Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9E61606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 17:04:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Zmineid
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgPj7-0003uM-DU; Wed, 23 Dec 2026 12:02:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xgPil-0003iA-LQ
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 12:01:50 -0500
Received: from mail-ot1-x32a.google.com ([2607:f8b0:4864:20::32a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xgPii-0003bF-F4
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 12:01:46 -0500
Received: by mail-ot1-x32a.google.com with SMTP id
 46e09a7af769-86662cef137so1032382a34.0
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 09:01:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798045303; cv=none;
 d=google.com; s=arc-20260327;
 b=O+LxWJgcX560cWle3nu0VXH42fCwAJP+NSFS0pekzUbrAs+K9X0XNgKcQrjRykEDcd
 pltN6uTXg1cOE2dZl+kOXotyUdDnSqJQjLFRQAWP47frMyD4AQTwsv0iFn44tFFMWry3
 n9agecGH16J9chf8nsvkARTTg/fYxLhU283pjSZygQSCtC9TkAWH4P+TX7wsLDEChUqk
 /XHmL+Slo6tMjxxrJzRVna+i198gx0rhRRaH5oQlAkeVaHugf/bF/iLoA713JEb/tWzn
 uBKIUbXnZ2MH/R8NT5XNlTt7/IiCME0Pj6Dj2yJoJMkJX5KXENHFutgaNChEY2Z9jC2Z
 yyqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=j/mN1crJ/SbX5jqUo0HbMMhuNDFdxfZ+uS9VgyP/ra0=;
 fh=/lSRyL5j7O2mVhz9wwvRMq4ZREHqRMk9c2qbr85O+TI=;
 b=OU76ExFfLNTHUOwZPsOx2MoUo84U2jdG4aXz3fzJAWz510/oYIHs7m7LefY+A7cX56
 4Y5uDotbq+DM56jsm09aagtml0f+aWi/nlNfROubq5+WLf/PDeutoKViC5aP6BA3E204
 5JVbwUua325DqCjq/dU6ypsxYnpww5VTU5uO1v7RVGiTnrzHdZhfPVFig6HwtpWajDyA
 l7mC5CSEos3LdN4B9ETBgj1Daet06I7fn5v4LUQMQ9t2KatTpKj6hQ/RlgrRjZCYN3j/
 S4kGDE3tPReHUUt1YiAQVu/HrIknWXtXEdcfKb+N82U3n9jHYBU+1lXLc75QRFhO2sY6
 pP5Q==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798045303; x=1798650103; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=j/mN1crJ/SbX5jqUo0HbMMhuNDFdxfZ+uS9VgyP/ra0=;
 b=0Zmineid8wrLIgxRGg2lh+d4DH9dvYMoZsglxN7IqfP3UyTdbTQ6mKYTguZg9yJDCn
 Mr9iMSyVg3YAnirp8sF09mgUtlbx4Q2inPkPt0C3xQ3goOEezUqP3CNgIbF5Apqbb+AI
 J+0hYgWodyd0UYSOyxzmokzeb+vRC/1VFrE/CKvf33QiYNDR8jg33/bFY6m53gusrCD4
 LF91cOHD/LJv/AByws7dbPSAkMJSv/OtQGa63LaU2lFHqVZu65BrFiq6hIjnmAc/tLD1
 HFYVk+qQbaJ/qTMPWX1mdWspki1zgE/cOguyNZQ+GKiQ8W2HbCwqD7rws0t/UfaHEDaC
 ovdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798045303; x=1798650103;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=j/mN1crJ/SbX5jqUo0HbMMhuNDFdxfZ+uS9VgyP/ra0=;
 b=f16CwzZzaHpaK12c8JYpOUM6xxf56cUbO3VcnV6hVH3LovJNcG5kGGBiMfIzUF0jL3
 DOREqx3gMALzlTh04nCM5z0xBtSbEYdlLZj+s0zO98QxE57TXkBCNKrjbkiY7vAiRf/b
 ekwHF7hxmuXCnPEczbaRhuGdxw0KMiLOljeaEK2OVQwySb3jg9vuXmSd2YhoLdJpEvZo
 AU2qBnfgboQlzBEkaj4erinoV5zZ+kUuC7RPZvR75ajUFjE3mBKAYPvWGDGIeShR1pLG
 UdqcrFefug38cZ/7+1f8yitsodqrWPq+3kcwiJoYk3m6TBt/GLTdJveJLxBOOlkAkO4O
 gfMw==
X-Gm-Message-State: AB4q+uHPIoEaqgAuTKQ4Gu+bJ5fVwxzr7MFGQeF/hKEluc54yFl0smAa
 U7SINIq4sBZaLA6Ov/IK6S6mBkAkEClZ7MYnO3m0cqS+qkrGDzvlgh20W48oUaeC9ui4ygwbMa8
 zFTxkelXH6/XokaLa/q7c3JMykOYxDskMCvnd
X-Gm-Gg: AZFdTZdOMhNwya1rCA+OQCEN/68G2DWkZDAOLu1hF11omh0MjiYdhGZI1XdibE+UXpQ
 dtmva+RC395NtYVtWPHYz0LwYayDirqU6WNtymZZyq8egc+LWk/Y4er2diqNyRRSbvG3W8anrtI
 io5zj8Sc8lx8F89uYCgZA1WM/JAfXPf+cQSAuT7Mdv/ZxmCpRGkWuJcpP2HnkWuuaRyj+Q4dEFw
 3Cb6dvg03oW07+x72odQOSxXCGeKLLKhMnQYcJ9o9W7MWnQNgnvR1Q31HVzwvke+K5YYQu88Fom
 NkegOxWlKSolkcUryMzLIyrRVBUEyCtenw8hiEvmYLCJT+v6Ruuqn0MB2JZC5dHp79SAU4a7fOI
 82AuZ+7uF+qVi+4ZEJf/92EzVOlmBR4H8ON+zKrXS6ve+JDyOGWj4wxvZRdA=
X-Received: by 2002:a05:6808:c121:b0:588:9171:c763 with SMTP id
 5614622812f47-5899b58ef78mr5392403b6e.9.1798045302936; Wed, 23 Dec 2026
 09:01:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: TAKANO Mitsuhiro <takano32@gmail.com>
Date: Thu, 24 Dec 2026 02:01:31 +0900
X-Gm-Features: Aa3M54rWsdMcIi_43LOeMtLbwtvd_bevZDw6KG0IQP1YS7g9MPeTXrGFJhLIzsw
Message-ID: <CAG8L8SpKEUwDk9Emy0d0QvcCg-mofE09UQr+8pi+_N6he+5R=w@mail.gmail.com>
Subject: [PATCH 04/12] linux-user: resend a signal that reaches a thread
 without a CPU
To: qemu-devel@nongnu.org
Cc: Helge Deller <deller@gmx.de>, Laurent Vivier <laurent@vivier.eu>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?B?QWxleCBCZW5uw6ll?= <alex.bennee@linaro.org>, 
 Richard Henderson <richard.henderson@linaro.org>,
 Michael Tokarev <mjt@tls.msk.ru>, qemu-stable@nongnu.org
Content-Type: multipart/alternative; boundary="000000000000925c3e0663500b5a"
Received-SPF: pass client-ip=2607:f8b0:4864:20::32a;
 envelope-from=takano32@gmail.com; helo=mail-ot1-x32a.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000925c3e0663500b5a
Content-Type: text/plain; charset="UTF-8"

QEMU's helper threads, such as the RCU thread, leave SIGILL and SIGFPE
unblocked.  When a guest blocks one of them and sends it to itself
with kill(), the host may deliver it to such a helper thread.
host_signal_handler() then calls get_task_state() on a NULL thread_cpu
and QEMU crashes.

When a signal that was sent by a process reaches a thread with no CPU,
block it in that thread and send it to the process again, so that the
host delivers it to a guest thread or keeps it pending.  The original
siginfo (si_code, sender pid and uid, si_value) is lost, because QEMU
sends the signal again itself.

AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
 linux-user/signal.c                           | 17 ++++++-
 .../tcg/multiarch/linux/linux-kill-blocked.c  | 46 +++++++++++++++++++
 tests/tcg/multiarch/meson.build               |  1 +
 3 files changed, 62 insertions(+), 2 deletions(-)
 create mode 100644 tests/tcg/multiarch/linux/linux-kill-blocked.c

diff --git a/linux-user/signal.c b/linux-user/signal.c
index 508ebfd071..6fc1a264c8 100644
--- a/linux-user/signal.c
+++ b/linux-user/signal.c
@@ -1072,8 +1072,8 @@ static uintptr_t host_sigbus_handler(CPUState *cpu,
siginfo_t *info,
 static void host_signal_handler(int host_sig, siginfo_t *info, void *puc)
 {
     CPUState *cpu = thread_cpu;
-    CPUArchState *env = cpu_env(cpu);
-    TaskState *ts = get_task_state(cpu);
+    CPUArchState *env;
+    TaskState *ts;
     target_siginfo_t tinfo;
     host_sigcontext *uc = puc;
     struct emulated_sigtable *k;
@@ -1082,6 +1082,19 @@ static void host_signal_handler(int host_sig,
siginfo_t *info, void *puc)
     bool sync_sig = false;
     void *sigmask;

+    /*
+     * The host may deliver a signal sent to the process to a QEMU
+     * helper thread, which has no guest CPU.  Block it there and send
+     * it again, so that it reaches a guest thread.
+     */
+    if (!cpu && info->si_code <= 0) {
+        sigaddset(host_signal_mask(uc), host_sig);
+        kill(getpid(), host_sig);
+        return;
+    }
+    env = cpu_env(cpu);
+    ts = get_task_state(cpu);
+
     if (host_sig == host_interrupt_signal) {
         ts->signal_pending = 1;
         cpu_exit(thread_cpu);
diff --git a/tests/tcg/multiarch/linux/linux-kill-blocked.c
b/tests/tcg/multiarch/linux/linux-kill-blocked.c
new file mode 100644
index 0000000000..3cad7ee82f
--- /dev/null
+++ b/tests/tcg/multiarch/linux/linux-kill-blocked.c
@@ -0,0 +1,46 @@
+/*
+ * Test that a blocked SIGILL or SIGFPE sent with kill() stays pending.
+ *
+ * QEMU's helper threads do not block these signals, so the host may
+ * deliver them to a thread that has no guest CPU.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+#include <assert.h>
+#include <signal.h>
+#include <stdlib.h>
+#include <sys/wait.h>
+#include <time.h>
+#include <unistd.h>
+
+static void test_signal(int sig)
+{
+    struct timespec timeout = { .tv_sec = 5 };
+    sigset_t set;
+    int status;
+    pid_t pid;
+
+    /* Fork so that each round starts with fresh helper threads. */
+    pid = fork();
+    assert(pid != -1);
+    if (pid == 0) {
+        sigemptyset(&set);
+        sigaddset(&set, sig);
+        assert(sigprocmask(SIG_BLOCK, &set, NULL) == 0);
+        assert(kill(getpid(), sig) == 0);
+        _exit(sigtimedwait(&set, NULL, &timeout) == sig ? 0 : 1);
+    }
+    assert(waitpid(pid, &status, 0) == pid);
+    assert(WIFEXITED(status) && WEXITSTATUS(status) == 0);
+}
+
+int main(void)
+{
+    int i;
+
+    for (i = 0; i < 10; i++) {
+        test_signal(SIGILL);
+        test_signal(SIGFPE);
+    }
+    return EXIT_SUCCESS;
+}
diff --git a/tests/tcg/multiarch/meson.build
b/tests/tcg/multiarch/meson.build
index 7818d24041..ffbbd55aa3 100644
--- a/tests/tcg/multiarch/meson.build
+++ b/tests/tcg/multiarch/meson.build
@@ -51,6 +51,7 @@ tests += {
   multiarch/'test-xpage-chain.c': {'cflags': ['-lpthread']},
   multiarch/'testthread.c': {'cflags': ['-lpthread']},
   multiarch/'threadcount.c': {'cflags': ['-lpthread']},
+  multiarch/'linux/linux-kill-blocked.c': {},
   multiarch/'linux/linux-msgrcv.c': {},
   multiarch/'vma-pthread.c': {'cflags': ['-lpthread']},
 }

TAKANO Mitsuhiro <takano32@gmail.com>

--000000000000925c3e0663500b5a
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">QEMU&#39;s helper threads, such as the RCU thread, leave =
SIGILL and SIGFPE<br>
unblocked.=C2=A0 When a guest blocks one of them and sends it to itself<br>
with kill(), the host may deliver it to such a helper thread.<br>
host_signal_handler() then calls get_task_state() on a NULL thread_cpu<br>
and QEMU crashes.<br>
<br>
When a signal that was sent by a process reaches a thread with no CPU,<br>
block it in that thread and send it to the process again, so that the<br>
host delivers it to a guest thread or keeps it pending.=C2=A0 The original<=
br>
siginfo (si_code, sender pid and uid, si_value) is lost, because QEMU<br>
sends the signal again itself.<br>
<br>
AI-used-for: code, tests<br>
Signed-off-by: TAKANO Mitsuhiro &lt;<a href=3D"mailto:takano32@gmail.com" t=
arget=3D"_blank" rel=3D"noreferrer">takano32@gmail.com</a>&gt;<br>
---<br>
=C2=A0linux-user/signal.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| 17 ++++++-<br>
=C2=A0.../tcg/multiarch/linux/linux-kill-blocked.c=C2=A0 | 46 +++++++++++++=
++++++<br>
=C2=A0tests/tcg/multiarch/meson.build=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0|=C2=A0 1 +<br>
=C2=A03 files changed, 62 insertions(+), 2 deletions(-)<br>
=C2=A0create mode 100644 tests/tcg/multiarch/linux/linux-kill-blocked.c<br>
<br>
diff --git a/linux-user/signal.c b/linux-user/signal.c<br>
index 508ebfd071..6fc1a264c8 100644<br>
--- a/linux-user/signal.c<br>
+++ b/linux-user/signal.c<br>
@@ -1072,8 +1072,8 @@ static uintptr_t host_sigbus_handler(CPUState *cpu, s=
iginfo_t *info,<br>
=C2=A0static void host_signal_handler(int host_sig, siginfo_t *info, void *=
puc)<br>
=C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0CPUState *cpu =3D thread_cpu;<br>
-=C2=A0 =C2=A0 CPUArchState *env =3D cpu_env(cpu);<br>
-=C2=A0 =C2=A0 TaskState *ts =3D get_task_state(cpu);<br>
+=C2=A0 =C2=A0 CPUArchState *env;<br>
+=C2=A0 =C2=A0 TaskState *ts;<br>
=C2=A0 =C2=A0 =C2=A0target_siginfo_t tinfo;<br>
=C2=A0 =C2=A0 =C2=A0host_sigcontext *uc =3D puc;<br>
=C2=A0 =C2=A0 =C2=A0struct emulated_sigtable *k;<br>
@@ -1082,6 +1082,19 @@ static void host_signal_handler(int host_sig, siginf=
o_t *info, void *puc)<br>
=C2=A0 =C2=A0 =C2=A0bool sync_sig =3D false;<br>
=C2=A0 =C2=A0 =C2=A0void *sigmask;<br>
<br>
+=C2=A0 =C2=A0 /*<br>
+=C2=A0 =C2=A0 =C2=A0* The host may deliver a signal sent to the process to=
 a QEMU<br>
+=C2=A0 =C2=A0 =C2=A0* helper thread, which has no guest CPU.=C2=A0 Block i=
t there and send<br>
+=C2=A0 =C2=A0 =C2=A0* it again, so that it reaches a guest thread.<br>
+=C2=A0 =C2=A0 =C2=A0*/<br>
+=C2=A0 =C2=A0 if (!cpu &amp;&amp; info-&gt;si_code &lt;=3D 0) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 sigaddset(host_signal_mask(uc), host_sig);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 kill(getpid(), host_sig);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 return;<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 env =3D cpu_env(cpu);<br>
+=C2=A0 =C2=A0 ts =3D get_task_state(cpu);<br>
+<br>
=C2=A0 =C2=A0 =C2=A0if (host_sig =3D=3D host_interrupt_signal) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ts-&gt;signal_pending =3D 1;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cpu_exit(thread_cpu);<br>
diff --git a/tests/tcg/multiarch/linux/linux-kill-blocked.c b/tests/tcg/mul=
tiarch/linux/linux-kill-blocked.c<br>
new file mode 100644<br>
index 0000000000..3cad7ee82f<br>
--- /dev/null<br>
+++ b/tests/tcg/multiarch/linux/linux-kill-blocked.c<br>
@@ -0,0 +1,46 @@<br>
+/*<br>
+ * Test that a blocked SIGILL or SIGFPE sent with kill() stays pending.<br=
>
+ *<br>
+ * QEMU&#39;s helper threads do not block these signals, so the host may<b=
r>
+ * deliver them to a thread that has no guest CPU.<br>
+ *<br>
+ * SPDX-License-Identifier: GPL-2.0-or-later<br>
+ */<br>
+#include &lt;assert.h&gt;<br>
+#include &lt;signal.h&gt;<br>
+#include &lt;stdlib.h&gt;<br>
+#include &lt;sys/wait.h&gt;<br>
+#include &lt;time.h&gt;<br>
+#include &lt;unistd.h&gt;<br>
+<br>
+static void test_signal(int sig)<br>
+{<br>
+=C2=A0 =C2=A0 struct timespec timeout =3D { .tv_sec =3D 5 };<br>
+=C2=A0 =C2=A0 sigset_t set;<br>
+=C2=A0 =C2=A0 int status;<br>
+=C2=A0 =C2=A0 pid_t pid;<br>
+<br>
+=C2=A0 =C2=A0 /* Fork so that each round starts with fresh helper threads.=
 */<br>
+=C2=A0 =C2=A0 pid =3D fork();<br>
+=C2=A0 =C2=A0 assert(pid !=3D -1);<br>
+=C2=A0 =C2=A0 if (pid =3D=3D 0) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 sigemptyset(&amp;set);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 sigaddset(&amp;set, sig);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 assert(sigprocmask(SIG_BLOCK, &amp;set, NULL) =
=3D=3D 0);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 assert(kill(getpid(), sig) =3D=3D 0);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 _exit(sigtimedwait(&amp;set, NULL, &amp;timeou=
t) =3D=3D sig ? 0 : 1);<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 assert(waitpid(pid, &amp;status, 0) =3D=3D pid);<br>
+=C2=A0 =C2=A0 assert(WIFEXITED(status) &amp;&amp; WEXITSTATUS(status) =3D=
=3D 0);<br>
+}<br>
+<br>
+int main(void)<br>
+{<br>
+=C2=A0 =C2=A0 int i;<br>
+<br>
+=C2=A0 =C2=A0 for (i =3D 0; i &lt; 10; i++) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 test_signal(SIGILL);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 test_signal(SIGFPE);<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 return EXIT_SUCCESS;<br>
+}<br>
diff --git a/tests/tcg/multiarch/meson.build b/tests/tcg/multiarch/meson.bu=
ild<br>
index 7818d24041..ffbbd55aa3 100644<br>
--- a/tests/tcg/multiarch/meson.build<br>
+++ b/tests/tcg/multiarch/meson.build<br>
@@ -51,6 +51,7 @@ tests +=3D {<br>
=C2=A0 =C2=A0multiarch/&#39;test-xpage-chain.c&#39;: {&#39;cflags&#39;: [&#=
39;-lpthread&#39;]},<br>
=C2=A0 =C2=A0multiarch/&#39;testthread.c&#39;: {&#39;cflags&#39;: [&#39;-lp=
thread&#39;]},<br>
=C2=A0 =C2=A0multiarch/&#39;threadcount.c&#39;: {&#39;cflags&#39;: [&#39;-l=
pthread&#39;]},<br>
+=C2=A0 multiarch/&#39;linux/linux-kill-blocked.c&#39;: {},<br>
=C2=A0 =C2=A0multiarch/&#39;linux/linux-msgrcv.c&#39;: {},<br>
=C2=A0 =C2=A0multiarch/&#39;vma-pthread.c&#39;: {&#39;cflags&#39;: [&#39;-l=
pthread&#39;]},<br>
=C2=A0}<br><br><div data-smartmail=3D"gmail_signature">TAKANO Mitsuhiro &lt=
;<a href=3D"mailto:takano32@gmail.com" target=3D"_blank">takano32@gmail.com=
</a>&gt;</div></div>

--000000000000925c3e0663500b5a--

