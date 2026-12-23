Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B623606A333
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 17:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b0M1Ek/8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgPj8-0003vj-9Q; Wed, 23 Dec 2026 12:02:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xgPii-0003i3-Km
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 12:01:50 -0500
Received: from mail-oi1-x232.google.com ([2607:f8b0:4864:20::232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xgPib-0001cu-BT
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 12:01:40 -0500
Received: by mail-oi1-x232.google.com with SMTP id
 5614622812f47-5876ee16bb9so1121289b6e.3
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 09:01:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798045289; cv=none;
 d=google.com; s=arc-20260327;
 b=BVpUpwNfs+DaizEi7uEchTP5UpnqkJG0PaDZH56GOWknPBw0hqskEEF3OTKi6erODM
 8PegD9sUDtl52etK2enK10NleDV6IlEaDzl13ft844Kwg6RkNb6b1+cqpRGbZrOj9Rjg
 xurKO16XE/FFFfbXTFiTkkq9UJJSASaQ04tG02UyC4k0LFRNiIii1HYApbliluo6+PuB
 vWpX3ZEf79wt+LEa1bCFVxRxMNLvdIKGek2jOOFamjvvycMDZpdDqj592zZJNK5dmlg4
 EhV93G5Dbj9rfIvHyr63UrR4VeVoDZ2Iq6tG1a1ep3cnjShaRmr235D9eRakuu+xSf0v
 jWCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=R76rX1/409ttPkACSU5TWqleGeJn884LdiJq/TjDEA0=;
 fh=/lSRyL5j7O2mVhz9wwvRMq4ZREHqRMk9c2qbr85O+TI=;
 b=gSLdvebfw4i/k918IqqnPYd4wVBEDfpV4W/ESZnzYaAfAVR7udaPucDP0DWQ5IDfbp
 ccTE0jS5HXQBIWALx/Mz6hB5c0J6O+9Pd5HPO2WLF5GauD/lRn3H7AaosiFW4xqBja9a
 gHY7HKlRyECCeeegPG7Nd024/Q2B7aGd1+k0JYbaFjSEsEcLFVHeredlPmI1Xa5UBIbo
 4B+W0xkQWpBLpbjyXaC5V9DGgRU9W1uY5XSUr4wkcNaB2vbGwF7APOgy0tWhQ+2COXir
 RAqqo06OkucMJb9XxhXaqs97fDX2fQy7NMWPpVgPWbwmVf21gKQyX9qCv8M0Wk66lBTR
 p8Fg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798045289; x=1798650089; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=R76rX1/409ttPkACSU5TWqleGeJn884LdiJq/TjDEA0=;
 b=b0M1Ek/8tz7qCSuUqx7ZVvWmXXpifDRdBU89i2T54lDb4GnwA1vgsbw4d2QAtYyyZq
 Ea6xtCXWCvnTK+xwg+URMJqWiuQ4hUTbN6VMu/CWCu63uSK9bj39nrsg500tml7WkgR3
 spgTmF51apWJ0WYzmMa7uTruVP0FJ5NI7JRWGwidunPwVlB19MmpnxikoH4nUQUEa6c5
 gQKea7B4Y4NP+vZj5w090duKkh6+OeXGPH1C6Pa/O4QUqCy4MKTo5Yr/3OWsvS0qllBQ
 k+FxfSmocRcKlvRe0MpTQtk8aScry3M11nvunpN3VBrWsnlfDxNRnQKuQQKr7nxcKKER
 5RiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798045289; x=1798650089;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=R76rX1/409ttPkACSU5TWqleGeJn884LdiJq/TjDEA0=;
 b=oVPaokcygV+nfzU+LotVLpBBNEQqqDi1sfpx8WxPcK3SYEf2Alp1uV+QP3xWk0xLph
 vu0HcbL+JsJTAlW+ujopaAAMjqWyqlC+dfWRMJdjIieCc/GQwUamq5pYZSTSWLYfjh+l
 D8+Z9+1kANc6tv7nsqOqKPxVv2lyJy5mWHNHDlAGhIOqp08Uaobwhi54+B+Dc2LU1D3L
 0KEE2OQVTjHHbljib9zzx874/tWvY8TRCS4s4DoLcbZiB/1abzvSE5OITzxpqRQS9ziC
 W/HK8gBGAP5T5rfopyJ/asIHx53vpVMsdBvFcFljx5ke7cL1exXA7S2AiEMO0QJzm2Wv
 7v+g==
X-Gm-Message-State: AB4q+uFB3Kf6hEDlXszCHP9lPo54/I775gbeN+tL7JwfdfstQgCYv8o9
 8fK9nS4j4OFN6SIKDWFPkF3BruKEynFAAKkRU+ONvBaOFRIxlFwOullpriTpv/b2NR3QBqy4G6l
 +y9oWThYNbDj+I1rve8ud36Y5peWtV0IVLP7k
X-Gm-Gg: AZFdTZeogpgpkMxKVTgEPWCOAN/tw4leuCf8euBjcp0JAzynwaGHOXwTr2TOZoz3c+7
 MZXxO7cgj+NeQnGxGpMGvpTCey35kowzZ4QZ0+BD68e8u8n2MW48BTfZCMa+kl0/0N+K76BILTd
 gzlZmZADRlIELgC69k/3wSi6eZ7jIYU+EyRe92vaindN+JWhxP7AkMK9X8FOkgczZ1tD8fHoW6i
 mPKT+Mu3texbxb5Skag7YzBr5yWWTSoLgQX2URyBggu/gb5Hs0JV+ngtSzDvZ4ZGfdqBpTBx9FY
 6/0k1VZfzmn5wzcLEcETx6/zztFITNAHzAi7B9hfSLuY2ajEDjv34WjCcQkvegiqYgXhQPb7GAY
 L0NGyyBqu0E/lG+7NZe3Dl/lVUt2j1u6zgwfUmkg3jOkAoNe9GxkYWL5mKOM=
X-Received: by 2002:a05:6808:3082:b0:572:e0b1:18f4 with SMTP id
 5614622812f47-589a3ea362emr5985507b6e.20.1798045289085; Wed, 23 Dec 2026
 09:01:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: TAKANO Mitsuhiro <takano32@gmail.com>
Date: Thu, 24 Dec 2026 02:01:16 +0900
X-Gm-Features: Aa3M54pDVbnUKbWKGp9s12XVfNjnAQZBNotDmJDjv_pMTf8WoR3kSM04269uWag
Message-ID: <CAG8L8SrSAJp7PmWb590Or=f7x2G1h-A5Xq0+B55DUq3tbZ5VcA@mail.gmail.com>
Subject: [PATCH 01/12] linux-user: convert ipc_perm mode and __seq by their
 size
To: qemu-devel@nongnu.org
Cc: Helge Deller <deller@gmx.de>, Laurent Vivier <laurent@vivier.eu>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?B?QWxleCBCZW5uw6ll?= <alex.bennee@linaro.org>, 
 Richard Henderson <richard.henderson@linaro.org>,
 Michael Tokarev <mjt@tls.msk.ru>, qemu-stable@nongnu.org
Content-Type: multipart/alternative; boundary="000000000000bf00980663500a61"
Received-SPF: pass client-ip=2607:f8b0:4864:20::232;
 envelope-from=takano32@gmail.com; helo=mail-oi1-x232.google.com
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

--000000000000bf00980663500a61
Content-Type: text/plain; charset="UTF-8"

target_to_host_ipc_perm() and host_to_target_ipc_perm() choose the
width of mode and __seq with lists of targets.  s390x is not in the
list for mode, although its target_ipc_perm has a 32-bit mode, so the
field is swapped as 16 bits: IPC_STAT shows 0600 as 0x01800000, with
no permission bits, and IPC_SET stores 0, after which even the owner
gets EACCES.  xtensa has the same mismatch for both mode and __seq;
big-endian xtensa breaks the same way, and little-endian xtensa leaves
the upper half of the guest's field untouched.

Use __get_user() and __put_user(), which take the width from the
field, so that each target_structs.h decides it.  Only s390x and
xtensa change; every other target keeps the width the lists chose.

Fixes: 55a2b1631fb3 ("linux-user: create target_structs header to place
ipc_perm and shmid_ds")
Fixes: a3da8be5126b ("target/xtensa: linux-user: fix sysv IPC structures")
AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
 linux-user/syscall.c            | 24 ++---------
 tests/tcg/s390x/ipc-perm-mode.c | 76 +++++++++++++++++++++++++++++++++
 tests/tcg/s390x/meson.build     |  1 +
 3 files changed, 81 insertions(+), 20 deletions(-)
 create mode 100644 tests/tcg/s390x/ipc-perm-mode.c

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index 2308163d78..ba93f28c5f 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -3883,16 +3883,8 @@ static inline abi_long
target_to_host_ipc_perm(struct ipc_perm *host_ip,
     host_ip->gid = tswap32(target_ip->gid);
     host_ip->cuid = tswap32(target_ip->cuid);
     host_ip->cgid = tswap32(target_ip->cgid);
-#if defined(TARGET_ALPHA) || defined(TARGET_MIPS) || defined(TARGET_PPC)
-    host_ip->mode = tswap32(target_ip->mode);
-#else
-    host_ip->mode = tswap16(target_ip->mode);
-#endif
-#if defined(TARGET_PPC)
-    host_ip->__seq = tswap32(target_ip->__seq);
-#else
-    host_ip->__seq = tswap16(target_ip->__seq);
-#endif
+    __get_user(host_ip->mode, &target_ip->mode);
+    __get_user(host_ip->__seq, &target_ip->__seq);
     unlock_user_struct(target_sd, target_addr, 0);
     return 0;
 }
@@ -3911,16 +3903,8 @@ static inline abi_long
host_to_target_ipc_perm(abi_ulong target_addr,
     target_ip->gid = tswap32(host_ip->gid);
     target_ip->cuid = tswap32(host_ip->cuid);
     target_ip->cgid = tswap32(host_ip->cgid);
-#if defined(TARGET_ALPHA) || defined(TARGET_MIPS) || defined(TARGET_PPC)
-    target_ip->mode = tswap32(host_ip->mode);
-#else
-    target_ip->mode = tswap16(host_ip->mode);
-#endif
-#if defined(TARGET_PPC)
-    target_ip->__seq = tswap32(host_ip->__seq);
-#else
-    target_ip->__seq = tswap16(host_ip->__seq);
-#endif
+    __put_user(host_ip->mode, &target_ip->mode);
+    __put_user(host_ip->__seq, &target_ip->__seq);
     unlock_user_struct(target_sd, target_addr, 1);
     return 0;
 }
diff --git a/tests/tcg/s390x/ipc-perm-mode.c
b/tests/tcg/s390x/ipc-perm-mode.c
new file mode 100644
index 0000000000..1b2167aad5
--- /dev/null
+++ b/tests/tcg/s390x/ipc-perm-mode.c
@@ -0,0 +1,76 @@
+/*
+ * Test that IPC_STAT and IPC_SET preserve ipc_perm.mode.
+ *
+ * On s390x mode is 32 bits wide; converting it as 16 bits yields 0
+ * on IPC_STAT and stores 0 on IPC_SET.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+#include <assert.h>
+#include <stddef.h>
+#include <sys/ipc.h>
+#include <sys/msg.h>
+#include <sys/sem.h>
+#include <sys/shm.h>
+
+union semun {
+    int val;
+    struct semid_ds *buf;
+};
+
+static void test_shm(void)
+{
+    struct shmid_ds ds;
+    int id;
+
+    id = shmget(IPC_PRIVATE, 4096, IPC_CREAT | 0600);
+    assert(id != -1);
+    assert(shmctl(id, IPC_STAT, &ds) == 0);
+    assert((ds.shm_perm.mode & 0777) == 0600);
+    ds.shm_perm.mode = 0640;
+    assert(shmctl(id, IPC_SET, &ds) == 0);
+    assert(shmctl(id, IPC_STAT, &ds) == 0);
+    assert((ds.shm_perm.mode & 0777) == 0640);
+    assert(shmctl(id, IPC_RMID, NULL) == 0);
+}
+
+static void test_sem(void)
+{
+    struct semid_ds ds;
+    union semun arg = { .buf = &ds };
+    int id;
+
+    id = semget(IPC_PRIVATE, 1, IPC_CREAT | 0600);
+    assert(id != -1);
+    assert(semctl(id, 0, IPC_STAT, arg) == 0);
+    assert((ds.sem_perm.mode & 0777) == 0600);
+    ds.sem_perm.mode = 0640;
+    assert(semctl(id, 0, IPC_SET, arg) == 0);
+    assert(semctl(id, 0, IPC_STAT, arg) == 0);
+    assert((ds.sem_perm.mode & 0777) == 0640);
+    assert(semctl(id, 0, IPC_RMID) == 0);
+}
+
+static void test_msg(void)
+{
+    struct msqid_ds ds;
+    int id;
+
+    id = msgget(IPC_PRIVATE, IPC_CREAT | 0600);
+    assert(id != -1);
+    assert(msgctl(id, IPC_STAT, &ds) == 0);
+    assert((ds.msg_perm.mode & 0777) == 0600);
+    ds.msg_perm.mode = 0640;
+    assert(msgctl(id, IPC_SET, &ds) == 0);
+    assert(msgctl(id, IPC_STAT, &ds) == 0);
+    assert((ds.msg_perm.mode & 0777) == 0640);
+    assert(msgctl(id, IPC_RMID, NULL) == 0);
+}
+
+int main(void)
+{
+    test_shm();
+    test_sem();
+    test_msg();
+    return 0;
+}
diff --git a/tests/tcg/s390x/meson.build b/tests/tcg/s390x/meson.build
index 15a63c7dea..ba759ae58d 100644
--- a/tests/tcg/s390x/meson.build
+++ b/tests/tcg/s390x/meson.build
@@ -76,6 +76,7 @@ tests += {
   'cpacf-pckmo.c': {},
   'cpacf-prno.c': {},
   'issue4449.c': {},
+  'ipc-perm-mode.c': {},
 }

 foreach src: tests_s390x_pgm

base-commit: 096b0687e608d8b29fb16768af27c46bb4a44da1

TAKANO Mitsuhiro <takano32@gmail.com>

--000000000000bf00980663500a61
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">target_to_host_ipc_perm() and host_to_target_ipc_perm() c=
hoose the<br>
width of mode and __seq with lists of targets.=C2=A0 s390x is not in the<br=
>
list for mode, although its target_ipc_perm has a 32-bit mode, so the<br>
field is swapped as 16 bits: IPC_STAT shows 0600 as 0x01800000, with<br>
no permission bits, and IPC_SET stores 0, after which even the owner<br>
gets EACCES.=C2=A0 xtensa has the same mismatch for both mode and __seq;<br=
>
big-endian xtensa breaks the same way, and little-endian xtensa leaves<br>
the upper half of the guest&#39;s field untouched.<br>
<br>
Use __get_user() and __put_user(), which take the width from the<br>
field, so that each target_structs.h decides it.=C2=A0 Only s390x and<br>
xtensa change; every other target keeps the width the lists chose.<br>
<br>
Fixes: 55a2b1631fb3 (&quot;linux-user: create target_structs header to plac=
e ipc_perm and shmid_ds&quot;)<br>
Fixes: a3da8be5126b (&quot;target/xtensa: linux-user: fix sysv IPC structur=
es&quot;)<br>
AI-used-for: code, tests<br>
Signed-off-by: TAKANO Mitsuhiro &lt;<a href=3D"mailto:takano32@gmail.com" t=
arget=3D"_blank" rel=3D"noreferrer">takano32@gmail.com</a>&gt;<br>
---<br>
=C2=A0linux-user/syscall.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | 24 ++=
---------<br>
=C2=A0tests/tcg/s390x/ipc-perm-mode.c | 76 ++++++++++++++++++++++++++++++++=
+<br>
=C2=A0tests/tcg/s390x/meson.build=C2=A0 =C2=A0 =C2=A0|=C2=A0 1 +<br>
=C2=A03 files changed, 81 insertions(+), 20 deletions(-)<br>
=C2=A0create mode 100644 tests/tcg/s390x/ipc-perm-mode.c<br>
<br>
diff --git a/linux-user/syscall.c b/linux-user/syscall.c<br>
index 2308163d78..ba93f28c5f 100644<br>
--- a/linux-user/syscall.c<br>
+++ b/linux-user/syscall.c<br>
@@ -3883,16 +3883,8 @@ static inline abi_long target_to_host_ipc_perm(struc=
t ipc_perm *host_ip,<br>
=C2=A0 =C2=A0 =C2=A0host_ip-&gt;gid =3D tswap32(target_ip-&gt;gid);<br>
=C2=A0 =C2=A0 =C2=A0host_ip-&gt;cuid =3D tswap32(target_ip-&gt;cuid);<br>
=C2=A0 =C2=A0 =C2=A0host_ip-&gt;cgid =3D tswap32(target_ip-&gt;cgid);<br>
-#if defined(TARGET_ALPHA) || defined(TARGET_MIPS) || defined(TARGET_PPC)<b=
r>
-=C2=A0 =C2=A0 host_ip-&gt;mode =3D tswap32(target_ip-&gt;mode);<br>
-#else<br>
-=C2=A0 =C2=A0 host_ip-&gt;mode =3D tswap16(target_ip-&gt;mode);<br>
-#endif<br>
-#if defined(TARGET_PPC)<br>
-=C2=A0 =C2=A0 host_ip-&gt;__seq =3D tswap32(target_ip-&gt;__seq);<br>
-#else<br>
-=C2=A0 =C2=A0 host_ip-&gt;__seq =3D tswap16(target_ip-&gt;__seq);<br>
-#endif<br>
+=C2=A0 =C2=A0 __get_user(host_ip-&gt;mode, &amp;target_ip-&gt;mode);<br>
+=C2=A0 =C2=A0 __get_user(host_ip-&gt;__seq, &amp;target_ip-&gt;__seq);<br>
=C2=A0 =C2=A0 =C2=A0unlock_user_struct(target_sd, target_addr, 0);<br>
=C2=A0 =C2=A0 =C2=A0return 0;<br>
=C2=A0}<br>
@@ -3911,16 +3903,8 @@ static inline abi_long host_to_target_ipc_perm(abi_u=
long target_addr,<br>
=C2=A0 =C2=A0 =C2=A0target_ip-&gt;gid =3D tswap32(host_ip-&gt;gid);<br>
=C2=A0 =C2=A0 =C2=A0target_ip-&gt;cuid =3D tswap32(host_ip-&gt;cuid);<br>
=C2=A0 =C2=A0 =C2=A0target_ip-&gt;cgid =3D tswap32(host_ip-&gt;cgid);<br>
-#if defined(TARGET_ALPHA) || defined(TARGET_MIPS) || defined(TARGET_PPC)<b=
r>
-=C2=A0 =C2=A0 target_ip-&gt;mode =3D tswap32(host_ip-&gt;mode);<br>
-#else<br>
-=C2=A0 =C2=A0 target_ip-&gt;mode =3D tswap16(host_ip-&gt;mode);<br>
-#endif<br>
-#if defined(TARGET_PPC)<br>
-=C2=A0 =C2=A0 target_ip-&gt;__seq =3D tswap32(host_ip-&gt;__seq);<br>
-#else<br>
-=C2=A0 =C2=A0 target_ip-&gt;__seq =3D tswap16(host_ip-&gt;__seq);<br>
-#endif<br>
+=C2=A0 =C2=A0 __put_user(host_ip-&gt;mode, &amp;target_ip-&gt;mode);<br>
+=C2=A0 =C2=A0 __put_user(host_ip-&gt;__seq, &amp;target_ip-&gt;__seq);<br>
=C2=A0 =C2=A0 =C2=A0unlock_user_struct(target_sd, target_addr, 1);<br>
=C2=A0 =C2=A0 =C2=A0return 0;<br>
=C2=A0}<br>
diff --git a/tests/tcg/s390x/ipc-perm-mode.c b/tests/tcg/s390x/ipc-perm-mod=
e.c<br>
new file mode 100644<br>
index 0000000000..1b2167aad5<br>
--- /dev/null<br>
+++ b/tests/tcg/s390x/ipc-perm-mode.c<br>
@@ -0,0 +1,76 @@<br>
+/*<br>
+ * Test that IPC_STAT and IPC_SET preserve ipc_perm.mode.<br>
+ *<br>
+ * On s390x mode is 32 bits wide; converting it as 16 bits yields 0<br>
+ * on IPC_STAT and stores 0 on IPC_SET.<br>
+ *<br>
+ * SPDX-License-Identifier: GPL-2.0-or-later<br>
+ */<br>
+#include &lt;assert.h&gt;<br>
+#include &lt;stddef.h&gt;<br>
+#include &lt;sys/ipc.h&gt;<br>
+#include &lt;sys/msg.h&gt;<br>
+#include &lt;sys/sem.h&gt;<br>
+#include &lt;sys/shm.h&gt;<br>
+<br>
+union semun {<br>
+=C2=A0 =C2=A0 int val;<br>
+=C2=A0 =C2=A0 struct semid_ds *buf;<br>
+};<br>
+<br>
+static void test_shm(void)<br>
+{<br>
+=C2=A0 =C2=A0 struct shmid_ds ds;<br>
+=C2=A0 =C2=A0 int id;<br>
+<br>
+=C2=A0 =C2=A0 id =3D shmget(IPC_PRIVATE, 4096, IPC_CREAT | 0600);<br>
+=C2=A0 =C2=A0 assert(id !=3D -1);<br>
+=C2=A0 =C2=A0 assert(shmctl(id, IPC_STAT, &amp;ds) =3D=3D 0);<br>
+=C2=A0 =C2=A0 assert((ds.shm_perm.mode &amp; 0777) =3D=3D 0600);<br>
+=C2=A0 =C2=A0 ds.shm_perm.mode =3D 0640;<br>
+=C2=A0 =C2=A0 assert(shmctl(id, IPC_SET, &amp;ds) =3D=3D 0);<br>
+=C2=A0 =C2=A0 assert(shmctl(id, IPC_STAT, &amp;ds) =3D=3D 0);<br>
+=C2=A0 =C2=A0 assert((ds.shm_perm.mode &amp; 0777) =3D=3D 0640);<br>
+=C2=A0 =C2=A0 assert(shmctl(id, IPC_RMID, NULL) =3D=3D 0);<br>
+}<br>
+<br>
+static void test_sem(void)<br>
+{<br>
+=C2=A0 =C2=A0 struct semid_ds ds;<br>
+=C2=A0 =C2=A0 union semun arg =3D { .buf =3D &amp;ds };<br>
+=C2=A0 =C2=A0 int id;<br>
+<br>
+=C2=A0 =C2=A0 id =3D semget(IPC_PRIVATE, 1, IPC_CREAT | 0600);<br>
+=C2=A0 =C2=A0 assert(id !=3D -1);<br>
+=C2=A0 =C2=A0 assert(semctl(id, 0, IPC_STAT, arg) =3D=3D 0);<br>
+=C2=A0 =C2=A0 assert((ds.sem_perm.mode &amp; 0777) =3D=3D 0600);<br>
+=C2=A0 =C2=A0 ds.sem_perm.mode =3D 0640;<br>
+=C2=A0 =C2=A0 assert(semctl(id, 0, IPC_SET, arg) =3D=3D 0);<br>
+=C2=A0 =C2=A0 assert(semctl(id, 0, IPC_STAT, arg) =3D=3D 0);<br>
+=C2=A0 =C2=A0 assert((ds.sem_perm.mode &amp; 0777) =3D=3D 0640);<br>
+=C2=A0 =C2=A0 assert(semctl(id, 0, IPC_RMID) =3D=3D 0);<br>
+}<br>
+<br>
+static void test_msg(void)<br>
+{<br>
+=C2=A0 =C2=A0 struct msqid_ds ds;<br>
+=C2=A0 =C2=A0 int id;<br>
+<br>
+=C2=A0 =C2=A0 id =3D msgget(IPC_PRIVATE, IPC_CREAT | 0600);<br>
+=C2=A0 =C2=A0 assert(id !=3D -1);<br>
+=C2=A0 =C2=A0 assert(msgctl(id, IPC_STAT, &amp;ds) =3D=3D 0);<br>
+=C2=A0 =C2=A0 assert((ds.msg_perm.mode &amp; 0777) =3D=3D 0600);<br>
+=C2=A0 =C2=A0 ds.msg_perm.mode =3D 0640;<br>
+=C2=A0 =C2=A0 assert(msgctl(id, IPC_SET, &amp;ds) =3D=3D 0);<br>
+=C2=A0 =C2=A0 assert(msgctl(id, IPC_STAT, &amp;ds) =3D=3D 0);<br>
+=C2=A0 =C2=A0 assert((ds.msg_perm.mode &amp; 0777) =3D=3D 0640);<br>
+=C2=A0 =C2=A0 assert(msgctl(id, IPC_RMID, NULL) =3D=3D 0);<br>
+}<br>
+<br>
+int main(void)<br>
+{<br>
+=C2=A0 =C2=A0 test_shm();<br>
+=C2=A0 =C2=A0 test_sem();<br>
+=C2=A0 =C2=A0 test_msg();<br>
+=C2=A0 =C2=A0 return 0;<br>
+}<br>
diff --git a/tests/tcg/s390x/meson.build b/tests/tcg/s390x/meson.build<br>
index 15a63c7dea..ba759ae58d 100644<br>
--- a/tests/tcg/s390x/meson.build<br>
+++ b/tests/tcg/s390x/meson.build<br>
@@ -76,6 +76,7 @@ tests +=3D {<br>
=C2=A0 =C2=A0&#39;cpacf-pckmo.c&#39;: {},<br>
=C2=A0 =C2=A0&#39;cpacf-prno.c&#39;: {},<br>
=C2=A0 =C2=A0&#39;issue4449.c&#39;: {},<br>
+=C2=A0 &#39;ipc-perm-mode.c&#39;: {},<br>
=C2=A0}<br>
<br>
=C2=A0foreach src: tests_s390x_pgm<br>
<br>
base-commit: 096b0687e608d8b29fb16768af27c46bb4a44da1<br><br><div data-smar=
tmail=3D"gmail_signature">TAKANO Mitsuhiro &lt;<a href=3D"mailto:takano32@g=
mail.com" target=3D"_blank">takano32@gmail.com</a>&gt;</div></div>

--000000000000bf00980663500a61--

