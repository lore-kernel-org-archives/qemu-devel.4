Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C75C5606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 17:08:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rEsMAnkq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgPl2-0005ES-9P; Wed, 23 Dec 2026 12:04:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xgPj1-0003qA-7o
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 12:02:03 -0500
Received: from mail-oi1-x233.google.com ([2607:f8b0:4864:20::233])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xgPit-0005C2-A7
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 12:01:57 -0500
Received: by mail-oi1-x233.google.com with SMTP id
 5614622812f47-4e4a4d77e5bso1364710b6e.0
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 09:01:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798045314; cv=none;
 d=google.com; s=arc-20260327;
 b=QFnxMtD8FR/VtubNMkJ56ggiWKcAXHwVznqOPnFcAEs3xw6jhUCc8bUanNn2z1Qy6j
 H9ia4X5F4ditZexoNQxef9/AAJ9MVrxO0RkdaONZ4HbxKS1Av6QuG5T2dn35g2JuAAgi
 5NjkZQgrjUSC/+RmvH4dWYHHVwxXb0i1SKiSVfeUxr0mFc0SW+6t+wU/h8CVW2ZfvchB
 UR+uN/wCHWzPdFXToUx8N8leblFrAuL6GOI/au4XtfceZQzQC5RMDgbWs20U9o+xSVjV
 Vo8PfgtzU3mVxxfTVIOCPVQYC1IBi+JmvnFuMsw/q5L+Ywq5+/Qx6ducy7sr1GBfoh5p
 fMYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=Q9/ZIWdN7psHI0IOU8XeZCOS+8QVWwxNZhNQVzNMH2w=;
 fh=/lSRyL5j7O2mVhz9wwvRMq4ZREHqRMk9c2qbr85O+TI=;
 b=DsksXEKz7NviUQnvVIvjAgN1Ve/X402s72pjY2kF22NsBl+kC9VNRYbs4EYRf7xuqN
 6tD6otc7UZnf8f1Qm2eQ/KMzSFGSk2atImDXH2pZ9X0Wzp2EzhCtCrTGchOovwJsWiA9
 Adn919P/h2hIU3+keqHCBIso4YhhyGNQknQ6T8GM6mUjeASZ0eQb4wmQ9xP2ywvEbbsF
 gDDCsMMEq99DdIFqR0NCMmLJjltfTHryFTlq5CJltd++uvmkhZTAbvg87uWIMJ5nxtAL
 Y1SmQ6ty+G/RKYaP5oMl9N4fBo4rkarNKitRM0LoaggMWJ6Orkv03n1djkDQuxJd30w5
 84yg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798045314; x=1798650114; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Q9/ZIWdN7psHI0IOU8XeZCOS+8QVWwxNZhNQVzNMH2w=;
 b=rEsMAnkqgEWRNHBr0WPEGtEBQRULZ6XnJdUhIqwBihoRQ0jjzoIcSi8hUP7QZqLwWj
 7q9QrMW6A38sRf+zQi8IujcAb/RWwAPvrRovYYr5tErkdNq1+S+NVHpg9FinAlCKcRej
 gGA/t1TfqyfU0072PePzAkm7MjjAabHQ2h0Jj0Scuh3dny/u/CbVl1N1JiTkuCW2/78z
 VizbLIFOLNhGfhFxfB7rlF6GXpzk68wDzqL5es7e34VDFMd0n4mo+AtFR/sLWB1PMMFO
 twdLceCDK30w1yaWqHHFSl6QFZV04ovS6tAbyIIRxj6uJwGpiFIXzIYfoLzWCG6AWJXe
 pHAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798045314; x=1798650114;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Q9/ZIWdN7psHI0IOU8XeZCOS+8QVWwxNZhNQVzNMH2w=;
 b=HJkwOIXrAA7R5uaXix+RBxXXDjw69fcW1AbYw9eEEKoRN3R9ok9j3CZPaYGaceDuJg
 Gsj73XD9GRC35Z3/OUC4g+5xsQqeA8FQmFo4J92x8o4gn5U+hxMfFsVvZPQ9g7kJHFUj
 +ygMiLbKgp9MmVItuduChEfM+2u0zukgAbFrG5LURJeOZkgcCYdPv3jxrHCPB809D9L+
 1c3AdgO1c3/UEXhAhHWigKvg3EjWUVw11byeVNUrdVcRiJvPLvwcWGWWCF2sEzJdvxQh
 8ehgxUVeVx3ou9BfZDWcbDgiZoP561bP3MXTbAacdbFkSxFfu3Oq5HOUwSRuXJtRaTpp
 3zrQ==
X-Gm-Message-State: AB4q+uGeqrM1LNH0VvrZHzobAbbzGZRuxYFJmF8wC5Jh4kEHd4JgrvWk
 9olCGtp3MeUiTp5cJxIGjzlJE2hZ1i2AcA+BQgIrFZzyAfUHPnCqBYsk2kNu5SKy2S4WVrw/7Cs
 B3fNNWWpJYSkKUDP4Vt6ZD0WDkEOcj0MosOxx
X-Gm-Gg: AZFdTZcm6208D8OKTx1nSwYv+CeVUzonImjBXYbtt1bd6qqJtWO6zbvAuM45KIXzMRo
 g4Wfbdef+OPyw5w1ppQ/ods9sR9CFYh7GiwsQHmMW7KHDYPINVSLbdXQJeWK4qG7Fya9ouuy1N5
 KsozvugJdotcRnww5rFF2nwBDX7VHhqknG8iNTYwmE5i/xecoDPX+dSZR8uGXdTucsfg9rX/UxE
 72EK9HcxJGCXsotFc4Wr4Rg/rV7lvcD9LCpk3JtpiNoIoWX/FyzAu2rTtyub54SW+4gyGofZl/s
 seGGs3QTtDsVSw2VyQvzxkRW/mm70fvKRb7ggXF89wrEvfNirRdNDZRJpCQz7dNH51w7ZLmZ8Xm
 YJvcFyJUpsu5fLxA5hElrUKDQWPpuBZeX6VFkRXtmakG90NKkaZukoDCjH9s5KYYUIeqNHE2lV1
 lpB0Bm
X-Received: by 2002:a05:6808:2f18:b0:571:a186:d69c with SMTP id
 5614622812f47-589a04985b5mr4307543b6e.3.1798045313822; Wed, 23 Dec 2026
 09:01:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: TAKANO Mitsuhiro <takano32@gmail.com>
Date: Thu, 24 Dec 2026 02:01:40 +0900
X-Gm-Features: Aa3M54owWWVYPRa133G06H5FMLeXKzUiZ96VOcCMOO5VqZFzs3i9uzAWJizNaIc
Message-ID: <CAG8L8Sre5Lr8OF+HraiEv7UVaV83dXJOX0q5n2XtH4zkD_itDQ@mail.gmail.com>
Subject: [PATCH 06/12] linux-user: limit msg_namelen to a sockaddr_storage in
 sendmsg/recvmsg
To: qemu-devel@nongnu.org
Cc: Helge Deller <deller@gmx.de>, Laurent Vivier <laurent@vivier.eu>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?B?QWxleCBCZW5uw6ll?= <alex.bennee@linaro.org>, 
 Richard Henderson <richard.henderson@linaro.org>,
 Michael Tokarev <mjt@tls.msk.ru>, qemu-stable@nongnu.org
Content-Type: multipart/alternative; boundary="0000000000003875c40663500ca4"
Received-SPF: pass client-ip=2607:f8b0:4864:20::233;
 envelope-from=takano32@gmail.com; helo=mail-oi1-x233.google.com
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

--0000000000003875c40663500ca4
Content-Type: text/plain; charset="UTF-8"

do_sendrecvmsg_locked() allocates msg_namelen bytes on the stack, so
a large msg_namelen crashes QEMU.  The kernel returns EINVAL for a
negative length and otherwise cuts it down to the size of struct
sockaddr_storage in __copy_msghdr(); do the same.

AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
 linux-user/syscall.c                         |  7 +++++++
 tests/tcg/multiarch/linux/linux-socket-len.c | 22 ++++++++++++++++++++
 2 files changed, 29 insertions(+)

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index 6161413585..9cb156f6ce 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -3352,6 +3352,13 @@ static abi_long do_sendrecvmsg_locked(int fd, struct
target_msghdr *msgp,

     if (msgp->msg_name) {
         msg.msg_namelen = tswap32(msgp->msg_namelen);
+        if ((int)msg.msg_namelen < 0) {
+            ret = -TARGET_EINVAL;
+            goto out2;
+        }
+        /* Like the kernel, ignore any bytes past a sockaddr_storage. */
+        msg.msg_namelen = MIN(msg.msg_namelen,
+                              sizeof(struct sockaddr_storage));
         msg.msg_name = alloca(msg.msg_namelen+1);
         ret = target_to_host_sockaddr(fd, msg.msg_name,
                                       tswapal(msgp->msg_name),
diff --git a/tests/tcg/multiarch/linux/linux-socket-len.c
b/tests/tcg/multiarch/linux/linux-socket-len.c
index adf065bac6..fac934ff4c 100644
--- a/tests/tcg/multiarch/linux/linux-socket-len.c
+++ b/tests/tcg/multiarch/linux/linux-socket-len.c
@@ -28,12 +28,34 @@ static void test_addr_len(int fd)
     assert(errno == EINVAL);
 }

+static void test_msg_namelen(int fd)
+{
+    struct sockaddr_un addr;
+    struct iovec iov = { .iov_base = "x", .iov_len = 1 };
+    struct msghdr msg = {
+        .msg_name = &addr,
+        .msg_namelen = BIG_LEN,
+        .msg_iov = &iov,
+        .msg_iovlen = 1,
+    };
+
+    /*
+     * The kernel cuts the length down to a sockaddr_storage, which is
+     * still too long for a sockaddr_un.
+     */
+    memset(&addr, 0, sizeof(addr));
+    addr.sun_family = AF_UNIX;
+    assert(sendmsg(fd, &msg, MSG_DONTWAIT) == -1);
+    assert(errno == EINVAL);
+}
+
 int main(void)
 {
     int sv[2];

     assert(socketpair(AF_UNIX, SOCK_DGRAM, 0, sv) == 0);
     test_addr_len(sv[0]);
+    test_msg_namelen(sv[0]);
     close(sv[0]);
     close(sv[1]);
     return EXIT_SUCCESS;

TAKANO Mitsuhiro <takano32@gmail.com>

--0000000000003875c40663500ca4
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">do_sendrecvmsg_locked() allocates msg_namelen bytes on th=
e stack, so<br>
a large msg_namelen crashes QEMU.=C2=A0 The kernel returns EINVAL for a<br>
negative length and otherwise cuts it down to the size of struct<br>
sockaddr_storage in __copy_msghdr(); do the same.<br>
<br>
AI-used-for: code, tests<br>
Signed-off-by: TAKANO Mitsuhiro &lt;<a href=3D"mailto:takano32@gmail.com" t=
arget=3D"_blank" rel=3D"noreferrer">takano32@gmail.com</a>&gt;<br>
---<br>
=C2=A0linux-user/syscall.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 7 +++++++<br>
=C2=A0tests/tcg/multiarch/linux/linux-socket-len.c | 22 +++++++++++++++++++=
+<br>
=C2=A02 files changed, 29 insertions(+)<br>
<br>
diff --git a/linux-user/syscall.c b/linux-user/syscall.c<br>
index 6161413585..9cb156f6ce 100644<br>
--- a/linux-user/syscall.c<br>
+++ b/linux-user/syscall.c<br>
@@ -3352,6 +3352,13 @@ static abi_long do_sendrecvmsg_locked(int fd, struct=
 target_msghdr *msgp,<br>
<br>
=C2=A0 =C2=A0 =C2=A0if (msgp-&gt;msg_name) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0msg.msg_namelen =3D tswap32(msgp-&gt;msg_=
namelen);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if ((int)msg.msg_namelen &lt; 0) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ret =3D -TARGET_EINVAL;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto out2;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Like the kernel, ignore any bytes past a so=
ckaddr_storage. */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 msg.msg_namelen =3D MIN(msg.msg_namelen,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sizeof(struct sockaddr_storage));<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0msg.msg_name =3D alloca(msg.msg_namelen+1=
);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D target_to_host_sockaddr(fd, msg.m=
sg_name,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0tswapal(m=
sgp-&gt;msg_name),<br>
diff --git a/tests/tcg/multiarch/linux/linux-socket-len.c b/tests/tcg/multi=
arch/linux/linux-socket-len.c<br>
index adf065bac6..fac934ff4c 100644<br>
--- a/tests/tcg/multiarch/linux/linux-socket-len.c<br>
+++ b/tests/tcg/multiarch/linux/linux-socket-len.c<br>
@@ -28,12 +28,34 @@ static void test_addr_len(int fd)<br>
=C2=A0 =C2=A0 =C2=A0assert(errno =3D=3D EINVAL);<br>
=C2=A0}<br>
<br>
+static void test_msg_namelen(int fd)<br>
+{<br>
+=C2=A0 =C2=A0 struct sockaddr_un addr;<br>
+=C2=A0 =C2=A0 struct iovec iov =3D { .iov_base =3D &quot;x&quot;, .iov_len=
 =3D 1 };<br>
+=C2=A0 =C2=A0 struct msghdr msg =3D {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 .msg_name =3D &amp;addr,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 .msg_namelen =3D BIG_LEN,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 .msg_iov =3D &amp;iov,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 .msg_iovlen =3D 1,<br>
+=C2=A0 =C2=A0 };<br>
+<br>
+=C2=A0 =C2=A0 /*<br>
+=C2=A0 =C2=A0 =C2=A0* The kernel cuts the length down to a sockaddr_storag=
e, which is<br>
+=C2=A0 =C2=A0 =C2=A0* still too long for a sockaddr_un.<br>
+=C2=A0 =C2=A0 =C2=A0*/<br>
+=C2=A0 =C2=A0 memset(&amp;addr, 0, sizeof(addr));<br>
+=C2=A0 =C2=A0 addr.sun_family =3D AF_UNIX;<br>
+=C2=A0 =C2=A0 assert(sendmsg(fd, &amp;msg, MSG_DONTWAIT) =3D=3D -1);<br>
+=C2=A0 =C2=A0 assert(errno =3D=3D EINVAL);<br>
+}<br>
+<br>
=C2=A0int main(void)<br>
=C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0int sv[2];<br>
<br>
=C2=A0 =C2=A0 =C2=A0assert(socketpair(AF_UNIX, SOCK_DGRAM, 0, sv) =3D=3D 0)=
;<br>
=C2=A0 =C2=A0 =C2=A0test_addr_len(sv[0]);<br>
+=C2=A0 =C2=A0 test_msg_namelen(sv[0]);<br>
=C2=A0 =C2=A0 =C2=A0close(sv[0]);<br>
=C2=A0 =C2=A0 =C2=A0close(sv[1]);<br>
=C2=A0 =C2=A0 =C2=A0return EXIT_SUCCESS;<br><br><div data-smartmail=3D"gmai=
l_signature">TAKANO Mitsuhiro &lt;<a href=3D"mailto:takano32@gmail.com" tar=
get=3D"_blank">takano32@gmail.com</a>&gt;</div></div>

--0000000000003875c40663500ca4--

