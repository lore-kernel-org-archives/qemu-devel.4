Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D22606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 17:03:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YK7JE9S3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgPjS-00042e-K2; Wed, 23 Dec 2026 12:02:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xgPiq-0003kE-AG
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 12:01:54 -0500
Received: from mail-oa1-x35.google.com ([2001:4860:4864:20::35])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xgPio-0004OG-66
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 12:01:52 -0500
Received: by mail-oa1-x35.google.com with SMTP id
 586e51a60fabf-5222b1b30b6so282254fac.0
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 09:01:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798045309; cv=none;
 d=google.com; s=arc-20260327;
 b=qi8h/Oo9dY/FUaTTaVDfA6m3snn4tajlFyqQvmziBqbzE92g9g2iJiLtwz03OzDmOB
 Rc+hL6r2q2Zg5UjkRkbop88WUm6QnwSkrnjiNK95O4QZu3RCdBJM0nWwxhrh4mMTNhEZ
 WgjWbqRaeWGj3bPtUXsf0LDkPMJnatD4z1Q68EdYJm3XTxGAiVzz3J+gUcAWnwR/DZYs
 PpsuaAj2OpayqluuH2dGrDiz0n7JYallui4hHj7S93WojpV3XybWLfATxPWjnSsd12R/
 Xw7r60P44XnFvHImMoltg0/7prcboIwXBCBN+M0/6VE8Js3QlRmGYHVeqahgNOYakugd
 FRqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=VokfQwDpb5v8a0AqQN+5XF3TO0n0YaCMMQMb9z7oh+w=;
 fh=/lSRyL5j7O2mVhz9wwvRMq4ZREHqRMk9c2qbr85O+TI=;
 b=A8fGqdpOJAIQPqEyExDyqfEMRx+pcCm72N1ZR9Suge8zxlFk/KvjWABIdjgjPnaeHM
 jx3dDr5e2myEwThGP3J+3c5U/NA/CrsEjKo01A7XIFqo8AcNFEuABdkBe6LjuMOqIHGs
 lAaZd+d9bJaH9pXvLfvfK3iB07HWXTf3CAahKZbVZdJ5YTj2M+3ibRNPvppzcu/6R036
 5SnyPE2ufR6ohHL6ytEWvgD5DbbAdmN3Mbc6QdpClWSjUse47X/vboV3245hXh7NMInC
 bqk+u7IbkmZHQJf/1ndqG/j+4AD2eBXBpCNSdMjBfc6OZ0aot7gtxbvDCRQNpvmtJnM1
 VWtA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798045309; x=1798650109; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=VokfQwDpb5v8a0AqQN+5XF3TO0n0YaCMMQMb9z7oh+w=;
 b=YK7JE9S3pSn4i7RW+VIDCjlGtpHWIEsCqw7QLtLWSeGI7OG3ZIHbKuzIq44YXzNF8K
 Yy7umQF4mnuSUqjwq4OhnBhzYeIXtCg9EQGAJx8DXay2unMeMciRunsAkqLk8t6HIm9m
 U9yGVoskmkCjfMG0lsmZ6cCyGOIG8aKPSvAkI5IdmxIIC5vCTsF2zhkEBr/e9yimRFzB
 ifHzZA9jveJXZjDd8Fnz/nmszTmU7Ur9xh2x7GFiGFZQ4UyMe/vUe88r5y0pj3QimrsZ
 NCZWWKbUtkTMxPH9Hz3DiqkdEvRpG7PB1gA5U4sC9/ph0TRe/cupDTMxIQ/3lusugMHB
 h0HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798045309; x=1798650109;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=VokfQwDpb5v8a0AqQN+5XF3TO0n0YaCMMQMb9z7oh+w=;
 b=bpu+SAtjnxnlxcu5yF9Ik3f5W7eh5TpSdM5CgbsAsOP7V2znTj/Yz6cEEJPbek+L4Z
 a8vzaqpNQbP84XHvgqUFLCU0fopF/opTcsPhv/lA/pnjZRIFaw5UCavJscXKHH0begnC
 y2SxGrFtCHDjSibr5/IL8vgIl817/PTezHAPbYCrIolSTFgLbA9WoCfjnRMfiTe5EaAJ
 +cxH1YmRQO9OOer4n/ngEKXYfbhJSSwKDfge1e1+3GlhaGxoU3lZ+i69BOIIBjWUmtXK
 9hCUtNOnwIYruu1sYu3wKchGaWAVkvprp6IL8DCgsh8GeX3nmGzMljFV2HE4THgzbFji
 kGaw==
X-Gm-Message-State: AB4q+uG6jYGPEMAV2mWtTG5ObRo2MzIhPzDtwO3TMPo08tE61Ni96dfF
 i+1CgU8AnFqm+zXiUZnN+46sC8dqaOZDuY5ft2nyU2cW/gX47ntufK7Gj7leIQNFR+zYxWnu4rG
 E10beStwWfpjQBEohzzyBVMV6EK4LcczgW2Yg
X-Gm-Gg: AZFdTZdiltZY6CHLT3GTTXNeEc0IH0XviJsqvxtgd9qbT6ZVMf3BfK1bxMZGqdqf9U/
 PVYiHFIbDbSS+lT8xdw/4URHln9oahqBs9JyJ1Eo/w9xo+qyfvZMTKWam30i1YHPj2hBilwuG1h
 T3zgIKM/v/d1ZzKSnswy7EJexjdOUSY520kLRXVgBgHnCsVAO7F7iAnt8NAmQLt7gfAmWJqivsq
 WdKhlkQVfEG80ClccJ3OZLf6+eHLUjMbY2ErsQUnRIUHD/SyVDPCjEK3sgUjN87cA+oJSyyDb06
 KH1cKN3gyHqxoqk/3bczF6taTXUFjAK+cddeBiztkbYSXfSwjP2IDQv2cMiUxUCwY00u/k7tKsI
 SkAOjkZwsORDyE18/gFRUIJ/tGtqtGPUuDukb84GNFdGspsMNV689R6FRlgBKFCbJPmFWY0lQh3
 7EUsf2
X-Received: by 2002:a05:6808:5087:b0:580:3358:cd7b with SMTP id
 5614622812f47-589a0595b3bmr5140052b6e.6.1798045308589; Wed, 23 Dec 2026
 09:01:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: TAKANO Mitsuhiro <takano32@gmail.com>
Date: Thu, 24 Dec 2026 02:01:36 +0900
X-Gm-Features: Aa3M54od2Pm-DROSudRJh_LtHTdVLyyP13gTllQzKJdfu4a-qXiYPKDvebQBYr4
Message-ID: <CAG8L8Sqxtfv4UiQgpqQ=2o7zOw2bMXfc-wvrCph_8ANPH1WP5w@mail.gmail.com>
Subject: [PATCH 05/12] linux-user: reject an oversized address in bind,
 connect and sendto
To: qemu-devel@nongnu.org
Cc: Helge Deller <deller@gmx.de>, Laurent Vivier <laurent@vivier.eu>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?B?QWxleCBCZW5uw6ll?= <alex.bennee@linaro.org>, 
 Richard Henderson <richard.henderson@linaro.org>,
 Michael Tokarev <mjt@tls.msk.ru>, qemu-stable@nongnu.org
Content-Type: multipart/alternative; boundary="000000000000e89b2f0663500bdb"
Received-SPF: pass client-ip=2001:4860:4864:20::35;
 envelope-from=takano32@gmail.com; helo=mail-oa1-x35.google.com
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

--000000000000e89b2f0663500bdb
Content-Type: text/plain; charset="UTF-8"

do_bind(), do_connect() and do_sendto() allocate the guest's addrlen
bytes on the stack with alloca(), so a large addrlen overruns the
stack and crashes QEMU.  The kernel rejects an address longer than
struct sockaddr_storage with EINVAL in move_addr_to_kernel(); do the
same before the allocation.

AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
 linux-user/syscall.c                         |  8 +++-
 tests/tcg/multiarch/linux/linux-socket-len.c | 40 ++++++++++++++++++++
 tests/tcg/multiarch/meson.build              |  1 +
 3 files changed, 47 insertions(+), 2 deletions(-)
 create mode 100644 tests/tcg/multiarch/linux/linux-socket-len.c

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index ba93f28c5f..6161413585 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -3307,7 +3307,7 @@ static abi_long do_bind(int sockfd, abi_ulong
target_addr,
     void *addr;
     abi_long ret;

-    if ((int)addrlen < 0) {
+    if (addrlen > sizeof(struct sockaddr_storage)) {
         return -TARGET_EINVAL;
     }

@@ -3327,7 +3327,7 @@ static abi_long do_connect(int sockfd, abi_ulong
target_addr,
     void *addr;
     abi_long ret;

-    if ((int)addrlen < 0) {
+    if (addrlen > sizeof(struct sockaddr_storage)) {
         return -TARGET_EINVAL;
     }

@@ -3678,6 +3678,10 @@ static abi_long do_sendto(int fd, abi_ulong msg,
size_t len, int flags,
         }
     }
     if (target_addr) {
+        if (addrlen > sizeof(struct sockaddr_storage)) {
+            ret = -TARGET_EINVAL;
+            goto fail;
+        }
         addr = alloca(addrlen+1);
         ret = target_to_host_sockaddr(fd, addr, target_addr, addrlen);
         if (ret) {
diff --git a/tests/tcg/multiarch/linux/linux-socket-len.c
b/tests/tcg/multiarch/linux/linux-socket-len.c
new file mode 100644
index 0000000000..adf065bac6
--- /dev/null
+++ b/tests/tcg/multiarch/linux/linux-socket-len.c
@@ -0,0 +1,40 @@
+/*
+ * Test socket calls with very large address and control lengths.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+#include <assert.h>
+#include <errno.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/socket.h>
+#include <sys/un.h>
+#include <unistd.h>
+
+#define BIG_LEN 0x7fffffff
+
+static void test_addr_len(int fd)
+{
+    struct sockaddr_un addr;
+
+    memset(&addr, 0, sizeof(addr));
+    addr.sun_family = AF_UNIX;
+    assert(bind(fd, (struct sockaddr *)&addr, BIG_LEN) == -1);
+    assert(errno == EINVAL);
+    assert(connect(fd, (struct sockaddr *)&addr, BIG_LEN) == -1);
+    assert(errno == EINVAL);
+    assert(sendto(fd, "x", 1, MSG_DONTWAIT,
+                  (struct sockaddr *)&addr, BIG_LEN) == -1);
+    assert(errno == EINVAL);
+}
+
+int main(void)
+{
+    int sv[2];
+
+    assert(socketpair(AF_UNIX, SOCK_DGRAM, 0, sv) == 0);
+    test_addr_len(sv[0]);
+    close(sv[0]);
+    close(sv[1]);
+    return EXIT_SUCCESS;
+}
diff --git a/tests/tcg/multiarch/meson.build
b/tests/tcg/multiarch/meson.build
index ffbbd55aa3..f855d8cd99 100644
--- a/tests/tcg/multiarch/meson.build
+++ b/tests/tcg/multiarch/meson.build
@@ -67,6 +67,7 @@ tests += {
   multiarch/'linux/linux-shmat-maps.c': {},
   multiarch/'linux/linux-shmat-null.c': {},
   multiarch/'linux/linux-sigrtminmax.c': {},
+  multiarch/'linux/linux-socket-len.c': {},
   multiarch/'linux/linux-sockopt-filter.c': {},
   multiarch/'linux/linux-sysv-stat-any.c': {},
   multiarch/'linux/linux-test.c': {},

TAKANO Mitsuhiro <takano32@gmail.com>

--000000000000e89b2f0663500bdb
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">do_bind(), do_connect() and do_sendto() allocate the gues=
t&#39;s addrlen<br>
bytes on the stack with alloca(), so a large addrlen overruns the<br>
stack and crashes QEMU.=C2=A0 The kernel rejects an address longer than<br>
struct sockaddr_storage with EINVAL in move_addr_to_kernel(); do the<br>
same before the allocation.<br>
<br>
AI-used-for: code, tests<br>
Signed-off-by: TAKANO Mitsuhiro &lt;<a href=3D"mailto:takano32@gmail.com" t=
arget=3D"_blank" rel=3D"noreferrer">takano32@gmail.com</a>&gt;<br>
---<br>
=C2=A0linux-user/syscall.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 8 +++-<br>
=C2=A0tests/tcg/multiarch/linux/linux-socket-len.c | 40 +++++++++++++++++++=
+<br>
=C2=A0tests/tcg/multiarch/meson.build=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 |=C2=A0 1 +<br>
=C2=A03 files changed, 47 insertions(+), 2 deletions(-)<br>
=C2=A0create mode 100644 tests/tcg/multiarch/linux/linux-socket-len.c<br>
<br>
diff --git a/linux-user/syscall.c b/linux-user/syscall.c<br>
index ba93f28c5f..6161413585 100644<br>
--- a/linux-user/syscall.c<br>
+++ b/linux-user/syscall.c<br>
@@ -3307,7 +3307,7 @@ static abi_long do_bind(int sockfd, abi_ulong target_=
addr,<br>
=C2=A0 =C2=A0 =C2=A0void *addr;<br>
=C2=A0 =C2=A0 =C2=A0abi_long ret;<br>
<br>
-=C2=A0 =C2=A0 if ((int)addrlen &lt; 0) {<br>
+=C2=A0 =C2=A0 if (addrlen &gt; sizeof(struct sockaddr_storage)) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return -TARGET_EINVAL;<br>
=C2=A0 =C2=A0 =C2=A0}<br>
<br>
@@ -3327,7 +3327,7 @@ static abi_long do_connect(int sockfd, abi_ulong targ=
et_addr,<br>
=C2=A0 =C2=A0 =C2=A0void *addr;<br>
=C2=A0 =C2=A0 =C2=A0abi_long ret;<br>
<br>
-=C2=A0 =C2=A0 if ((int)addrlen &lt; 0) {<br>
+=C2=A0 =C2=A0 if (addrlen &gt; sizeof(struct sockaddr_storage)) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return -TARGET_EINVAL;<br>
=C2=A0 =C2=A0 =C2=A0}<br>
<br>
@@ -3678,6 +3678,10 @@ static abi_long do_sendto(int fd, abi_ulong msg, siz=
e_t len, int flags,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0 =C2=A0if (target_addr) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (addrlen &gt; sizeof(struct sockaddr_storag=
e)) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ret =3D -TARGET_EINVAL;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto fail;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0addr =3D alloca(addrlen+1);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D target_to_host_sockaddr(fd, addr,=
 target_addr, addrlen);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (ret) {<br>
diff --git a/tests/tcg/multiarch/linux/linux-socket-len.c b/tests/tcg/multi=
arch/linux/linux-socket-len.c<br>
new file mode 100644<br>
index 0000000000..adf065bac6<br>
--- /dev/null<br>
+++ b/tests/tcg/multiarch/linux/linux-socket-len.c<br>
@@ -0,0 +1,40 @@<br>
+/*<br>
+ * Test socket calls with very large address and control lengths.<br>
+ *<br>
+ * SPDX-License-Identifier: GPL-2.0-or-later<br>
+ */<br>
+#include &lt;assert.h&gt;<br>
+#include &lt;errno.h&gt;<br>
+#include &lt;stdlib.h&gt;<br>
+#include &lt;string.h&gt;<br>
+#include &lt;sys/socket.h&gt;<br>
+#include &lt;sys/un.h&gt;<br>
+#include &lt;unistd.h&gt;<br>
+<br>
+#define BIG_LEN 0x7fffffff<br>
+<br>
+static void test_addr_len(int fd)<br>
+{<br>
+=C2=A0 =C2=A0 struct sockaddr_un addr;<br>
+<br>
+=C2=A0 =C2=A0 memset(&amp;addr, 0, sizeof(addr));<br>
+=C2=A0 =C2=A0 addr.sun_family =3D AF_UNIX;<br>
+=C2=A0 =C2=A0 assert(bind(fd, (struct sockaddr *)&amp;addr, BIG_LEN) =3D=
=3D -1);<br>
+=C2=A0 =C2=A0 assert(errno =3D=3D EINVAL);<br>
+=C2=A0 =C2=A0 assert(connect(fd, (struct sockaddr *)&amp;addr, BIG_LEN) =
=3D=3D -1);<br>
+=C2=A0 =C2=A0 assert(errno =3D=3D EINVAL);<br>
+=C2=A0 =C2=A0 assert(sendto(fd, &quot;x&quot;, 1, MSG_DONTWAIT,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (struct soc=
kaddr *)&amp;addr, BIG_LEN) =3D=3D -1);<br>
+=C2=A0 =C2=A0 assert(errno =3D=3D EINVAL);<br>
+}<br>
+<br>
+int main(void)<br>
+{<br>
+=C2=A0 =C2=A0 int sv[2];<br>
+<br>
+=C2=A0 =C2=A0 assert(socketpair(AF_UNIX, SOCK_DGRAM, 0, sv) =3D=3D 0);<br>
+=C2=A0 =C2=A0 test_addr_len(sv[0]);<br>
+=C2=A0 =C2=A0 close(sv[0]);<br>
+=C2=A0 =C2=A0 close(sv[1]);<br>
+=C2=A0 =C2=A0 return EXIT_SUCCESS;<br>
+}<br>
diff --git a/tests/tcg/multiarch/meson.build b/tests/tcg/multiarch/meson.bu=
ild<br>
index ffbbd55aa3..f855d8cd99 100644<br>
--- a/tests/tcg/multiarch/meson.build<br>
+++ b/tests/tcg/multiarch/meson.build<br>
@@ -67,6 +67,7 @@ tests +=3D {<br>
=C2=A0 =C2=A0multiarch/&#39;linux/linux-shmat-maps.c&#39;: {},<br>
=C2=A0 =C2=A0multiarch/&#39;linux/linux-shmat-null.c&#39;: {},<br>
=C2=A0 =C2=A0multiarch/&#39;linux/linux-sigrtminmax.c&#39;: {},<br>
+=C2=A0 multiarch/&#39;linux/linux-socket-len.c&#39;: {},<br>
=C2=A0 =C2=A0multiarch/&#39;linux/linux-sockopt-filter.c&#39;: {},<br>
=C2=A0 =C2=A0multiarch/&#39;linux/linux-sysv-stat-any.c&#39;: {},<br>
=C2=A0 =C2=A0multiarch/&#39;linux/linux-test.c&#39;: {},<br><br><div data-s=
martmail=3D"gmail_signature">TAKANO Mitsuhiro &lt;<a href=3D"mailto:takano3=
2@gmail.com" target=3D"_blank">takano32@gmail.com</a>&gt;</div></div>

--000000000000e89b2f0663500bdb--

