Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7A6A606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 17:05:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IHKXnTJt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgPmT-0006nn-ED; Wed, 23 Dec 2026 12:05:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xgPjG-0003zF-K8
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 12:02:20 -0500
Received: from mail-oi1-x22e.google.com ([2607:f8b0:4864:20::22e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xgPjC-0006Sa-Nx
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 12:02:17 -0500
Received: by mail-oi1-x22e.google.com with SMTP id
 5614622812f47-5864cc3a8beso1207512b6e.1
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 09:02:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798045334; cv=none;
 d=google.com; s=arc-20260327;
 b=Vfrim9NOkm55FwUruBQYx+mXTMqC6eLnhJdnGU2B1nMykbkJUjZt6VN6MdGYMBBJXK
 jS4Vsy4yk4p1E6IjmWXJILgIRQSCeVtLtuHHyhm+l7HXf/uLbCtIvFHMYDONQObGWQyt
 6o+gCC2JbibCvjvlh5gAyt0tHsEvJdC0mgshxa6Ui5wiNR7kzxMt2AGxcJDbY0D2qD2D
 v7ymUsCjGSV3XZQDqQQSWt361hR3+crEBZdA6fwsBxenHVF3t1cNsYRtXA9bIso5/GGr
 dAPQjECLe2YfCz1jniz2irr9Ivu44YBLVWbjlksUccbG596c+O/vgoHAlNpKCY6LMuwX
 w4ag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=TKg1BMXiIMAtObxG+7SbfnAgHjx29a/JgdvNWD3s/LM=;
 fh=/lSRyL5j7O2mVhz9wwvRMq4ZREHqRMk9c2qbr85O+TI=;
 b=E2F5JKlRf69iJzqNxVBBdrLp008i17e0y0KEDmKgj8I5iz/MGI3+Q6tUiYoZjCL54L
 zNYMXXbaw69PYTTLSb76dQAjK5U1ISuPtImdZiEm4+cJxC3QkACY2olOHe+y84IzwK/W
 FDUxGErYCnLhHzjYUFO3t0j9cOroinG9ydbUZT3G7MTcLelm7iZ2Lnh+s0+4RSGmjeE2
 0Chw5oaLqRDAKDNrI1YaUhqV8u9q2czdODhV5b7/ihFhIQ3EvzgIU4OzeWlyzIwimeQY
 0liMRbbPLpYu1PKzc/qzsrfoAWnYgysLMUb6UWbZ7YCFd5c8zH2nIIVTEjpUV6+yiASN
 mx5w==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798045334; x=1798650134; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=TKg1BMXiIMAtObxG+7SbfnAgHjx29a/JgdvNWD3s/LM=;
 b=IHKXnTJtU9ze8mPZrxF66OJDH1CJyft6VN89DeE9+peaoU5sDvBnyCAeTaqetAW/Vu
 LwGmDHchzQNIep62WRhQHyGqdHQbpqzHqF4ztDyLR6tL8+HYtP/se+GJMYshVP87TZ+n
 BL2Q3nnUhjcvDpeXvh730LMNsaddnoZ/7JJtUCn83IgLWsvbmad99szZ4QRjon10zQHt
 DvYqaQ6zIRN9t9ASvoVsE1KLDgAgVILt34eU5FGirqgGVx3ywAPG2gwfw2+7vHCqkahv
 PQWPsWJNgXdLkBUSbMvedSolpQtxUMSYtAVBXzOAM+Cig23m7xmk9wT3pmzDbldliSWb
 CvJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798045334; x=1798650134;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=TKg1BMXiIMAtObxG+7SbfnAgHjx29a/JgdvNWD3s/LM=;
 b=zEvEh06WnQcr5P+yCp4gInXMknfjq0a3m1Ynxs3Yw6yAAidibQwfslylNf0KICIcW9
 0ZJwUvsT8bZ53sm57sdyqau1EDg0VBiCOL9ktQzeDTcoBVIDf4LRkYx/vnAI6HeEzRU2
 jYMbghCnSQRmArDa8hn/17wCrDAbAFvw9QBKMndxd68dg+FW/yNIkPv+46kGGMSmWbu7
 8kv+IpO31Mqkci9/OmyYH5PWbA7BYozh5QyCIrYDhskAADswjBnoOrIBlsR2vCC0gqYo
 x4Swywn+0sUOEPiEPfGwB9RIf/NncMVFcag783xK+MVpIl3QIvlF4hJphsgNZytXTaew
 LNDg==
X-Gm-Message-State: AB4q+uExtSaamrYOasJZJfFfFrA7rQq/WFEz0mO4CNRPmyJs9cZReh9u
 rgkjGkDcgxI2YgJRJuUP6lQdvW0UAtWCffc856qgTKTKKjZFGSdHnEJIobPRjDr34refQEhwgn6
 WNpZm2AyYb84PX1yGxxosCWX73C7KPKyITbqE
X-Gm-Gg: AZFdTZfccxCi+GtWImLy3MBxyHZRU2fMK2pg4ZvdNALLNoxr+ytA5pN9GSVUocxSkGz
 jsdELNLNY/LX/gN3ijZenSnICKwGXXFRcIYxKQFjg2rjGM7J6hkXBJ5tqUt9TAAnyOZ1cR1gsol
 0/Xwcr0wNjrxc0euEFMWt1bdt3SjoWolstz0+Y42tZ7yMMtuAIXS0s5+hs+RjlTAYHKce7a92CH
 SNjG7iB61hsXGrwvrbmIJc9vo8zdeNS2NoTPmAyqqFNdGKeS/NppPp09gQaApAbahmVRY/k9Wr7
 WTVhb9MW72cAFdWG6Yaki3v2AgBcesOemHiR+EdXWQU4V6/WZ3GyVNFb990VcrD7vJ3PUg1ajq9
 ACl3HwIrXRNtFAJf6V7v+2nKLP/oNKrXVQl2p5Y/BnOXVa6ASswm67R3rZho=
X-Received: by 2002:a05:6808:5198:b0:583:50ec:bee1 with SMTP id
 5614622812f47-589a2727c15mr5101864b6e.21.1798045333483; Wed, 23 Dec 2026
 09:02:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: TAKANO Mitsuhiro <takano32@gmail.com>
Date: Thu, 24 Dec 2026 02:02:01 +0900
X-Gm-Features: Aa3M54qdw_YCKXf9T-nYGnYxbOem-QRzU7tAwpN8HyUilpOASjrZ_uOYFkkoJuc
Message-ID: <CAG8L8Sq1YGqfj-Xbo=ZoZ_FkBt_8z3O0_y9xT16dUTFjwva2jQ@mail.gmail.com>
Subject: [PATCH 11/12] linux-user: validate the fd for a zero-length
 readv/writev
To: qemu-devel@nongnu.org
Cc: Helge Deller <deller@gmx.de>, Laurent Vivier <laurent@vivier.eu>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?B?QWxleCBCZW5uw6ll?= <alex.bennee@linaro.org>, 
 Richard Henderson <richard.henderson@linaro.org>,
 Michael Tokarev <mjt@tls.msk.ru>, qemu-stable@nongnu.org
Content-Type: multipart/alternative; boundary="0000000000006476f00663500d71"
Received-SPF: pass client-ip=2607:f8b0:4864:20::22e;
 envelope-from=takano32@gmail.com; helo=mail-oi1-x22e.google.com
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

--0000000000006476f00663500d71
Content-Type: text/plain; charset="UTF-8"

lock_iovec() returns NULL with errno left at zero when the vector count
is zero, and the readv/writev family turns that into a successful return
without ever entering the kernel.  The kernel checks the file descriptor
before it looks at the vector, so a read from a write-only descriptor
fails with EBADF even when iovcnt is zero, while qemu-user reports
success:

    fd = open("/dev/null", O_WRONLY);
    readv(fd, NULL, 0);     /* kernel: -1 EBADF, qemu-user: 0 */

errno cannot be set in lock_iovec() instead: an empty vector is a
successful no-op on a usable descriptor and only the descriptor decides,
so the syscall has to be issued for the host to answer.  Return a shared
empty vector, which is never dereferenced and which unlock_iovec() leaves
alone, so that every caller reaches the host.

This covers readv, writev, preadv, pwritev, preadv2, pwritev2, vmsplice
and recvmsg, which all share lock_iovec(); sendmsg already issued the
syscall for a zero-length vector.

Fixes: f287b2c2d4d2 ("linux-user: Perform more checks on iovec lists")

Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
 linux-user/syscall.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index 5542c40bc0..9bb9c70783 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -3089,6 +3089,13 @@ static void target_to_host_low_high(abi_ulong tlow,
     *hhigh = (off >> HOST_LONG_BITS / 2) >> HOST_LONG_BITS / 2;
 }

+/*
+ * A zero-length vector is handed to the host so that the syscall is still
+ * issued: the kernel validates the file descriptor before it looks at the
+ * vector.  Nothing is ever written to it.
+ */
+static struct iovec empty_iovec;
+
 static struct iovec *lock_iovec(int type, abi_ulong target_addr,
                                 abi_ulong count, int copy)
 {
@@ -3100,8 +3107,13 @@ static struct iovec *lock_iovec(int type, abi_ulong
target_addr,
     bool bad_address = false;

     if (count == 0) {
-        errno = 0;
-        return NULL;
+        /*
+         * There is nothing to lock, but returning an error would skip the
+         * syscall: readv(fd, NULL, 0) on a write-only descriptor fails
with
+         * EBADF in the kernel, and succeeds when the descriptor is fine,
so
+         * only the host syscall can produce the right answer.
+         */
+        return &empty_iovec;
     }
     if (count > IOV_MAX) {
         errno = EINVAL;
@@ -3197,7 +3209,9 @@ static void unlock_iovec(struct iovec *vec, abi_ulong
target_addr,
         unlock_user(target_vec, target_addr, 0);
     }

-    g_free(vec);
+    if (vec != &empty_iovec) {
+        g_free(vec);
+    }
 }

 static inline int target_to_host_sock_type(int *type)

TAKANO Mitsuhiro <takano32@gmail.com>

--0000000000006476f00663500d71
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">lock_iovec() returns NULL with errno left at zero when th=
e vector count<br>
is zero, and the readv/writev family turns that into a successful return<br=
>
without ever entering the kernel.=C2=A0 The kernel checks the file descript=
or<br>
before it looks at the vector, so a read from a write-only descriptor<br>
fails with EBADF even when iovcnt is zero, while qemu-user reports<br>
success:<br>
<br>
=C2=A0 =C2=A0 fd =3D open(&quot;/dev/null&quot;, O_WRONLY);<br>
=C2=A0 =C2=A0 readv(fd, NULL, 0);=C2=A0 =C2=A0 =C2=A0/* kernel: -1 EBADF, q=
emu-user: 0 */<br>
<br>
errno cannot be set in lock_iovec() instead: an empty vector is a<br>
successful no-op on a usable descriptor and only the descriptor decides,<br=
>
so the syscall has to be issued for the host to answer.=C2=A0 Return a shar=
ed<br>
empty vector, which is never dereferenced and which unlock_iovec() leaves<b=
r>
alone, so that every caller reaches the host.<br>
<br>
This covers readv, writev, preadv, pwritev, preadv2, pwritev2, vmsplice<br>
and recvmsg, which all share lock_iovec(); sendmsg already issued the<br>
syscall for a zero-length vector.<br>
<br>
Fixes: f287b2c2d4d2 (&quot;linux-user: Perform more checks on iovec lists&q=
uot;)<br>
<br>
Signed-off-by: TAKANO Mitsuhiro &lt;<a href=3D"mailto:takano32@gmail.com" t=
arget=3D"_blank" rel=3D"noreferrer">takano32@gmail.com</a>&gt;<br>
---<br>
=C2=A0linux-user/syscall.c | 20 +++++++++++++++++---<br>
=C2=A01 file changed, 17 insertions(+), 3 deletions(-)<br>
<br>
diff --git a/linux-user/syscall.c b/linux-user/syscall.c<br>
index 5542c40bc0..9bb9c70783 100644<br>
--- a/linux-user/syscall.c<br>
+++ b/linux-user/syscall.c<br>
@@ -3089,6 +3089,13 @@ static void target_to_host_low_high(abi_ulong tlow,<=
br>
=C2=A0 =C2=A0 =C2=A0*hhigh =3D (off &gt;&gt; HOST_LONG_BITS / 2) &gt;&gt; H=
OST_LONG_BITS / 2;<br>
=C2=A0}<br>
<br>
+/*<br>
+ * A zero-length vector is handed to the host so that the syscall is still=
<br>
+ * issued: the kernel validates the file descriptor before it looks at the=
<br>
+ * vector.=C2=A0 Nothing is ever written to it.<br>
+ */<br>
+static struct iovec empty_iovec;<br>
+<br>
=C2=A0static struct iovec *lock_iovec(int type, abi_ulong target_addr,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0abi_ulong count, int copy)<br>
=C2=A0{<br>
@@ -3100,8 +3107,13 @@ static struct iovec *lock_iovec(int type, abi_ulong =
target_addr,<br>
=C2=A0 =C2=A0 =C2=A0bool bad_address =3D false;<br>
<br>
=C2=A0 =C2=A0 =C2=A0if (count =3D=3D 0) {<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 errno =3D 0;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 return NULL;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 /*<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* There is nothing to lock, but returnin=
g an error would skip the<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* syscall: readv(fd, NULL, 0) on a write=
-only descriptor fails with<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* EBADF in the kernel, and succeeds when=
 the descriptor is fine, so<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* only the host syscall can produce the =
right answer.<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*/<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 return &amp;empty_iovec;<br>
=C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0 =C2=A0if (count &gt; IOV_MAX) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0errno =3D EINVAL;<br>
@@ -3197,7 +3209,9 @@ static void unlock_iovec(struct iovec *vec, abi_ulong=
 target_addr,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0unlock_user(target_vec, target_addr, 0);<=
br>
=C2=A0 =C2=A0 =C2=A0}<br>
<br>
-=C2=A0 =C2=A0 g_free(vec);<br>
+=C2=A0 =C2=A0 if (vec !=3D &amp;empty_iovec) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 g_free(vec);<br>
+=C2=A0 =C2=A0 }<br>
=C2=A0}<br>
<br>
=C2=A0static inline int target_to_host_sock_type(int *type)<br><br><div dat=
a-smartmail=3D"gmail_signature">TAKANO Mitsuhiro &lt;<a href=3D"mailto:taka=
no32@gmail.com" target=3D"_blank">takano32@gmail.com</a>&gt;</div></div>

--0000000000006476f00663500d71--

