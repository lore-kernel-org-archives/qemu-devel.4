Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 929B4606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 17:04:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZxiCl7QM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgPj7-0003vZ-TL; Wed, 23 Dec 2026 12:02:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xgPii-0003i4-U8
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 12:01:50 -0500
Received: from mail-oa1-x31.google.com ([2001:4860:4864:20::31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xgPic-0002mY-Uj
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 12:01:44 -0500
Received: by mail-oa1-x31.google.com with SMTP id
 586e51a60fabf-5178bed2d64so888505fac.2
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 09:01:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798045298; cv=none;
 d=google.com; s=arc-20260327;
 b=QnZ9xMdpNBpGyHolF/znpLAacljqb5t+n6nG8FD9Leb2SzqEFYNKeVvryzl0hXc3rL
 xzP3b/Ww8j6HZV0916ogsizpKwZ6vgCtiS+o4N+YrVFkmPN/qFFtVjfxKvOmPevvKnz5
 UsDeWN0yvobXUpT9zqWsnthq7ufl7WPj3KZdZkSQCKSe84TXQkTZqHXOO0OkExOgB02b
 r0HwC9OXJi/6kn42oaRQbDZAQQWX4ozMqAxUiV4xoEh0/bc+5LsYIDag0FHA2jKmqOQj
 yNuIq53r1W0Ayda857hsE/7+6D1zwoXeZHL9VjsnfCep9Z+p57+V3TO0Is36kq6PtiCN
 I4Kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=Z3QtsYLnOJsZuGi2LP1FupeCLVy2v8XY22uX61yZxwQ=;
 fh=/lSRyL5j7O2mVhz9wwvRMq4ZREHqRMk9c2qbr85O+TI=;
 b=EWdu/YK3MOu9Ey9t3HQQIMydHEECO+gbmosgiiwrZgbwFI7JHfNgU9RMt/1bFrqmUM
 uL5FZEAerGsUY07bua7sZxpVBUV+sNub72r7ciiYBjlYiLxo/sHvFXpSNLbDK1efw2NH
 6a4Yy/a01/pdnYyvhZe9/VbL87/Fb+3QLDE8GmfAMFDnd/zygYcZaZDo6VdSTmMIyEZH
 pvc5240fjA9z7imvICJrfzvxpSeKtcG2VfZQZ/Nh0yLy5mATHIbp/DXr9ty1wnFaqhwN
 r1TZ4URTv6gBOXZdPMGuZETSZG32VfFI2P33U39/sRDEEMIakHUo+G4VaA3hn+G+e3nR
 k4nA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798045298; x=1798650098; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Z3QtsYLnOJsZuGi2LP1FupeCLVy2v8XY22uX61yZxwQ=;
 b=ZxiCl7QMYpipRKYcess4BQy2iAEHQPpU9ydXhBmhpdR0ZDRfA/eKeEjsSwwJBI/Qjt
 5lMg2TN/EhW6TbTHuRJ77qdQJGz5vWQtZxFBGSCUNoDBVyHlFq/Fq3KpNHcGs3ClDSJA
 CUrkbmaVVonWS12Q4v4rcDNEE4KlIg+yl+7LJXsYUDEAJnXLEoQvU/NMiTCG7iK8YDGT
 nwGQs371ncaPu5Jqz5LOA3gebml7WC9iuCN8g1so+4rNfvydtj/xWAtm93armT4ZN7uX
 o772sXvk+HyVxdsjRke4Hf0d4EVGu6ZLAkNOMlk9EJSWXZx0OI6589cE2oVa53OL68s3
 Y4dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798045298; x=1798650098;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Z3QtsYLnOJsZuGi2LP1FupeCLVy2v8XY22uX61yZxwQ=;
 b=aEvKovI2X3p7uFoWCuvlktthaXZGuRL/SD/xV3PHw6e14UytaUJRrLDMZUs11JM2kp
 SBdxkJ+goa2ymi6B2HbrZgUa/5xv8j9+J2Lpgra4bAEQXajgRFYc4LzcPtte5NP5nDZq
 u9qq1uoKkx19XbzivXjPMfd3nT8J6gZ9AJeIiYwEl64//bf+kLpctFf4tkrzPqdEWvLx
 LgzW7tEbWoVQvxnNiAox/geVBpkpVzDtwOTu6n2p+bd3U3a8xJmkCTQHxFbdFMfpQnNM
 GZn6R3Z4ekKKVRWdvlFpntojpia6DJgxxhMl97zPvMw4ptsLh44VvgXQYbxB0etbGJ7R
 n/vQ==
X-Gm-Message-State: AB4q+uFvUJ835wZk0emyS+4DXe0OCDft7MeMVboLYYpiOdn+jC9cceka
 MnNWxiT0yTZZpm6Q+PvQJZSurySqegBwl9w7z0IF9lieHAkJ+3r0+4PCDZjG29a7+TVe65tZEi4
 6MzSYkMA2ALzOMBltausHyXBnwSzngmNQzNPw
X-Gm-Gg: AZFdTZddM0oFNuv/tcFgbECiiJyMkvy2EcraJW3RPO/+tSbExgeNN0m2T0c9mECGZgS
 GQip2W4U7Q1LziGm7OLJaznhAFIxdgK8AaILrR8uhl0FZIWE9uklT5DXP9ds60ptnbdanev00zd
 Fy0F+FfZ24DW6hKcYTeyI7N75OyuyY9VRu4nLhqe0uKeCFpTPL6qadUec4Vdk44Q2F51wFl21BY
 sUDfgoeharxItAj/aaGqk4HD3Arpt/rGQCLo4uGtkNcvib5MjVqbaZWkvFl+7QQWOJKkTMPhe8y
 1R7jkHTBhuz4/i+O4zJfhczxmkpx6npGV21a5EA8Yccby1lLGmdF8Fz1uRO/aWCoy0VO2JeUa2M
 uT13U3qiv4vcS05BCz0p9bDKEZnrDvKyJ5RELfzDyL9gP3sqJHOm07sIY5ug=
X-Received: by 2002:a05:6808:2388:b0:4c3:d087:4446 with SMTP id
 5614622812f47-5899e1b5726mr4779372b6e.42.1798045297274; Wed, 23 Dec 2026
 09:01:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: TAKANO Mitsuhiro <takano32@gmail.com>
Date: Thu, 24 Dec 2026 02:01:25 +0900
X-Gm-Features: Aa3M54ocgFQfYH__tNqG_Vw7tvMdemvVEfusTwkL6HaW9gvd4ifddWmjycERtwE
Message-ID: <CAG8L8SpdOHa+Uy5yxG572WmsMb8rzO=-ec1z25uNA0khL2fwfg@mail.gmail.com>
Subject: [PATCH 03/12] linux-user/mips: convert SI_TIMER,
 SI_MESGQ and SI_ASYNCIO
To: qemu-devel@nongnu.org
Cc: Helge Deller <deller@gmx.de>, Laurent Vivier <laurent@vivier.eu>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?B?QWxleCBCZW5uw6ll?= <alex.bennee@linaro.org>, 
 Richard Henderson <richard.henderson@linaro.org>,
 Michael Tokarev <mjt@tls.msk.ru>, qemu-stable@nongnu.org
Content-Type: multipart/alternative; boundary="0000000000003bf7040663500bf9"
Received-SPF: pass client-ip=2001:4860:4864:20::31;
 envelope-from=takano32@gmail.com; helo=mail-oa1-x31.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001,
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000003bf7040663500bf9
Content-Type: text/plain; charset="UTF-8"

MIPS numbers these si_codes differently from every other architecture:
SI_ASYNCIO is -2, SI_TIMER -3 and SI_MESGQ -4, where the generic values
are -4, -2 and -3.  QEMU passes si_code through unchanged, so a MIPS
guest sees a POSIX timer signal as SI_ASYNCIO, and glibc's SIGEV_THREAD
helper, which waits for SI_TIMER, never calls the callback.

Give MIPS its own TARGET_SI_* values and convert these three codes by
name when siginfo goes to the guest, to signalfd, and back to the host
in rt_sigqueueinfo.

AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
 linux-user/fd-trans.c         |  2 +-
 linux-user/signal-common.h    |  1 +
 linux-user/signal.c           | 33 ++++++++++++++++++++++++++++++++-
 linux-user/syscall_defs.h     |  8 +++++++-
 tests/tcg/multiarch/signals.c | 35 +++++++++++++++++++++++++++++++++++
 5 files changed, 76 insertions(+), 3 deletions(-)

diff --git a/linux-user/fd-trans.c b/linux-user/fd-trans.c
index 7f55a0690b..bc80ab6d4e 100644
--- a/linux-user/fd-trans.c
+++ b/linux-user/fd-trans.c
@@ -1802,7 +1802,7 @@ host_to_target_signalfd_siginfo(struct
signalfd_siginfo *tinfo,

     tinfo->ssi_signo = tswap32(sig);
     tinfo->ssi_errno = tswap32(tinfo->ssi_errno);
-    tinfo->ssi_code = tswap32(info->ssi_code);
+    tinfo->ssi_code = tswap32(host_to_target_si_code(info->ssi_code));
     tinfo->ssi_pid = tswap32(info->ssi_pid);
     tinfo->ssi_uid = tswap32(info->ssi_uid);
     tinfo->ssi_fd = tswap32(info->ssi_fd);
diff --git a/linux-user/signal-common.h b/linux-user/signal-common.h
index 8a44714251..19aee544d7 100644
--- a/linux-user/signal-common.h
+++ b/linux-user/signal-common.h
@@ -69,6 +69,7 @@ void queue_signal(CPUArchState *env, int sig, int si_type,
 void host_to_target_siginfo(target_siginfo_t *tinfo, const siginfo_t
*info);
 void target_to_host_siginfo(siginfo_t *info, const target_siginfo_t
*tinfo);
 int host_to_target_signal(int sig);
+int host_to_target_si_code(int code);
 long do_sigreturn(CPUArchState *env);
 long do_rt_sigreturn(CPUArchState *env);
 abi_long do_sigaltstack(abi_ulong uss_addr, abi_ulong uoss_addr,
diff --git a/linux-user/signal.c b/linux-user/signal.c
index 247f5fd363..508ebfd071 100644
--- a/linux-user/signal.c
+++ b/linux-user/signal.c
@@ -338,6 +338,35 @@ abi_long target_restore_altstack(target_stack_t *uss,
CPUArchState *env)

 /* siginfo conversion */

+/* MIPS numbers SI_TIMER, SI_MESGQ and SI_ASYNCIO differently. */
+int host_to_target_si_code(int code)
+{
+    switch (code) {
+    case SI_TIMER:
+        return TARGET_SI_TIMER;
+    case SI_MESGQ:
+        return TARGET_SI_MESGQ;
+    case SI_ASYNCIO:
+        return TARGET_SI_ASYNCIO;
+    default:
+        return code;
+    }
+}
+
+static int target_to_host_si_code(int code)
+{
+    switch (code) {
+    case TARGET_SI_TIMER:
+        return SI_TIMER;
+    case TARGET_SI_MESGQ:
+        return SI_MESGQ;
+    case TARGET_SI_ASYNCIO:
+        return SI_ASYNCIO;
+    default:
+        return code;
+    }
+}
+
 static inline void host_to_target_siginfo_noswap(target_siginfo_t *tinfo,
                                                  const siginfo_t *info)
 {
@@ -416,7 +445,8 @@ static inline void
host_to_target_siginfo_noswap(target_siginfo_t *tinfo,
         break;
     }

-    tinfo->si_code = deposit32(si_code, 16, 16, si_type);
+    tinfo->si_code = deposit32(host_to_target_si_code(si_code),
+                               16, 16, si_type);
 }

 static void tswap_siginfo(target_siginfo_t *tinfo,
@@ -500,6 +530,7 @@ void target_to_host_siginfo(siginfo_t *info, const
target_siginfo_t *tinfo)
     info->si_signo = target_to_host_signal(info->si_signo);
     __get_user(info->si_errno, &tinfo->si_errno);
     __get_user(info->si_code, &tinfo->si_code);
+    info->si_code = target_to_host_si_code(info->si_code);
     __get_user(info->si_pid, &tinfo->_sifields._rt._pid);
     __get_user(info->si_uid, &tinfo->_sifields._rt._uid);
     __get_user(sival_ptr, &tinfo->_sifields._rt._sigval.sival_ptr);
diff --git a/linux-user/syscall_defs.h b/linux-user/syscall_defs.h
index f5831a6bad..ad47b9e868 100644
--- a/linux-user/syscall_defs.h
+++ b/linux-user/syscall_defs.h
@@ -631,9 +631,15 @@ typedef struct target_siginfo {
 #define TARGET_SI_USER          0       /* sent by kill, sigsend, raise */
 #define TARGET_SI_KERNEL        0x80    /* sent by the kernel from
somewhere */
 #define TARGET_SI_QUEUE -1              /* sent by sigqueue */
+#if defined(TARGET_MIPS)
+#define TARGET_SI_ASYNCIO       -2      /* sent by AIO completion */
+#define TARGET_SI_TIMER -3              /* sent by timer expiration */
+#define TARGET_SI_MESGQ -4 /* sent by real time mesq state change */
+#else
 #define TARGET_SI_TIMER -2              /* sent by timer expiration */
-#define TARGET_SI_MESGQ -3              /* sent by real time mesq state
change */
+#define TARGET_SI_MESGQ -3 /* sent by real time mesq state change */
 #define TARGET_SI_ASYNCIO       -4      /* sent by AIO completion */
+#endif
 #define TARGET_SI_SIGIO -5              /* sent by queued SIGIO */

 /*
diff --git a/tests/tcg/multiarch/signals.c b/tests/tcg/multiarch/signals.c
index 998c8fdefd..229caa7951 100644
--- a/tests/tcg/multiarch/signals.c
+++ b/tests/tcg/multiarch/signals.c
@@ -16,6 +16,7 @@
 #include <string.h>
 #include <signal.h>
 #include <time.h>
+#include <sys/syscall.h>
 #include <sys/time.h>

 static void error1(const char *filename, int line, const char *fmt, ...)
@@ -100,6 +101,9 @@ static void sig_alarm(int sig, siginfo_t *info, void
*puc)
     if (sig != SIGRTMIN) {
         error("unexpected signal");
     }
+    if (info->si_code != SI_TIMER) {
+        error("unexpected si_code %d", info->si_code);
+    }
     signal_count++;
     __atomic_fetch_add(&total_signal_count, 1, __ATOMIC_SEQ_CST);
 }
@@ -142,8 +146,39 @@ static void test_signals(void)
     chk_error(timer_delete(tid));
 }

+/* Written by the signal handler. */
+static volatile int queued_si_code;
+
+static void sig_queued(int sig, siginfo_t *info, void *puc)
+{
+    queued_si_code = info->si_code;
+}
+
+/* A si_code queued by the guest must come back unchanged. */
+static void test_queued_si_code(void)
+{
+    struct sigaction act;
+    siginfo_t info;
+
+    act.sa_sigaction = sig_queued;
+    sigemptyset(&act.sa_mask);
+    act.sa_flags = SA_SIGINFO;
+    chk_error(sigaction(SIGRTMIN + 1, &act, NULL));
+
+    memset(&info, 0, sizeof(info));
+    info.si_signo = SIGRTMIN + 1;
+    info.si_code = SI_ASYNCIO;
+    info.si_pid = getpid();
+    info.si_uid = getuid();
+    chk_error(syscall(SYS_rt_sigqueueinfo, getpid(), SIGRTMIN + 1, &info));
+    if (queued_si_code != SI_ASYNCIO) {
+        error("unexpected si_code %d", queued_si_code);
+    }
+}
+
 int main(int argc, char **argv)
 {
+    test_queued_si_code();
     test_signals();
     return 0;
 }

TAKANO Mitsuhiro <takano32@gmail.com>

--0000000000003bf7040663500bf9
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">MIPS numbers these si_codes differently from every other =
architecture:<br>
SI_ASYNCIO is -2, SI_TIMER -3 and SI_MESGQ -4, where the generic values<br>
are -4, -2 and -3.=C2=A0 QEMU passes si_code through unchanged, so a MIPS<b=
r>
guest sees a POSIX timer signal as SI_ASYNCIO, and glibc&#39;s SIGEV_THREAD=
<br>
helper, which waits for SI_TIMER, never calls the callback.<br>
<br>
Give MIPS its own TARGET_SI_* values and convert these three codes by<br>
name when siginfo goes to the guest, to signalfd, and back to the host<br>
in rt_sigqueueinfo.<br>
<br>
AI-used-for: code, tests<br>
Signed-off-by: TAKANO Mitsuhiro &lt;<a href=3D"mailto:takano32@gmail.com" t=
arget=3D"_blank" rel=3D"noreferrer">takano32@gmail.com</a>&gt;<br>
---<br>
=C2=A0linux-user/fd-trans.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 2 +-<b=
r>
=C2=A0linux-user/signal-common.h=C2=A0 =C2=A0 |=C2=A0 1 +<br>
=C2=A0linux-user/signal.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| 33 ++++=
++++++++++++++++++++++++++++-<br>
=C2=A0linux-user/syscall_defs.h=C2=A0 =C2=A0 =C2=A0|=C2=A0 8 +++++++-<br>
=C2=A0tests/tcg/multiarch/signals.c | 35 ++++++++++++++++++++++++++++++++++=
+<br>
=C2=A05 files changed, 76 insertions(+), 3 deletions(-)<br>
<br>
diff --git a/linux-user/fd-trans.c b/linux-user/fd-trans.c<br>
index 7f55a0690b..bc80ab6d4e 100644<br>
--- a/linux-user/fd-trans.c<br>
+++ b/linux-user/fd-trans.c<br>
@@ -1802,7 +1802,7 @@ host_to_target_signalfd_siginfo(struct signalfd_sigin=
fo *tinfo,<br>
<br>
=C2=A0 =C2=A0 =C2=A0tinfo-&gt;ssi_signo =3D tswap32(sig);<br>
=C2=A0 =C2=A0 =C2=A0tinfo-&gt;ssi_errno =3D tswap32(tinfo-&gt;ssi_errno);<b=
r>
-=C2=A0 =C2=A0 tinfo-&gt;ssi_code =3D tswap32(info-&gt;ssi_code);<br>
+=C2=A0 =C2=A0 tinfo-&gt;ssi_code =3D tswap32(host_to_target_si_code(info-&=
gt;ssi_code));<br>
=C2=A0 =C2=A0 =C2=A0tinfo-&gt;ssi_pid =3D tswap32(info-&gt;ssi_pid);<br>
=C2=A0 =C2=A0 =C2=A0tinfo-&gt;ssi_uid =3D tswap32(info-&gt;ssi_uid);<br>
=C2=A0 =C2=A0 =C2=A0tinfo-&gt;ssi_fd =3D tswap32(info-&gt;ssi_fd);<br>
diff --git a/linux-user/signal-common.h b/linux-user/signal-common.h<br>
index 8a44714251..19aee544d7 100644<br>
--- a/linux-user/signal-common.h<br>
+++ b/linux-user/signal-common.h<br>
@@ -69,6 +69,7 @@ void queue_signal(CPUArchState *env, int sig, int si_type=
,<br>
=C2=A0void host_to_target_siginfo(target_siginfo_t *tinfo, const siginfo_t =
*info);<br>
=C2=A0void target_to_host_siginfo(siginfo_t *info, const target_siginfo_t *=
tinfo);<br>
=C2=A0int host_to_target_signal(int sig);<br>
+int host_to_target_si_code(int code);<br>
=C2=A0long do_sigreturn(CPUArchState *env);<br>
=C2=A0long do_rt_sigreturn(CPUArchState *env);<br>
=C2=A0abi_long do_sigaltstack(abi_ulong uss_addr, abi_ulong uoss_addr,<br>
diff --git a/linux-user/signal.c b/linux-user/signal.c<br>
index 247f5fd363..508ebfd071 100644<br>
--- a/linux-user/signal.c<br>
+++ b/linux-user/signal.c<br>
@@ -338,6 +338,35 @@ abi_long target_restore_altstack(target_stack_t *uss, =
CPUArchState *env)<br>
<br>
=C2=A0/* siginfo conversion */<br>
<br>
+/* MIPS numbers SI_TIMER, SI_MESGQ and SI_ASYNCIO differently. */<br>
+int host_to_target_si_code(int code)<br>
+{<br>
+=C2=A0 =C2=A0 switch (code) {<br>
+=C2=A0 =C2=A0 case SI_TIMER:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 return TARGET_SI_TIMER;<br>
+=C2=A0 =C2=A0 case SI_MESGQ:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 return TARGET_SI_MESGQ;<br>
+=C2=A0 =C2=A0 case SI_ASYNCIO:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 return TARGET_SI_ASYNCIO;<br>
+=C2=A0 =C2=A0 default:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 return code;<br>
+=C2=A0 =C2=A0 }<br>
+}<br>
+<br>
+static int target_to_host_si_code(int code)<br>
+{<br>
+=C2=A0 =C2=A0 switch (code) {<br>
+=C2=A0 =C2=A0 case TARGET_SI_TIMER:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 return SI_TIMER;<br>
+=C2=A0 =C2=A0 case TARGET_SI_MESGQ:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 return SI_MESGQ;<br>
+=C2=A0 =C2=A0 case TARGET_SI_ASYNCIO:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 return SI_ASYNCIO;<br>
+=C2=A0 =C2=A0 default:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 return code;<br>
+=C2=A0 =C2=A0 }<br>
+}<br>
+<br>
=C2=A0static inline void host_to_target_siginfo_noswap(target_siginfo_t *ti=
nfo,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 const siginfo_t *info)<br>
=C2=A0{<br>
@@ -416,7 +445,8 @@ static inline void host_to_target_siginfo_noswap(target=
_siginfo_t *tinfo,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
=C2=A0 =C2=A0 =C2=A0}<br>
<br>
-=C2=A0 =C2=A0 tinfo-&gt;si_code =3D deposit32(si_code, 16, 16, si_type);<b=
r>
+=C2=A0 =C2=A0 tinfo-&gt;si_code =3D deposit32(host_to_target_si_code(si_co=
de),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A016, 16, si_type);<br>
=C2=A0}<br>
<br>
=C2=A0static void tswap_siginfo(target_siginfo_t *tinfo,<br>
@@ -500,6 +530,7 @@ void target_to_host_siginfo(siginfo_t *info, const targ=
et_siginfo_t *tinfo)<br>
=C2=A0 =C2=A0 =C2=A0info-&gt;si_signo =3D target_to_host_signal(info-&gt;si=
_signo);<br>
=C2=A0 =C2=A0 =C2=A0__get_user(info-&gt;si_errno, &amp;tinfo-&gt;si_errno);=
<br>
=C2=A0 =C2=A0 =C2=A0__get_user(info-&gt;si_code, &amp;tinfo-&gt;si_code);<b=
r>
+=C2=A0 =C2=A0 info-&gt;si_code =3D target_to_host_si_code(info-&gt;si_code=
);<br>
=C2=A0 =C2=A0 =C2=A0__get_user(info-&gt;si_pid, &amp;tinfo-&gt;_sifields._r=
t._pid);<br>
=C2=A0 =C2=A0 =C2=A0__get_user(info-&gt;si_uid, &amp;tinfo-&gt;_sifields._r=
t._uid);<br>
=C2=A0 =C2=A0 =C2=A0__get_user(sival_ptr, &amp;tinfo-&gt;_sifields._rt._sig=
val.sival_ptr);<br>
diff --git a/linux-user/syscall_defs.h b/linux-user/syscall_defs.h<br>
index f5831a6bad..ad47b9e868 100644<br>
--- a/linux-user/syscall_defs.h<br>
+++ b/linux-user/syscall_defs.h<br>
@@ -631,9 +631,15 @@ typedef struct target_siginfo {<br>
=C2=A0#define TARGET_SI_USER=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 0=C2=A0 =C2=
=A0 =C2=A0 =C2=A0/* sent by kill, sigsend, raise */<br>
=C2=A0#define TARGET_SI_KERNEL=C2=A0 =C2=A0 =C2=A0 =C2=A0 0x80=C2=A0 =C2=A0=
 /* sent by the kernel from somewhere */<br>
=C2=A0#define TARGET_SI_QUEUE -1=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 /* sent by sigqueue */<br>
+#if defined(TARGET_MIPS)<br>
+#define TARGET_SI_ASYNCIO=C2=A0 =C2=A0 =C2=A0 =C2=A0-2=C2=A0 =C2=A0 =C2=A0=
 /* sent by AIO completion */<br>
+#define TARGET_SI_TIMER -3=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 /* sent by timer expiration */<br>
+#define TARGET_SI_MESGQ -4 /* sent by real time mesq state change */<br>
+#else<br>
=C2=A0#define TARGET_SI_TIMER -2=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 /* sent by timer expiration */<br>
-#define TARGET_SI_MESGQ -3=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 /* sent by real time mesq state change */<br>
+#define TARGET_SI_MESGQ -3 /* sent by real time mesq state change */<br>
=C2=A0#define TARGET_SI_ASYNCIO=C2=A0 =C2=A0 =C2=A0 =C2=A0-4=C2=A0 =C2=A0 =
=C2=A0 /* sent by AIO completion */<br>
+#endif<br>
=C2=A0#define TARGET_SI_SIGIO -5=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 /* sent by queued SIGIO */<br>
<br>
=C2=A0/*<br>
diff --git a/tests/tcg/multiarch/signals.c b/tests/tcg/multiarch/signals.c<=
br>
index 998c8fdefd..229caa7951 100644<br>
--- a/tests/tcg/multiarch/signals.c<br>
+++ b/tests/tcg/multiarch/signals.c<br>
@@ -16,6 +16,7 @@<br>
=C2=A0#include &lt;string.h&gt;<br>
=C2=A0#include &lt;signal.h&gt;<br>
=C2=A0#include &lt;time.h&gt;<br>
+#include &lt;sys/syscall.h&gt;<br>
=C2=A0#include &lt;sys/time.h&gt;<br>
<br>
=C2=A0static void error1(const char *filename, int line, const char *fmt, .=
..)<br>
@@ -100,6 +101,9 @@ static void sig_alarm(int sig, siginfo_t *info, void *p=
uc)<br>
=C2=A0 =C2=A0 =C2=A0if (sig !=3D SIGRTMIN) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0error(&quot;unexpected signal&quot;);<br>
=C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 if (info-&gt;si_code !=3D SI_TIMER) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 error(&quot;unexpected si_code %d&quot;, info-=
&gt;si_code);<br>
+=C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0signal_count++;<br>
=C2=A0 =C2=A0 =C2=A0__atomic_fetch_add(&amp;total_signal_count, 1, __ATOMIC=
_SEQ_CST);<br>
=C2=A0}<br>
@@ -142,8 +146,39 @@ static void test_signals(void)<br>
=C2=A0 =C2=A0 =C2=A0chk_error(timer_delete(tid));<br>
=C2=A0}<br>
<br>
+/* Written by the signal handler. */<br>
+static volatile int queued_si_code;<br>
+<br>
+static void sig_queued(int sig, siginfo_t *info, void *puc)<br>
+{<br>
+=C2=A0 =C2=A0 queued_si_code =3D info-&gt;si_code;<br>
+}<br>
+<br>
+/* A si_code queued by the guest must come back unchanged. */<br>
+static void test_queued_si_code(void)<br>
+{<br>
+=C2=A0 =C2=A0 struct sigaction act;<br>
+=C2=A0 =C2=A0 siginfo_t info;<br>
+<br>
+=C2=A0 =C2=A0 act.sa_sigaction =3D sig_queued;<br>
+=C2=A0 =C2=A0 sigemptyset(&amp;act.sa_mask);<br>
+=C2=A0 =C2=A0 act.sa_flags =3D SA_SIGINFO;<br>
+=C2=A0 =C2=A0 chk_error(sigaction(SIGRTMIN + 1, &amp;act, NULL));<br>
+<br>
+=C2=A0 =C2=A0 memset(&amp;info, 0, sizeof(info));<br>
+=C2=A0 =C2=A0 info.si_signo =3D SIGRTMIN + 1;<br>
+=C2=A0 =C2=A0 info.si_code =3D SI_ASYNCIO;<br>
+=C2=A0 =C2=A0 info.si_pid =3D getpid();<br>
+=C2=A0 =C2=A0 info.si_uid =3D getuid();<br>
+=C2=A0 =C2=A0 chk_error(syscall(SYS_rt_sigqueueinfo, getpid(), SIGRTMIN + =
1, &amp;info));<br>
+=C2=A0 =C2=A0 if (queued_si_code !=3D SI_ASYNCIO) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 error(&quot;unexpected si_code %d&quot;, queue=
d_si_code);<br>
+=C2=A0 =C2=A0 }<br>
+}<br>
+<br>
=C2=A0int main(int argc, char **argv)<br>
=C2=A0{<br>
+=C2=A0 =C2=A0 test_queued_si_code();<br>
=C2=A0 =C2=A0 =C2=A0test_signals();<br>
=C2=A0 =C2=A0 =C2=A0return 0;<br>
=C2=A0}<br><br><div data-smartmail=3D"gmail_signature">TAKANO Mitsuhiro &lt=
;<a href=3D"mailto:takano32@gmail.com" target=3D"_blank">takano32@gmail.com=
</a>&gt;</div></div>

--0000000000003bf7040663500bf9--

