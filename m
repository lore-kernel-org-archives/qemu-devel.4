Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25521606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 17:05:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wacqVXPc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgPlX-000664-NX; Wed, 23 Dec 2026 12:04:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xgPj7-0003uU-7W
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 12:02:09 -0500
Received: from mail-oa1-x31.google.com ([2001:4860:4864:20::31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xgPj0-0005xK-V9
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 12:02:06 -0500
Received: by mail-oa1-x31.google.com with SMTP id
 586e51a60fabf-48ed188ee81so1169627fac.1
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 09:02:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798045321; cv=none;
 d=google.com; s=arc-20260327;
 b=LI4JlCW+6PZS3MYHQmMwX6jPUPQyzHIO+gsHDKhOXR+k3HAfBQSHrH1gRc4XSwMoZw
 ax622FvSb/PLFo8uiJgxUJRo12sg9SY4N52BQCpVwcPyx5tM7m6Nl8Uh9e5zaixAPJ0H
 guwSmiXxG07K3IkfVAEDASa3j3RHiDUvdaAbhvG7fgmQ+yU/FzKTODUcgkmNgD/so15k
 TqFTZFdOW9b2sxigZUHjW2P0b6FwD9df+wz+3gDBnh3s0H9edRRHcwZX/XkJLr84fRU0
 rkLhJecU/KtZpBa3LE3s7ES3Zh/Uh3JknYP9Ua/kXKfQ8IXj8CS5qZH0NmOZFyaDGpGF
 HGHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=txRgicRcs46qtTP+MmB6dmLqHjZNuB4RSehfWhzZn+U=;
 fh=/lSRyL5j7O2mVhz9wwvRMq4ZREHqRMk9c2qbr85O+TI=;
 b=mpiIBPlm51nJZtL1gLiihYIEFrICwSXgQLy6gCG3uoTdc3UCRaO5hrONWWqvej+sQu
 WxbfFp/CN2y9PHlXbaBUNPUgU4YBUyoBVe2yLMwbkzRR49TCoJax44LwIHWQbwagusYt
 Drqx/b2eBzn1OhxTMUpw4mGzvlVYN2ysrVszgMMg1nohRDRHWp/tuKdR7zrxZxdlmWD0
 3s9XN4U73rB0nMvyLjljPODnWDoUCLbpYZpIfHRBfrUnbm6WZTY/DZ1pWv1pDa8MAXDk
 /wdT+TO76c7RKUbzlFmMWVTtddJ/fRFlmeDjGmcFqjw5nndFrhCkEFcWRfC1yKPv7y//
 kHgg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798045321; x=1798650121; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=txRgicRcs46qtTP+MmB6dmLqHjZNuB4RSehfWhzZn+U=;
 b=wacqVXPcELH3Zi33xFw8LA1Ld9D4SMBXKL1oMupI74LTvQkVg3MGylUmYGUKLPYKws
 Oq1lcUKkUwEbpWv8qCaC8ABIZ5A6zVqQkdLCbzekW/4BZ0mZ9Sy7pJWBX4kfzTPPKYvB
 3MRiV590AA97AS3SmdAKRQLUOP2uWg1V2On1UKWDBD/tdtRI/Q/iu6Klw2ksyPbWOR1g
 275/xJc93/Y+/DrXQUcNVk37RxM9k9HB7J6IW9Hj1uMPlvVJJY3RPedHLtRUqoNq/0wC
 rtWnKItRSwIYA9+UDK8CQ9lycRhBbYbX+hvWnoadsYAuLbMC6TCaShAc0iJaCqnwEQ/5
 5clA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798045321; x=1798650121;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=txRgicRcs46qtTP+MmB6dmLqHjZNuB4RSehfWhzZn+U=;
 b=0UgdjRVOqwM1oUwZNXCCjiaFRXYX0v7OnbDmUTrQSguUtPBl1itOfnilEo79bVcmni
 p3PfWaZw6S/stJRak0A8/S8rdstO/D2S5J6RnQ0i4Cj2oW5rZQOIE3VFPqqtSDR8o0sz
 Y1Wm4fOSQ1x/iuxfPw4ZtVyTHACOGwkc0SnWLtVmGUFm4Lgx14b5cBKuw+q5PnmpG2U+
 8ZpYadxyvX7d1YqlwCIdBHjraQcm5bQsku7L4E5AuEVM/cBQR5e8vyUGB8an6NkEjm/i
 hMOMyrlyCxRw+R6TaHCx/F/TU00JW4rkuELq5G6WCAK/aWdBTHPsOLDuZOshdRzFVqGF
 Yb6g==
X-Gm-Message-State: AB4q+uFe0KdcwxcXIS/Qwy8N24q2DlvuhWGRZSb4Qp6StP79t3wZJnK7
 doxEtpWEz/ntQ8bf94u+3ULoSOpILoGC8Tl6M4w9IyfSOjbgfWq6zSwIL9B0uvmGeTye8l3cmPY
 UhhbwvBrKKFusQv8ROy/1Jwb9YfAcBgT4wbWj
X-Gm-Gg: AZFdTZfb0XBXSiuR0eoERLqIc/W9b+JA9pcKqmpyuQYesPGcRxCjvzu+aHJoyg/OdmF
 9uceID3Tn4wVNSY95NtatZE/cTcefOaSSJA914reO+xPn4Pr2BndTEcCyPdd6yfEPrV5GUTxk10
 wRbywR8nJ284nwzzFGhLWQp+gEd+DeJTT1Thj5H09vIElG2FpT/yZHk3J0vscHqzjphKDesm0kj
 l3Ox4bGIPzYo+ceXtjceU7s/gZVt15xy0tUnQ9mU3XVbB1Nqu2DocP/Doo3l8c4pHpX+RK0kScH
 c+ULlUtr9Op39oAnNpucKvsT3GA6GMsDMd1W7nMihYur5TGWDlk6vc/atdnQp/EPg81vFLVOWjs
 bhf1WGJ7NVhL4pfVOxxP04MOPBWFSScFw++v1Kdi+5l44wniQGtbmRFz9sfnhKMP+ZIVGvIJdzw
 S+v+kUMQ==
X-Received: by 2002:a05:6808:150b:b0:53b:f634:83b2 with SMTP id
 5614622812f47-589975a8f40mr4748062b6e.0.1798045320968; Wed, 23 Dec 2026
 09:02:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: TAKANO Mitsuhiro <takano32@gmail.com>
Date: Thu, 24 Dec 2026 02:01:49 +0900
X-Gm-Features: Aa3M54qwwCamKe1k1slY-BpajdefwMQ1zzugDj0DqbCnMTVx4CgxXWaVSBUmGo0
Message-ID: <CAG8L8SqYRaBL=b4t0E5iJSWP3CPZJLGZtKYgV=EJhicni=xGkQ@mail.gmail.com>
Subject: [PATCH 08/12] linux-user: limit the address buffer to a
 sockaddr_storage
To: qemu-devel@nongnu.org
Cc: Helge Deller <deller@gmx.de>, Laurent Vivier <laurent@vivier.eu>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?B?QWxleCBCZW5uw6ll?= <alex.bennee@linaro.org>, 
 Richard Henderson <richard.henderson@linaro.org>,
 Michael Tokarev <mjt@tls.msk.ru>, qemu-stable@nongnu.org
Content-Type: multipart/alternative; boundary="000000000000a57e490663500ce4"
Received-SPF: pass client-ip=2001:4860:4864:20::31;
 envelope-from=takano32@gmail.com; helo=mail-oa1-x31.google.com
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

--000000000000a57e490663500ce4
Content-Type: text/plain; charset="UTF-8"

do_accept4(), do_getpeername(), do_getsockname() and do_recvfrom()
allocate the guest's addrlen bytes on the stack, so a large addrlen
crashes QEMU.  The kernel never returns an address longer than struct
sockaddr_storage, so allocate at most that much; the length reported
back to the guest stays the full one, as in move_addr_to_user().

AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
 linux-user/syscall.c                      | 19 +++++-----
 tests/tcg/multiarch/linux/linux-big-len.c | 43 +++++++++++++++++++++++
 tests/tcg/multiarch/meson.build           |  1 +
 3 files changed, 52 insertions(+), 11 deletions(-)
 create mode 100644 tests/tcg/multiarch/linux/linux-big-len.c

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index fd07a8efce..763925c4ae 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -3566,9 +3566,8 @@ static abi_long do_accept4(int fd, abi_ulong
target_addr,
         return -TARGET_EFAULT;
     }

-    addr = alloca(addrlen);
-
-    ret_addrlen = addrlen;
+    ret_addrlen = MIN(addrlen, sizeof(struct sockaddr_storage));
+    addr = alloca(ret_addrlen);
     ret = get_errno(safe_accept4(fd, addr, &ret_addrlen, host_flags));
     if (!is_error(ret)) {
         host_to_target_sockaddr(target_addr, addr, MIN(addrlen,
ret_addrlen));
@@ -3598,9 +3597,8 @@ static abi_long do_getpeername(int fd, abi_ulong
target_addr,
         return -TARGET_EFAULT;
     }

-    addr = alloca(addrlen);
-
-    ret_addrlen = addrlen;
+    ret_addrlen = MIN(addrlen, sizeof(struct sockaddr_storage));
+    addr = alloca(ret_addrlen);
     ret = get_errno(getpeername(fd, addr, &ret_addrlen));
     if (!is_error(ret)) {
         host_to_target_sockaddr(target_addr, addr, MIN(addrlen,
ret_addrlen));
@@ -3630,9 +3628,8 @@ static abi_long do_getsockname(int fd, abi_ulong
target_addr,
         return -TARGET_EFAULT;
     }

-    addr = alloca(addrlen);
-
-    ret_addrlen = addrlen;
+    ret_addrlen = MIN(addrlen, sizeof(struct sockaddr_storage));
+    addr = alloca(ret_addrlen);
     ret = get_errno(getsockname(fd, addr, &ret_addrlen));
     if (!is_error(ret)) {
         host_to_target_sockaddr(target_addr, addr, MIN(addrlen,
ret_addrlen));
@@ -3739,8 +3736,8 @@ static abi_long do_recvfrom(int fd, abi_ulong msg,
size_t len, int flags,
             ret = -TARGET_EINVAL;
             goto fail;
         }
-        addr = alloca(addrlen);
-        ret_addrlen = addrlen;
+        ret_addrlen = MIN(addrlen, sizeof(struct sockaddr_storage));
+        addr = alloca(ret_addrlen);
         ret = get_errno(safe_recvfrom(fd, host_msg, len, flags,
                                       addr, &ret_addrlen));
     } else {
diff --git a/tests/tcg/multiarch/linux/linux-big-len.c
b/tests/tcg/multiarch/linux/linux-big-len.c
new file mode 100644
index 0000000000..d0c9019b43
--- /dev/null
+++ b/tests/tcg/multiarch/linux/linux-big-len.c
@@ -0,0 +1,43 @@
+/*
+ * Test syscalls that take a buffer length from the guest with very
+ * large lengths.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+#include <assert.h>
+#include <errno.h>
+#include <stdlib.h>
+#include <sys/mman.h>
+#include <sys/socket.h>
+#include <unistd.h>
+
+#define BIG_LEN (16 * 1024 * 1024)
+
+static void test_sockaddr_len(void *buf)
+{
+    socklen_t len;
+    char c;
+    int sv[2];
+
+    assert(socketpair(AF_UNIX, SOCK_DGRAM, 0, sv) == 0);
+    len = BIG_LEN;
+    assert(getsockname(sv[0], buf, &len) == 0);
+    len = BIG_LEN;
+    assert(getpeername(sv[0], buf, &len) == 0);
+    len = BIG_LEN;
+    assert(recvfrom(sv[0], &c, 1, MSG_DONTWAIT, buf, &len) == -1);
+    assert(errno == EAGAIN);
+    close(sv[0]);
+    close(sv[1]);
+}
+
+int main(void)
+{
+    void *buf;
+
+    buf = mmap(NULL, BIG_LEN, PROT_READ | PROT_WRITE,
+               MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+    assert(buf != MAP_FAILED);
+    test_sockaddr_len(buf);
+    return EXIT_SUCCESS;
+}
diff --git a/tests/tcg/multiarch/meson.build
b/tests/tcg/multiarch/meson.build
index f855d8cd99..946b77685f 100644
--- a/tests/tcg/multiarch/meson.build
+++ b/tests/tcg/multiarch/meson.build
@@ -51,6 +51,7 @@ tests += {
   multiarch/'test-xpage-chain.c': {'cflags': ['-lpthread']},
   multiarch/'testthread.c': {'cflags': ['-lpthread']},
   multiarch/'threadcount.c': {'cflags': ['-lpthread']},
+  multiarch/'linux/linux-big-len.c': {},
   multiarch/'linux/linux-kill-blocked.c': {},
   multiarch/'linux/linux-msgrcv.c': {},
   multiarch/'vma-pthread.c': {'cflags': ['-lpthread']},

TAKANO Mitsuhiro <takano32@gmail.com>

--000000000000a57e490663500ce4
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">do_accept4(), do_getpeername(), do_getsockname() and do_r=
ecvfrom()<br>
allocate the guest&#39;s addrlen bytes on the stack, so a large addrlen<br>
crashes QEMU.=C2=A0 The kernel never returns an address longer than struct<=
br>
sockaddr_storage, so allocate at most that much; the length reported<br>
back to the guest stays the full one, as in move_addr_to_user().<br>
<br>
AI-used-for: code, tests<br>
Signed-off-by: TAKANO Mitsuhiro &lt;<a href=3D"mailto:takano32@gmail.com" t=
arget=3D"_blank" rel=3D"noreferrer">takano32@gmail.com</a>&gt;<br>
---<br>
=C2=A0linux-user/syscall.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 | 19 +++++-----<br>
=C2=A0tests/tcg/multiarch/linux/linux-big-len.c | 43 ++++++++++++++++++++++=
+<br>
=C2=A0tests/tcg/multiarch/meson.build=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0|=C2=A0 1 +<br>
=C2=A03 files changed, 52 insertions(+), 11 deletions(-)<br>
=C2=A0create mode 100644 tests/tcg/multiarch/linux/linux-big-len.c<br>
<br>
diff --git a/linux-user/syscall.c b/linux-user/syscall.c<br>
index fd07a8efce..763925c4ae 100644<br>
--- a/linux-user/syscall.c<br>
+++ b/linux-user/syscall.c<br>
@@ -3566,9 +3566,8 @@ static abi_long do_accept4(int fd, abi_ulong target_a=
ddr,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return -TARGET_EFAULT;<br>
=C2=A0 =C2=A0 =C2=A0}<br>
<br>
-=C2=A0 =C2=A0 addr =3D alloca(addrlen);<br>
-<br>
-=C2=A0 =C2=A0 ret_addrlen =3D addrlen;<br>
+=C2=A0 =C2=A0 ret_addrlen =3D MIN(addrlen, sizeof(struct sockaddr_storage)=
);<br>
+=C2=A0 =C2=A0 addr =3D alloca(ret_addrlen);<br>
=C2=A0 =C2=A0 =C2=A0ret =3D get_errno(safe_accept4(fd, addr, &amp;ret_addrl=
en, host_flags));<br>
=C2=A0 =C2=A0 =C2=A0if (!is_error(ret)) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0host_to_target_sockaddr(target_addr, addr=
, MIN(addrlen, ret_addrlen));<br>
@@ -3598,9 +3597,8 @@ static abi_long do_getpeername(int fd, abi_ulong targ=
et_addr,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return -TARGET_EFAULT;<br>
=C2=A0 =C2=A0 =C2=A0}<br>
<br>
-=C2=A0 =C2=A0 addr =3D alloca(addrlen);<br>
-<br>
-=C2=A0 =C2=A0 ret_addrlen =3D addrlen;<br>
+=C2=A0 =C2=A0 ret_addrlen =3D MIN(addrlen, sizeof(struct sockaddr_storage)=
);<br>
+=C2=A0 =C2=A0 addr =3D alloca(ret_addrlen);<br>
=C2=A0 =C2=A0 =C2=A0ret =3D get_errno(getpeername(fd, addr, &amp;ret_addrle=
n));<br>
=C2=A0 =C2=A0 =C2=A0if (!is_error(ret)) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0host_to_target_sockaddr(target_addr, addr=
, MIN(addrlen, ret_addrlen));<br>
@@ -3630,9 +3628,8 @@ static abi_long do_getsockname(int fd, abi_ulong targ=
et_addr,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return -TARGET_EFAULT;<br>
=C2=A0 =C2=A0 =C2=A0}<br>
<br>
-=C2=A0 =C2=A0 addr =3D alloca(addrlen);<br>
-<br>
-=C2=A0 =C2=A0 ret_addrlen =3D addrlen;<br>
+=C2=A0 =C2=A0 ret_addrlen =3D MIN(addrlen, sizeof(struct sockaddr_storage)=
);<br>
+=C2=A0 =C2=A0 addr =3D alloca(ret_addrlen);<br>
=C2=A0 =C2=A0 =C2=A0ret =3D get_errno(getsockname(fd, addr, &amp;ret_addrle=
n));<br>
=C2=A0 =C2=A0 =C2=A0if (!is_error(ret)) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0host_to_target_sockaddr(target_addr, addr=
, MIN(addrlen, ret_addrlen));<br>
@@ -3739,8 +3736,8 @@ static abi_long do_recvfrom(int fd, abi_ulong msg, si=
ze_t len, int flags,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D -TARGET_EINVAL;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0goto fail;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 addr =3D alloca(addrlen);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 ret_addrlen =3D addrlen;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 ret_addrlen =3D MIN(addrlen, sizeof(struct soc=
kaddr_storage));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 addr =3D alloca(ret_addrlen);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D get_errno(safe_recvfrom(fd, host_=
msg, len, flags,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0addr, &am=
p;ret_addrlen));<br>
=C2=A0 =C2=A0 =C2=A0} else {<br>
diff --git a/tests/tcg/multiarch/linux/linux-big-len.c b/tests/tcg/multiarc=
h/linux/linux-big-len.c<br>
new file mode 100644<br>
index 0000000000..d0c9019b43<br>
--- /dev/null<br>
+++ b/tests/tcg/multiarch/linux/linux-big-len.c<br>
@@ -0,0 +1,43 @@<br>
+/*<br>
+ * Test syscalls that take a buffer length from the guest with very<br>
+ * large lengths.<br>
+ *<br>
+ * SPDX-License-Identifier: GPL-2.0-or-later<br>
+ */<br>
+#include &lt;assert.h&gt;<br>
+#include &lt;errno.h&gt;<br>
+#include &lt;stdlib.h&gt;<br>
+#include &lt;sys/mman.h&gt;<br>
+#include &lt;sys/socket.h&gt;<br>
+#include &lt;unistd.h&gt;<br>
+<br>
+#define BIG_LEN (16 * 1024 * 1024)<br>
+<br>
+static void test_sockaddr_len(void *buf)<br>
+{<br>
+=C2=A0 =C2=A0 socklen_t len;<br>
+=C2=A0 =C2=A0 char c;<br>
+=C2=A0 =C2=A0 int sv[2];<br>
+<br>
+=C2=A0 =C2=A0 assert(socketpair(AF_UNIX, SOCK_DGRAM, 0, sv) =3D=3D 0);<br>
+=C2=A0 =C2=A0 len =3D BIG_LEN;<br>
+=C2=A0 =C2=A0 assert(getsockname(sv[0], buf, &amp;len) =3D=3D 0);<br>
+=C2=A0 =C2=A0 len =3D BIG_LEN;<br>
+=C2=A0 =C2=A0 assert(getpeername(sv[0], buf, &amp;len) =3D=3D 0);<br>
+=C2=A0 =C2=A0 len =3D BIG_LEN;<br>
+=C2=A0 =C2=A0 assert(recvfrom(sv[0], &amp;c, 1, MSG_DONTWAIT, buf, &amp;le=
n) =3D=3D -1);<br>
+=C2=A0 =C2=A0 assert(errno =3D=3D EAGAIN);<br>
+=C2=A0 =C2=A0 close(sv[0]);<br>
+=C2=A0 =C2=A0 close(sv[1]);<br>
+}<br>
+<br>
+int main(void)<br>
+{<br>
+=C2=A0 =C2=A0 void *buf;<br>
+<br>
+=C2=A0 =C2=A0 buf =3D mmap(NULL, BIG_LEN, PROT_READ | PROT_WRITE,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0MAP_PRIVATE | MAP_A=
NONYMOUS, -1, 0);<br>
+=C2=A0 =C2=A0 assert(buf !=3D MAP_FAILED);<br>
+=C2=A0 =C2=A0 test_sockaddr_len(buf);<br>
+=C2=A0 =C2=A0 return EXIT_SUCCESS;<br>
+}<br>
diff --git a/tests/tcg/multiarch/meson.build b/tests/tcg/multiarch/meson.bu=
ild<br>
index f855d8cd99..946b77685f 100644<br>
--- a/tests/tcg/multiarch/meson.build<br>
+++ b/tests/tcg/multiarch/meson.build<br>
@@ -51,6 +51,7 @@ tests +=3D {<br>
=C2=A0 =C2=A0multiarch/&#39;test-xpage-chain.c&#39;: {&#39;cflags&#39;: [&#=
39;-lpthread&#39;]},<br>
=C2=A0 =C2=A0multiarch/&#39;testthread.c&#39;: {&#39;cflags&#39;: [&#39;-lp=
thread&#39;]},<br>
=C2=A0 =C2=A0multiarch/&#39;threadcount.c&#39;: {&#39;cflags&#39;: [&#39;-l=
pthread&#39;]},<br>
+=C2=A0 multiarch/&#39;linux/linux-big-len.c&#39;: {},<br>
=C2=A0 =C2=A0multiarch/&#39;linux/linux-kill-blocked.c&#39;: {},<br>
=C2=A0 =C2=A0multiarch/&#39;linux/linux-msgrcv.c&#39;: {},<br>
=C2=A0 =C2=A0multiarch/&#39;vma-pthread.c&#39;: {&#39;cflags&#39;: [&#39;-l=
pthread&#39;]},<br><br><div data-smartmail=3D"gmail_signature">TAKANO Mitsu=
hiro &lt;<a href=3D"mailto:takano32@gmail.com" target=3D"_blank">takano32@g=
mail.com</a>&gt;</div></div>

--000000000000a57e490663500ce4--

