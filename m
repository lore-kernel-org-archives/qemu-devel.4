Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EACFE606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 17:08:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W0g4n/R8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgPmc-0007OO-Di; Wed, 23 Dec 2026 12:05:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xgPjB-0003wm-1g
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 12:02:13 -0500
Received: from mail-ot1-x333.google.com ([2607:f8b0:4864:20::333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xgPj8-0006Rq-KA
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 12:02:12 -0500
Received: by mail-ot1-x333.google.com with SMTP id
 46e09a7af769-866259bd6eeso1398476a34.0
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 09:02:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798045329; cv=none;
 d=google.com; s=arc-20260327;
 b=XaPRV/HnsePOuoNKxw85qu7mVYASPbOBDc8aG6EMlLeDPvEsMSdxH1eNtuCuE2YSeh
 vHdgTUC+RP4G5sM5mOzNVM2Ez6hhPewgijTTwX8e6+ih39SXF5atqmwXwpeHTi610hGs
 D8LHUH+H3kgm3ZiIMn3gks8iZHDbcC00RAwT5eWTGdjXhRF2X6ilTqZLOo9bY3HywVxF
 lLxFFYCEg79jRFJH8XvFg3Yor1x5qsEjZijWHatQWNF/jqgyskbhXLGYZxG9wwZjWq2F
 nLeO2o6OfLlzXfaoViY9HeSd7+2Z1hMTQLTz/uW3YcCWFMfWCYmCkym6lYMQQ+nmbYHg
 G3DQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=PFSvoaTtHr2Giqxt/7WTf+z+0q+u7INwRaSf3fyj7zM=;
 fh=/lSRyL5j7O2mVhz9wwvRMq4ZREHqRMk9c2qbr85O+TI=;
 b=dwU6yi+HgaNRTfPlv+VSvU66g2CpmIIATlvezFd3AHKnO1LoDgjNyelhrX5xc6L500
 n9ZXtgUfbhmhw4s41QzyY/OxVHjpI3+Frzi94Fynfc5+ixzurbwpNOMltzcRG5rsqGCM
 JKTYbtr6zfywNf2rrtOgff6vc67cbCf/R8QKPFx4dkGXq+to56U1hAWrigZxyrwjd9/I
 tsKCwgzJBZCbr8xbSDIqOy8KWzAO8qiGNjTlS2nOS8ilhD73VmTvpB0wkxSwgQyxh1f5
 5k0a3DJt/H3MOnavB3EQPvCVJnqmMCM9X4YTxzvGHfLiYLuXlb+B9MFEJBSW1uw73Uup
 /lwQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798045329; x=1798650129; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=PFSvoaTtHr2Giqxt/7WTf+z+0q+u7INwRaSf3fyj7zM=;
 b=W0g4n/R803luaCfzqEykb+ps0cTUCRtDeS6FW1laBgp+rHxQVRDIIpATBNpughgRmk
 hhK49Cf27g7GzLLafyfUxUVHXuEWYd/Y1uAWBC4sDatGJjcO4dEyHT0hBcP39+orG0tn
 L36AjhHMPYzdOHKh2wnjp0OYuVUR7FTMVmHHi8kErjNfQ7SmEoVqpDwaLdVPucxEeoZc
 0S+01sCcic5gz4IFD8GLxHfaH/eWaWFC8JWPVdw2DyWcZ9NXpX2KdgjlHVy9jkDs350q
 yevnoQWJKg35vm7vp22C4p94JCpR1/Y8+KrFaRnaVKoTwvT1i81q0nFf2gSWEJ7E1aMy
 V6Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798045329; x=1798650129;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=PFSvoaTtHr2Giqxt/7WTf+z+0q+u7INwRaSf3fyj7zM=;
 b=OfDIodZYqpAv2vS+iJjQhlNPi4xBhjVTBcx5ry7nUmMB7QSeD/QjMIDTd4Ofg9UDdR
 r/B90y2pM5wwC/coHk8BotzmwaQQS35NdC1RPKSN0MIQGhU9fd1JW2tV7qncVpa3FwLe
 AvaAxK3rI3J8qQJEDjzQMgPrMT+HtC5U4VS6+ynIb4BHjIfojmPNzeN+6Hx15eugGJET
 HRiqUIhUTSHePd2A5f1lTsu2Hfc7R8BB5DjtEx6ExfxAjGerbNo61SdJ0uJ/Z+WBIFq3
 +uQw99QvMZIA+ibh/QRUQNRcI4nxsdPAkwByJPZPANUg2+JPLnjnJA229N8dbMIIEbGG
 dbBA==
X-Gm-Message-State: AB4q+uFF8hYq2/yWQypyA0xVva5y//s0ameDLm8uaVUe8eW659Z2nYx1
 0U7zMLlO4WfQhKERHikLQq3m1D+2ZijJass9N+lvRmm2gbLv+vIP4iWTrZLV2GN9IIL9oazRLnU
 dUwThX8+usnyY/GcB3PqLBN5mOyRf/GA+1BQr
X-Gm-Gg: AZFdTZeVZOHBGPoHWMf41FwtfuhrBPQbySdUe9Kzi+60gQBbA4JZgTT75jQ+pdgmwDj
 sIuScy3S6qqEZ/4cInsEcwvQBIdnBjf6hIZeT7rrcekOa+8MAPcAFT5yPDJCEKULqIJESyYeGKG
 Aqey3utoxutlsK4JXZVtFxUD8ltOU5q2YKj450EU5mWhLAeybdwBgPqW6yuwjwG/9lOofAj73C/
 NkZiPKHX+26NKiiZmtYtfEC6lCEjk2ePoBojO95e63AQ/NAK68Ov5rNz/b+KVMpb+SGdmDi+EEr
 qO3gEEYQw7U55CnvEIsDOuw3VJO5CqYjG6HmiVfpEzDdjjCtVHsOgKT124o2w+yioAhy5kVVz9+
 JTDm0txcBEZGUczCqgGeVxY4EdcSOzVxakXuU/6ABge22sexaamoh8YAsbp4=
X-Received: by 2002:a05:6808:4f23:b0:57f:5bae:3ca0 with SMTP id
 5614622812f47-589a2a29c4fmr4519773b6e.21.1798045329144; Wed, 23 Dec 2026
 09:02:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: TAKANO Mitsuhiro <takano32@gmail.com>
Date: Thu, 24 Dec 2026 02:01:57 +0900
X-Gm-Features: Aa3M54pnzc3XQY3dOsbhMV6jekd4S_SiGRPOgaTi6E3e7CGvrY0APvoYXZdFliM
Message-ID: <CAG8L8SpcaXjtOiJc=k7vfgwmz791zW+w=D0JhkSTE3ArfnWEMQ@mail.gmail.com>
Subject: [PATCH 10/12] linux-user: allocate the pollfd array of poll/ppoll on
 the heap
To: qemu-devel@nongnu.org
Cc: Helge Deller <deller@gmx.de>, Laurent Vivier <laurent@vivier.eu>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?B?QWxleCBCZW5uw6ll?= <alex.bennee@linaro.org>, 
 Richard Henderson <richard.henderson@linaro.org>,
 Michael Tokarev <mjt@tls.msk.ru>, qemu-stable@nongnu.org
Content-Type: multipart/alternative; boundary="00000000000022411a0663500d2d"
Received-SPF: pass client-ip=2607:f8b0:4864:20::333;
 envelope-from=takano32@gmail.com; helo=mail-ot1-x333.google.com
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

--00000000000022411a0663500d2d
Content-Type: text/plain; charset="UTF-8"

do_ppoll() allocates nfds struct pollfd on the stack, so a large nfds
crashes QEMU instead of returning EINVAL from the host poll() when it
is above RLIMIT_NOFILE.  Allocate the array with g_try_new() instead,
and fail with ENOMEM if that fails.

Michael Tokarev posted a broader rewrite of do_ppoll() that also
removes this alloca() in 2023; it was not merged.

Cc: Michael Tokarev <mjt@tls.msk.ru>
AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
 linux-user/syscall.c                      |  9 ++++++---
 tests/tcg/multiarch/linux/linux-big-len.c | 17 +++++++++++++++++
 2 files changed, 23 insertions(+), 3 deletions(-)

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index 9f3f89897f..5542c40bc0 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -1546,11 +1546,10 @@ static abi_long do_ppoll(abi_long arg1, abi_long
arg2, abi_long arg3,
 {
     struct target_pollfd *target_pfd;
     unsigned int nfds = arg2;
-    struct pollfd *pfd;
+    g_autofree struct pollfd *pfd = NULL;
     unsigned int i;
     abi_long ret;

-    pfd = NULL;
     target_pfd = NULL;
     if (nfds) {
         if (nfds > (INT_MAX / sizeof(struct target_pollfd))) {
@@ -1562,7 +1561,11 @@ static abi_long do_ppoll(abi_long arg1, abi_long
arg2, abi_long arg3,
             return -TARGET_EFAULT;
         }

-        pfd = alloca(sizeof(struct pollfd) * nfds);
+        pfd = g_try_new(struct pollfd, nfds);
+        if (!pfd) {
+            unlock_user(target_pfd, arg1, 0);
+            return -TARGET_ENOMEM;
+        }
         for (i = 0; i < nfds; i++) {
             pfd[i].fd = tswap32(target_pfd[i].fd);
             pfd[i].events = tswap16(target_pfd[i].events);
diff --git a/tests/tcg/multiarch/linux/linux-big-len.c
b/tests/tcg/multiarch/linux/linux-big-len.c
index b8f6190b3b..c44c7442d9 100644
--- a/tests/tcg/multiarch/linux/linux-big-len.c
+++ b/tests/tcg/multiarch/linux/linux-big-len.c
@@ -7,9 +7,11 @@
 #define _GNU_SOURCE
 #include <assert.h>
 #include <errno.h>
+#include <poll.h>
 #include <sched.h>
 #include <stdlib.h>
 #include <sys/mman.h>
+#include <sys/resource.h>
 #include <sys/socket.h>
 #include <unistd.h>

@@ -40,6 +42,20 @@ static void test_affinity_len(void *buf)
     assert(sched_setaffinity(0, BIG_LEN, buf) == 0);
 }

+static void test_poll_nfds(void *buf)
+{
+    struct rlimit rl;
+
+    /* The kernel rejects more fds than RLIMIT_NOFILE. */
+    assert(getrlimit(RLIMIT_NOFILE, &rl) == 0);
+    if (rl.rlim_cur > 1024) {
+        rl.rlim_cur = 1024;
+        assert(setrlimit(RLIMIT_NOFILE, &rl) == 0);
+    }
+    assert(poll(buf, BIG_LEN / sizeof(struct pollfd), 0) == -1);
+    assert(errno == EINVAL);
+}
+
 int main(void)
 {
     void *buf;
@@ -49,5 +65,6 @@ int main(void)
     assert(buf != MAP_FAILED);
     test_sockaddr_len(buf);
     test_affinity_len(buf);
+    test_poll_nfds(buf);
     return EXIT_SUCCESS;
 }

TAKANO Mitsuhiro <takano32@gmail.com>

--00000000000022411a0663500d2d
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">do_ppoll() allocates nfds struct pollfd on the stack, so =
a large nfds<br>
crashes QEMU instead of returning EINVAL from the host poll() when it<br>
is above RLIMIT_NOFILE.=C2=A0 Allocate the array with g_try_new() instead,<=
br>
and fail with ENOMEM if that fails.<br>
<br>
Michael Tokarev posted a broader rewrite of do_ppoll() that also<br>
removes this alloca() in 2023; it was not merged.<br>
<br>
Cc: Michael Tokarev &lt;<a href=3D"mailto:mjt@tls.msk.ru" target=3D"_blank"=
 rel=3D"noreferrer">mjt@tls.msk.ru</a>&gt;<br>
AI-used-for: code, tests<br>
Signed-off-by: TAKANO Mitsuhiro &lt;<a href=3D"mailto:takano32@gmail.com" t=
arget=3D"_blank" rel=3D"noreferrer">takano32@gmail.com</a>&gt;<br>
---<br>
=C2=A0linux-user/syscall.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 9 ++++++---<br>
=C2=A0tests/tcg/multiarch/linux/linux-big-len.c | 17 +++++++++++++++++<br>
=C2=A02 files changed, 23 insertions(+), 3 deletions(-)<br>
<br>
diff --git a/linux-user/syscall.c b/linux-user/syscall.c<br>
index 9f3f89897f..5542c40bc0 100644<br>
--- a/linux-user/syscall.c<br>
+++ b/linux-user/syscall.c<br>
@@ -1546,11 +1546,10 @@ static abi_long do_ppoll(abi_long arg1, abi_long ar=
g2, abi_long arg3,<br>
=C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0struct target_pollfd *target_pfd;<br>
=C2=A0 =C2=A0 =C2=A0unsigned int nfds =3D arg2;<br>
-=C2=A0 =C2=A0 struct pollfd *pfd;<br>
+=C2=A0 =C2=A0 g_autofree struct pollfd *pfd =3D NULL;<br>
=C2=A0 =C2=A0 =C2=A0unsigned int i;<br>
=C2=A0 =C2=A0 =C2=A0abi_long ret;<br>
<br>
-=C2=A0 =C2=A0 pfd =3D NULL;<br>
=C2=A0 =C2=A0 =C2=A0target_pfd =3D NULL;<br>
=C2=A0 =C2=A0 =C2=A0if (nfds) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (nfds &gt; (INT_MAX / sizeof(struct ta=
rget_pollfd))) {<br>
@@ -1562,7 +1561,11 @@ static abi_long do_ppoll(abi_long arg1, abi_long arg=
2, abi_long arg3,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return -TARGET_EFAULT;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 pfd =3D alloca(sizeof(struct pollfd) * nfds);<=
br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 pfd =3D g_try_new(struct pollfd, nfds);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!pfd) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 unlock_user(target_pfd, arg1, 0)=
;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return -TARGET_ENOMEM;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0for (i =3D 0; i &lt; nfds; i++) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0pfd[i].fd =3D tswap32(targe=
t_pfd[i].fd);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0pfd[i].events =3D tswap16(t=
arget_pfd[i].events);<br>
diff --git a/tests/tcg/multiarch/linux/linux-big-len.c b/tests/tcg/multiarc=
h/linux/linux-big-len.c<br>
index b8f6190b3b..c44c7442d9 100644<br>
--- a/tests/tcg/multiarch/linux/linux-big-len.c<br>
+++ b/tests/tcg/multiarch/linux/linux-big-len.c<br>
@@ -7,9 +7,11 @@<br>
=C2=A0#define _GNU_SOURCE<br>
=C2=A0#include &lt;assert.h&gt;<br>
=C2=A0#include &lt;errno.h&gt;<br>
+#include &lt;poll.h&gt;<br>
=C2=A0#include &lt;sched.h&gt;<br>
=C2=A0#include &lt;stdlib.h&gt;<br>
=C2=A0#include &lt;sys/mman.h&gt;<br>
+#include &lt;sys/resource.h&gt;<br>
=C2=A0#include &lt;sys/socket.h&gt;<br>
=C2=A0#include &lt;unistd.h&gt;<br>
<br>
@@ -40,6 +42,20 @@ static void test_affinity_len(void *buf)<br>
=C2=A0 =C2=A0 =C2=A0assert(sched_setaffinity(0, BIG_LEN, buf) =3D=3D 0);<br=
>
=C2=A0}<br>
<br>
+static void test_poll_nfds(void *buf)<br>
+{<br>
+=C2=A0 =C2=A0 struct rlimit rl;<br>
+<br>
+=C2=A0 =C2=A0 /* The kernel rejects more fds than RLIMIT_NOFILE. */<br>
+=C2=A0 =C2=A0 assert(getrlimit(RLIMIT_NOFILE, &amp;rl) =3D=3D 0);<br>
+=C2=A0 =C2=A0 if (rl.rlim_cur &gt; 1024) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 rl.rlim_cur =3D 1024;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 assert(setrlimit(RLIMIT_NOFILE, &amp;rl) =3D=
=3D 0);<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 assert(poll(buf, BIG_LEN / sizeof(struct pollfd), 0) =3D=3D =
-1);<br>
+=C2=A0 =C2=A0 assert(errno =3D=3D EINVAL);<br>
+}<br>
+<br>
=C2=A0int main(void)<br>
=C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0void *buf;<br>
@@ -49,5 +65,6 @@ int main(void)<br>
=C2=A0 =C2=A0 =C2=A0assert(buf !=3D MAP_FAILED);<br>
=C2=A0 =C2=A0 =C2=A0test_sockaddr_len(buf);<br>
=C2=A0 =C2=A0 =C2=A0test_affinity_len(buf);<br>
+=C2=A0 =C2=A0 test_poll_nfds(buf);<br>
=C2=A0 =C2=A0 =C2=A0return EXIT_SUCCESS;<br>
=C2=A0}<br><br><div data-smartmail=3D"gmail_signature">TAKANO Mitsuhiro &lt=
;<a href=3D"mailto:takano32@gmail.com" target=3D"_blank">takano32@gmail.com=
</a>&gt;</div></div>

--00000000000022411a0663500d2d--

