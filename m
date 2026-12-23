Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D83A606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 17:04:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yo0lOXFW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgPl4-0005PC-EU; Wed, 23 Dec 2026 12:04:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xgPj3-0003sd-EZ
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 12:02:08 -0500
Received: from mail-oa1-x36.google.com ([2001:4860:4864:20::36])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xgPj0-0005jy-Ul
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 12:02:05 -0500
Received: by mail-oa1-x36.google.com with SMTP id
 586e51a60fabf-49429181ce9so1163170fac.0
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 09:01:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798045319; cv=none;
 d=google.com; s=arc-20260327;
 b=gAp8KDdne/foc5FF2wWYf2isIfHe/lteV3cjz2EINcJr4a3yBqB9F0M6M7adFl8oum
 k9NRUCWMF9rYXuJKuw7OE5IXwOo1J5+WBPVqNeCwZSs4vzl2SrHPFdsUwpXvChqEJVpx
 GajbchDKEBEB8zjx24f1e0TmvcEb3Nk3MVc4TrqroELdZw9Xuqb4jK8sNI0M1Y3YODlU
 TBjgr2FdOMCGFJEj0ABqqrB2joBfo0PIU0A/ERP59CwSXzWfrJA8H59qqy3N01eIROvW
 s5ivC4mgvloIYfsN+U5Lf4HBwNucp0Z1cRM7i4ncYyk2ha1SMU9JhGH7q5q4FIwQM/b5
 dcDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=s5IMFSaL7PBQbHBBj4Pid0v4/LmnppGtq1V2He1G/+0=;
 fh=/lSRyL5j7O2mVhz9wwvRMq4ZREHqRMk9c2qbr85O+TI=;
 b=gg8GGWR6291XqpJJFLdBP9HhbJJEGsaZN3T4Oks0dpKDzz8Vis5xBXwy7BkG/AEKL5
 WMim9weUQTQgkGRpoe8mmEFAcU0B64gFeD2y0dvwMNQGfu+b5w9i8Nknt7NQVh1XPjpM
 o+y0VwOIyUmPpCXZqLXG1Y/sYHW4RtnP/TS1yqauKlBuofKiSz4P/XmhLJyzQWXlAVHz
 sYKNtSw2l9Ued/XG83hS6nJgMaP0CIBEHxYsnq39tT1aD7r0zqYOokD9Z/Uc8TPwXJII
 ysSbAywiD6AseCKFtELGuuDpmz510bHBrLeL0balx0I5rX/aYLcs7VZ1qEm0FinhDPl1
 L6eg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798045319; x=1798650119; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=s5IMFSaL7PBQbHBBj4Pid0v4/LmnppGtq1V2He1G/+0=;
 b=Yo0lOXFWxNAjVnHCf5JgI5+6te1QG7YxKsHURvISue8uToWi7Whk7sRefKNR7TjzAx
 PUdyUi6IdhqoYCRuZFDjm61qak4jld+GLFIlGe1pnrcEIsT9HRclRROzpHTmDIyGwJAh
 /P3yTTLTNoHKFKRp2rgIGuUlGGq4j7e5BE6JMMhmFahZ5FcjKkWsFhJLAVcZSZ/lq1Wl
 Q/UZzqiDbv2YNVybaksg3ALs/QyoyehN4Bdf/VRK2229Bcsyw7Pn6rvCfdOXA5S2HPu9
 RkvPx6atL7yzI9rdhuSlJ4NiAue6uFcIzm1dpLOqJJNlutD2vM3XhwbaIy+jCy/eAeYx
 eTVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798045319; x=1798650119;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=s5IMFSaL7PBQbHBBj4Pid0v4/LmnppGtq1V2He1G/+0=;
 b=sWG+pnaBE1VzYuUA/xgLqzJoQe3dZqTQK+i2/xDqph/hq4KdtTsMNZAqzSovj5CmSd
 o7maSHVH9rk3itgTyACAEMOZNi5kq41L/8Aw014qDL6L+ZJPH+yHObHnZ1cfcMHw0V8i
 CYc3N01nL6PKq7qyAwxjdIqoJKa+WPu2dXKu9Lk3mmdke7b/7zKmnrpGgnjsBWmLo127
 0lNTE1eirLo+atHwgdE9cNMuuAl+5VCwGNmtSQAMEC5x5nyv+/lOw1Os+GTcBEBO8/qU
 qsVK9OmuZSf7s2ywZtkuABcBDHYb5/mFGfJHYjiYslf10p6bXdqUYMcrYTSUdQw9gqtA
 PINg==
X-Gm-Message-State: AB4q+uHFmw0epHf01l0BYyeatPypBEGX0NNnsjfFcPCzvEEjQ/DiYXuH
 cIQI09vxMHza6IGCnrkwGd8FHaxCi1vcZd5abRIyYPGAbDigDEmt3RqikTA/5j45XR899Rl1JJK
 CDKTimOfZ+qHYAdsBEutrhTPjRavKj7Xw927E
X-Gm-Gg: AZFdTZeiTMkk/iLiDy2HToH1zbLsUE8qwZigVU+pdWwz3VavoWSblRK2BdNsEnsASoD
 yZeZCK2zxPpBc+6x0aAT6S+kh3ZySyicAQXySw5e7gGBHLg4JM/56k5bxG1k+u/Y1+ZS3PuI/3g
 hAYuPYkaXi8unWVm5I+28WEl9XSPIBqY2abX0i22PSY7d2676cdCVsxnwodeNDVr0VJbk/S7R9h
 x3JqmfIvsV9eUTASWP8hVP4TfcWiDMWbYqcNCQnkSJDehB8seYaZYF8dIs8q4sYN7Vfyhmiv8Xa
 Y9KHctajMkcGq2MPbZwM5Kp++ZKx0aQKLZzaI6MdWrTyKNKDuElLPw9hyyVwoE9tOPg65GNT+tp
 EmgL7bUdUg6+LNXPaWW1rLNllnrHcUrQxBMlfYsEYy1MUitujS6OOe0kO2jA=
X-Received: by 2002:a05:6808:c1f0:b0:57f:d2f:9fb6 with SMTP id
 5614622812f47-589a44284efmr5377705b6e.66.1798045318546; Wed, 23 Dec 2026
 09:01:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: TAKANO Mitsuhiro <takano32@gmail.com>
Date: Thu, 24 Dec 2026 02:01:45 +0900
X-Gm-Features: Aa3M54o_cR0uIFZXN7i1LpjLQYoPgso5MjJlG41IfM7FFTwsLo0Q4YUrJTXch0g
Message-ID: <CAG8L8Sp7ob6CysAtaCzn3RiYkOqDYZC1p2ZDCG+YXOR57g_vHQ@mail.gmail.com>
Subject: [PATCH 07/12] linux-user: allocate the control buffer of
 sendmsg/recvmsg on the heap
To: qemu-devel@nongnu.org
Cc: Helge Deller <deller@gmx.de>, Laurent Vivier <laurent@vivier.eu>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?B?QWxleCBCZW5uw6ll?= <alex.bennee@linaro.org>, 
 Richard Henderson <richard.henderson@linaro.org>,
 Michael Tokarev <mjt@tls.msk.ru>, qemu-stable@nongnu.org
Content-Type: multipart/alternative; boundary="000000000000808b680663500cf7"
Received-SPF: pass client-ip=2001:4860:4864:20::36;
 envelope-from=takano32@gmail.com; helo=mail-oa1-x36.google.com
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

--000000000000808b680663500cf7
Content-Type: text/plain; charset="UTF-8"

do_sendrecvmsg_locked() allocates twice the guest's msg_controllen on
the stack, so a large msg_controllen crashes QEMU even for recvmsg(),
where the kernel never copies the buffer.  Allocate it with
g_try_malloc0() instead, and fail with ENOMEM if that fails.

AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
 linux-user/syscall.c                         |  9 +++++++--
 tests/tcg/multiarch/linux/linux-socket-len.c | 21 ++++++++++++++++++++
 2 files changed, 28 insertions(+), 2 deletions(-)

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index 9cb156f6ce..fd07a8efce 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -3349,6 +3349,7 @@ static abi_long do_sendrecvmsg_locked(int fd, struct
target_msghdr *msgp,
     abi_ulong count;
     struct iovec *vec;
     abi_ulong target_vec;
+    g_autofree void *control = NULL;

     if (msgp->msg_name) {
         msg.msg_namelen = tswap32(msgp->msg_namelen);
@@ -3378,8 +3379,12 @@ static abi_long do_sendrecvmsg_locked(int fd, struct
target_msghdr *msgp,
         msg.msg_namelen = 0;
     }
     msg.msg_controllen = 2 * tswapal(msgp->msg_controllen);
-    msg.msg_control = alloca(msg.msg_controllen);
-    memset(msg.msg_control, 0, msg.msg_controllen);
+    control = g_try_malloc0(msg.msg_controllen);
+    if (msg.msg_controllen && !control) {
+        ret = -TARGET_ENOMEM;
+        goto out2;
+    }
+    msg.msg_control = control;

     msg.msg_flags = tswap32(msgp->msg_flags);

diff --git a/tests/tcg/multiarch/linux/linux-socket-len.c
b/tests/tcg/multiarch/linux/linux-socket-len.c
index fac934ff4c..208983b477 100644
--- a/tests/tcg/multiarch/linux/linux-socket-len.c
+++ b/tests/tcg/multiarch/linux/linux-socket-len.c
@@ -3,6 +3,7 @@
  *
  * SPDX-License-Identifier: GPL-2.0-or-later
  */
+#define _GNU_SOURCE
 #include <assert.h>
 #include <errno.h>
 #include <stdlib.h>
@@ -49,6 +50,25 @@ static void test_msg_namelen(int fd)
     assert(errno == EINVAL);
 }

+static void test_msg_controllen(int fd)
+{
+    char buf[1];
+    struct iovec iov = { .iov_base = buf, .iov_len = sizeof(buf) };
+    struct msghdr msg = {
+        .msg_iov = &iov,
+        .msg_iovlen = 1,
+        .msg_control = buf,
+        .msg_controllen = 0x1000000,
+    };
+    struct mmsghdr mmsg[2] = { { .msg_hdr = msg }, { .msg_hdr = msg } };
+
+    /* Nothing is queued, and the kernel does not copy the control. */
+    assert(recvmsg(fd, &msg, MSG_DONTWAIT) == -1);
+    assert(errno == EAGAIN);
+    assert(recvmmsg(fd, mmsg, 2, MSG_DONTWAIT, NULL) == -1);
+    assert(errno == EAGAIN);
+}
+
 int main(void)
 {
     int sv[2];
@@ -56,6 +76,7 @@ int main(void)
     assert(socketpair(AF_UNIX, SOCK_DGRAM, 0, sv) == 0);
     test_addr_len(sv[0]);
     test_msg_namelen(sv[0]);
+    test_msg_controllen(sv[0]);
     close(sv[0]);
     close(sv[1]);
     return EXIT_SUCCESS;

TAKANO Mitsuhiro <takano32@gmail.com>

--000000000000808b680663500cf7
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">do_sendrecvmsg_locked() allocates twice the guest&#39;s m=
sg_controllen on<br>
the stack, so a large msg_controllen crashes QEMU even for recvmsg(),<br>
where the kernel never copies the buffer.=C2=A0 Allocate it with<br>
g_try_malloc0() instead, and fail with ENOMEM if that fails.<br>
<br>
AI-used-for: code, tests<br>
Signed-off-by: TAKANO Mitsuhiro &lt;<a href=3D"mailto:takano32@gmail.com" t=
arget=3D"_blank" rel=3D"noreferrer">takano32@gmail.com</a>&gt;<br>
---<br>
=C2=A0linux-user/syscall.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 9 +++++++--<br>
=C2=A0tests/tcg/multiarch/linux/linux-socket-len.c | 21 +++++++++++++++++++=
+<br>
=C2=A02 files changed, 28 insertions(+), 2 deletions(-)<br>
<br>
diff --git a/linux-user/syscall.c b/linux-user/syscall.c<br>
index 9cb156f6ce..fd07a8efce 100644<br>
--- a/linux-user/syscall.c<br>
+++ b/linux-user/syscall.c<br>
@@ -3349,6 +3349,7 @@ static abi_long do_sendrecvmsg_locked(int fd, struct =
target_msghdr *msgp,<br>
=C2=A0 =C2=A0 =C2=A0abi_ulong count;<br>
=C2=A0 =C2=A0 =C2=A0struct iovec *vec;<br>
=C2=A0 =C2=A0 =C2=A0abi_ulong target_vec;<br>
+=C2=A0 =C2=A0 g_autofree void *control =3D NULL;<br>
<br>
=C2=A0 =C2=A0 =C2=A0if (msgp-&gt;msg_name) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0msg.msg_namelen =3D tswap32(msgp-&gt;msg_=
namelen);<br>
@@ -3378,8 +3379,12 @@ static abi_long do_sendrecvmsg_locked(int fd, struct=
 target_msghdr *msgp,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0msg.msg_namelen =3D 0;<br>
=C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0 =C2=A0msg.msg_controllen =3D 2 * tswapal(msgp-&gt;msg_control=
len);<br>
-=C2=A0 =C2=A0 msg.msg_control =3D alloca(msg.msg_controllen);<br>
-=C2=A0 =C2=A0 memset(msg.msg_control, 0, msg.msg_controllen);<br>
+=C2=A0 =C2=A0 control =3D g_try_malloc0(msg.msg_controllen);<br>
+=C2=A0 =C2=A0 if (msg.msg_controllen &amp;&amp; !control) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 ret =3D -TARGET_ENOMEM;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 goto out2;<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 msg.msg_control =3D control;<br>
<br>
=C2=A0 =C2=A0 =C2=A0msg.msg_flags =3D tswap32(msgp-&gt;msg_flags);<br>
<br>
diff --git a/tests/tcg/multiarch/linux/linux-socket-len.c b/tests/tcg/multi=
arch/linux/linux-socket-len.c<br>
index fac934ff4c..208983b477 100644<br>
--- a/tests/tcg/multiarch/linux/linux-socket-len.c<br>
+++ b/tests/tcg/multiarch/linux/linux-socket-len.c<br>
@@ -3,6 +3,7 @@<br>
=C2=A0 *<br>
=C2=A0 * SPDX-License-Identifier: GPL-2.0-or-later<br>
=C2=A0 */<br>
+#define _GNU_SOURCE<br>
=C2=A0#include &lt;assert.h&gt;<br>
=C2=A0#include &lt;errno.h&gt;<br>
=C2=A0#include &lt;stdlib.h&gt;<br>
@@ -49,6 +50,25 @@ static void test_msg_namelen(int fd)<br>
=C2=A0 =C2=A0 =C2=A0assert(errno =3D=3D EINVAL);<br>
=C2=A0}<br>
<br>
+static void test_msg_controllen(int fd)<br>
+{<br>
+=C2=A0 =C2=A0 char buf[1];<br>
+=C2=A0 =C2=A0 struct iovec iov =3D { .iov_base =3D buf, .iov_len =3D sizeo=
f(buf) };<br>
+=C2=A0 =C2=A0 struct msghdr msg =3D {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 .msg_iov =3D &amp;iov,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 .msg_iovlen =3D 1,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 .msg_control =3D buf,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 .msg_controllen =3D 0x1000000,<br>
+=C2=A0 =C2=A0 };<br>
+=C2=A0 =C2=A0 struct mmsghdr mmsg[2] =3D { { .msg_hdr =3D msg }, { .msg_hd=
r =3D msg } };<br>
+<br>
+=C2=A0 =C2=A0 /* Nothing is queued, and the kernel does not copy the contr=
ol. */<br>
+=C2=A0 =C2=A0 assert(recvmsg(fd, &amp;msg, MSG_DONTWAIT) =3D=3D -1);<br>
+=C2=A0 =C2=A0 assert(errno =3D=3D EAGAIN);<br>
+=C2=A0 =C2=A0 assert(recvmmsg(fd, mmsg, 2, MSG_DONTWAIT, NULL) =3D=3D -1);=
<br>
+=C2=A0 =C2=A0 assert(errno =3D=3D EAGAIN);<br>
+}<br>
+<br>
=C2=A0int main(void)<br>
=C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0int sv[2];<br>
@@ -56,6 +76,7 @@ int main(void)<br>
=C2=A0 =C2=A0 =C2=A0assert(socketpair(AF_UNIX, SOCK_DGRAM, 0, sv) =3D=3D 0)=
;<br>
=C2=A0 =C2=A0 =C2=A0test_addr_len(sv[0]);<br>
=C2=A0 =C2=A0 =C2=A0test_msg_namelen(sv[0]);<br>
+=C2=A0 =C2=A0 test_msg_controllen(sv[0]);<br>
=C2=A0 =C2=A0 =C2=A0close(sv[0]);<br>
=C2=A0 =C2=A0 =C2=A0close(sv[1]);<br>
=C2=A0 =C2=A0 =C2=A0return EXIT_SUCCESS;<br><br><div data-smartmail=3D"gmai=
l_signature">TAKANO Mitsuhiro &lt;<a href=3D"mailto:takano32@gmail.com" tar=
get=3D"_blank">takano32@gmail.com</a>&gt;</div></div>

--000000000000808b680663500cf7--

