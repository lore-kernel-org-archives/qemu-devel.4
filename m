Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73A0D606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 17:08:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B8D/9Pre
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgPlu-0006a7-Ez; Wed, 23 Dec 2026 12:05:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xgPjI-00040G-Vw
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 12:02:22 -0500
Received: from mail-oa1-x2d.google.com ([2001:4860:4864:20::2d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xgPjG-0006Sn-VH
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 12:02:20 -0500
Received: by mail-oa1-x2d.google.com with SMTP id
 586e51a60fabf-483c607ccb4so1259769fac.0
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 09:02:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798045338; cv=none;
 d=google.com; s=arc-20260327;
 b=XmfCnETzQAAFl8mBokjM3ibdGn3EEYiLLnzUtkGUlfozQzW6/VAnsvojSuCysi/YtC
 n+G7xsoz6ZB5wPxBeex4B6vj1KWYJZku4YJWjZTAZ9R7fi2kr9bzYSWIQFPrZXp1317h
 MyM/QotZnxDWiLg1Dwq9cUx5Sq4nGD5YE8BtL9tiSpFZQqavRjkfz3fTa4DxwBTYKCao
 wKGtGuEwzFGO2WicmAO1i2t5d+m2hqHAi73uHIJKaRQv6Z2jVJEWDvzVIbM5wn9AO0Uu
 bxViu7VfYkXezG174JaESjNdUjW3TiK//EJyg9GWUWa8Kg9riayQXJxkzGcbi7vec3w7
 Fk7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=2rBUeUjQRW5J+etFSdah0ONJNDzTRn2Lhdz0ZDJok2E=;
 fh=/lSRyL5j7O2mVhz9wwvRMq4ZREHqRMk9c2qbr85O+TI=;
 b=VmaW8QNbwpUB083xZo+WEk2BopnSJn80NSWZEvyZs5oDkst9c3FrRLG1Fo02FhGFBD
 JyqUFT9ylVUMvDKovRwsN6EbVm7TNQJfPkhW0479MiguaMy7e64WUfij3W0HPLwEde5c
 mwlt+WCkriCRLJHW0uMM5uVE2dUoCP1vBRlk/xg7pit0PvRyCECnts+MN49nlv74g6RF
 5VnGxQQe+egGDl97CYBiPxpmSCWKiin8qI2T9PLcLZ+VLrh409p5v0OJ78KGRPQjbB2v
 Z5TXiD24VmSpImb0jp44nfge4iimva9IgAFFhSWIuEsOM/jggB4JJtck3QCUk9WRVUhj
 +jIg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798045338; x=1798650138; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=2rBUeUjQRW5J+etFSdah0ONJNDzTRn2Lhdz0ZDJok2E=;
 b=B8D/9PrecdKVsUCUl46w/G4i6ZrInnZlLbo2QpUB3nxFVt9mAbPYIey3uuHRznvtEw
 /vxY2YKRNGNtpRdHeOjjN74DnzeCIgh6gHbkkCNa3Ex/zj4aDtuwXtbarsYp3+MCzcGl
 k0uXBlIOL73RHdq+7uebWrDtvR9Sayy2JXCuZ5H+rB1UbA+4ecM6xrafEZo9lAhQa/AC
 mUsx8oeA6XSqqyy+NHnBp7/Xodhik2f+1UWCCWMATPsgu2MauCx12+Fi9AkAOOCHqaKz
 7j91qP3TZZYfo7GM1HOhrm39NtS/DDHNjLds9uRdb3ClzhLRwF14krZ1Zi5HoaMEA0FV
 PARA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798045338; x=1798650138;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=2rBUeUjQRW5J+etFSdah0ONJNDzTRn2Lhdz0ZDJok2E=;
 b=D4QdlbMK+3hLHbSZTdGOnUegmxaSFWUP9dYeb3r3bIX9+rV8bx1WoNUOo4hDocttLF
 TqJpFKw/HWb0Wt86gbBrpaNmdW826QJecJLidp0EPvJNQvV6CGH2ctGWLbEA3Rc5IBxd
 RkuKBPu6X8q+RVGGL3fynKksKsJcbcea2okzxQ65/kUq0INHyYlC3GOngwW+iuKsDVGC
 Mx+Onz3lKqY+M6ym3FYuAQHapYhq+YleL0ze7rr1RAFKRsmgLNjtNTp1Onl//Lb+Hubm
 PuGSe3W08sJeN36vJEZ2p6PYoV6EPt0rrnWCo2QqJAtrHPQ69H5IrdKaOW+S1zKSutH+
 KEQA==
X-Gm-Message-State: AB4q+uE/Har6pVpE4vDJBLo3CQnnSN6gqUdFkYJ2NYGiQe6VP05p4FWh
 5TGaL3kB5dn1qV0bwVXrQ/DlrxVDvoP0EJ64KsF3X1YY4e7KyDrAFVAYysc0Qpi4XdGea3r/0fc
 Qa95oK+DPovKbD8I/SSItA/WswG8OSZtLonTW
X-Gm-Gg: AZFdTZf+lqoAl67aa38r4d8rQUZuR2BUvqTiTdNUS3fTFU4xS4W9L2T5L4G+O0vWUIs
 dapGN+kAXjlOLnTe2VnbIijfhGsHU3wTgSdLEhTRY0olJpnNcfIPDFsRDr4prMTtzIyAqQGw2y2
 BhOUYFP8WljLcDl9F9BE9ExBSvR5qDFH04+R0cb9xE3Zk6oNFtuD+Q/3/Nx8H0Gh0EepnHRdFSR
 GHYu18gSXN4ETFVGl9ZCNPQJUYghT2AzAYqyzRc26iHnBT+ETIRs6vB6haGkGmOy85fRPbdDPCm
 dF8mJSrra9T87HtPolov+/CoAFr2iIPXsLs1qchZPJvUbbFYAoXXzaK6H7npmt13ucv4Pl5AGGx
 VXUD3FLoZ3DjRK0ldczo58L53x2dmR16RYU9dVhf7ZFWjWGqS2K4yK0iNOaw=
X-Received: by 2002:a05:6808:3094:b0:580:4df0:4646 with SMTP id
 5614622812f47-5899c7bbc9emr5225115b6e.18.1798045337601; Wed, 23 Dec 2026
 09:02:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: TAKANO Mitsuhiro <takano32@gmail.com>
Date: Thu, 24 Dec 2026 02:02:05 +0900
X-Gm-Features: Aa3M54rGKWsqCxGQNE4Psv9_mhwSHiOffRPz59BPNijcBHBxiE_eCJhvBgZ010o
Message-ID: <CAG8L8Spevog3h1XJLvXsjvyV860drz3o98kRO7ee229xB9y0Mg@mail.gmail.com>
Subject: [PATCH 12/12] tests/tcg: check that a zero-length readv/writev
 validates the fd
To: qemu-devel@nongnu.org
Cc: Helge Deller <deller@gmx.de>, Laurent Vivier <laurent@vivier.eu>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?B?QWxleCBCZW5uw6ll?= <alex.bennee@linaro.org>, 
 Richard Henderson <richard.henderson@linaro.org>,
 Michael Tokarev <mjt@tls.msk.ru>, qemu-stable@nongnu.org
Content-Type: multipart/alternative; boundary="000000000000a34abd0663500d63"
Received-SPF: pass client-ip=2001:4860:4864:20::2d;
 envelope-from=takano32@gmail.com; helo=mail-oa1-x2d.google.com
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

--000000000000a34abd0663500d63
Content-Type: text/plain; charset="UTF-8"

The kernel checks the file mode before it looks at the vector, so an
empty vector on a descriptor opened the wrong way has to fail with EBADF
rather than report a successful no-op.  Cover readv, writev and recvmsg,
including the usable descriptor cases, where the call has to return 0 or
the error of the socket instead.

Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
 .../multiarch/linux/linux-zero-len-iovec.c    | 56 +++++++++++++++++++
 tests/tcg/multiarch/meson.build               |  1 +
 2 files changed, 57 insertions(+)
 create mode 100644 tests/tcg/multiarch/linux/linux-zero-len-iovec.c

diff --git a/tests/tcg/multiarch/linux/linux-zero-len-iovec.c
b/tests/tcg/multiarch/linux/linux-zero-len-iovec.c
new file mode 100644
index 0000000000..79666dba88
--- /dev/null
+++ b/tests/tcg/multiarch/linux/linux-zero-len-iovec.c
@@ -0,0 +1,56 @@
+/*
+ * A zero-length readv()/writev()/recvmsg() still validates the file
+ * descriptor.
+ *
+ * The kernel checks the file mode before it looks at the vector, so an
+ * empty vector on a descriptor opened the wrong way fails with EBADF
+ * instead of returning 0.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+#define _GNU_SOURCE
+#include <assert.h>
+#include <errno.h>
+#include <fcntl.h>
+#include <stdlib.h>
+#include <sys/socket.h>
+#include <sys/uio.h>
+#include <unistd.h>
+
+int main(void)
+{
+    int ro = open("/dev/null", O_RDONLY);
+    int wo = open("/dev/null", O_WRONLY);
+    struct msghdr msg = { 0 };
+    int sv[2];
+
+    assert(ro >= 0);
+    assert(wo >= 0);
+
+    errno = 0;
+    assert(readv(wo, NULL, 0) == -1 && errno == EBADF);
+    errno = 0;
+    assert(writev(ro, NULL, 0) == -1 && errno == EBADF);
+
+    /* A closed descriptor is rejected all the same. */
+    close(wo);
+    errno = 0;
+    assert(readv(wo, NULL, 0) == -1 && errno == EBADF);
+
+    /* On a usable descriptor an empty vector is a successful no-op. */
+    assert(readv(ro, NULL, 0) == 0);
+
+    /* recvmsg() with an empty vector reaches the socket too. */
+    assert(socketpair(AF_UNIX, SOCK_DGRAM, 0, sv) == 0);
+    close(sv[0]);
+    msg.msg_iov = NULL;
+    msg.msg_iovlen = 0;
+    errno = 0;
+    assert(recvmsg(sv[0], &msg, 0) == -1 && errno == EBADF);
+    errno = 0;
+    assert(recvmsg(sv[1], &msg, MSG_DONTWAIT) == -1 && errno == EAGAIN);
+
+    close(sv[1]);
+    close(ro);
+    return EXIT_SUCCESS;
+}
diff --git a/tests/tcg/multiarch/meson.build
b/tests/tcg/multiarch/meson.build
index 946b77685f..5055ba44d5 100644
--- a/tests/tcg/multiarch/meson.build
+++ b/tests/tcg/multiarch/meson.build
@@ -72,6 +72,7 @@ tests += {
   multiarch/'linux/linux-sockopt-filter.c': {},
   multiarch/'linux/linux-sysv-stat-any.c': {},
   multiarch/'linux/linux-test.c': {},
+  multiarch/'linux/linux-zero-len-iovec.c': {},
   multiarch/'linux/proc-openat.c': {},
   multiarch/'linux/proc-openat2.c': {},
   multiarch/'linux/test-vma.c': {},

TAKANO Mitsuhiro <takano32@gmail.com>

--000000000000a34abd0663500d63
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">The kernel checks the file mode before it looks at the ve=
ctor, so an<br>
empty vector on a descriptor opened the wrong way has to fail with EBADF<br=
>
rather than report a successful no-op.=C2=A0 Cover readv, writev and recvms=
g,<br>
including the usable descriptor cases, where the call has to return 0 or<br=
>
the error of the socket instead.<br>
<br>
Signed-off-by: TAKANO Mitsuhiro &lt;<a href=3D"mailto:takano32@gmail.com" t=
arget=3D"_blank" rel=3D"noreferrer">takano32@gmail.com</a>&gt;<br>
---<br>
=C2=A0.../multiarch/linux/linux-zero-len-iovec.c=C2=A0 =C2=A0 | 56 ++++++++=
+++++++++++<br>
=C2=A0tests/tcg/multiarch/meson.build=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0|=C2=A0 1 +<br>
=C2=A02 files changed, 57 insertions(+)<br>
=C2=A0create mode 100644 tests/tcg/multiarch/linux/linux-zero-len-iovec.c<b=
r>
<br>
diff --git a/tests/tcg/multiarch/linux/linux-zero-len-iovec.c b/tests/tcg/m=
ultiarch/linux/linux-zero-len-iovec.c<br>
new file mode 100644<br>
index 0000000000..79666dba88<br>
--- /dev/null<br>
+++ b/tests/tcg/multiarch/linux/linux-zero-len-iovec.c<br>
@@ -0,0 +1,56 @@<br>
+/*<br>
+ * A zero-length readv()/writev()/recvmsg() still validates the file<br>
+ * descriptor.<br>
+ *<br>
+ * The kernel checks the file mode before it looks at the vector, so an<br=
>
+ * empty vector on a descriptor opened the wrong way fails with EBADF<br>
+ * instead of returning 0.<br>
+ *<br>
+ * SPDX-License-Identifier: GPL-2.0-or-later<br>
+ */<br>
+#define _GNU_SOURCE<br>
+#include &lt;assert.h&gt;<br>
+#include &lt;errno.h&gt;<br>
+#include &lt;fcntl.h&gt;<br>
+#include &lt;stdlib.h&gt;<br>
+#include &lt;sys/socket.h&gt;<br>
+#include &lt;sys/uio.h&gt;<br>
+#include &lt;unistd.h&gt;<br>
+<br>
+int main(void)<br>
+{<br>
+=C2=A0 =C2=A0 int ro =3D open(&quot;/dev/null&quot;, O_RDONLY);<br>
+=C2=A0 =C2=A0 int wo =3D open(&quot;/dev/null&quot;, O_WRONLY);<br>
+=C2=A0 =C2=A0 struct msghdr msg =3D { 0 };<br>
+=C2=A0 =C2=A0 int sv[2];<br>
+<br>
+=C2=A0 =C2=A0 assert(ro &gt;=3D 0);<br>
+=C2=A0 =C2=A0 assert(wo &gt;=3D 0);<br>
+<br>
+=C2=A0 =C2=A0 errno =3D 0;<br>
+=C2=A0 =C2=A0 assert(readv(wo, NULL, 0) =3D=3D -1 &amp;&amp; errno =3D=3D =
EBADF);<br>
+=C2=A0 =C2=A0 errno =3D 0;<br>
+=C2=A0 =C2=A0 assert(writev(ro, NULL, 0) =3D=3D -1 &amp;&amp; errno =3D=3D=
 EBADF);<br>
+<br>
+=C2=A0 =C2=A0 /* A closed descriptor is rejected all the same. */<br>
+=C2=A0 =C2=A0 close(wo);<br>
+=C2=A0 =C2=A0 errno =3D 0;<br>
+=C2=A0 =C2=A0 assert(readv(wo, NULL, 0) =3D=3D -1 &amp;&amp; errno =3D=3D =
EBADF);<br>
+<br>
+=C2=A0 =C2=A0 /* On a usable descriptor an empty vector is a successful no=
-op. */<br>
+=C2=A0 =C2=A0 assert(readv(ro, NULL, 0) =3D=3D 0);<br>
+<br>
+=C2=A0 =C2=A0 /* recvmsg() with an empty vector reaches the socket too. */=
<br>
+=C2=A0 =C2=A0 assert(socketpair(AF_UNIX, SOCK_DGRAM, 0, sv) =3D=3D 0);<br>
+=C2=A0 =C2=A0 close(sv[0]);<br>
+=C2=A0 =C2=A0 msg.msg_iov =3D NULL;<br>
+=C2=A0 =C2=A0 msg.msg_iovlen =3D 0;<br>
+=C2=A0 =C2=A0 errno =3D 0;<br>
+=C2=A0 =C2=A0 assert(recvmsg(sv[0], &amp;msg, 0) =3D=3D -1 &amp;&amp; errn=
o =3D=3D EBADF);<br>
+=C2=A0 =C2=A0 errno =3D 0;<br>
+=C2=A0 =C2=A0 assert(recvmsg(sv[1], &amp;msg, MSG_DONTWAIT) =3D=3D -1 &amp=
;&amp; errno =3D=3D EAGAIN);<br>
+<br>
+=C2=A0 =C2=A0 close(sv[1]);<br>
+=C2=A0 =C2=A0 close(ro);<br>
+=C2=A0 =C2=A0 return EXIT_SUCCESS;<br>
+}<br>
diff --git a/tests/tcg/multiarch/meson.build b/tests/tcg/multiarch/meson.bu=
ild<br>
index 946b77685f..5055ba44d5 100644<br>
--- a/tests/tcg/multiarch/meson.build<br>
+++ b/tests/tcg/multiarch/meson.build<br>
@@ -72,6 +72,7 @@ tests +=3D {<br>
=C2=A0 =C2=A0multiarch/&#39;linux/linux-sockopt-filter.c&#39;: {},<br>
=C2=A0 =C2=A0multiarch/&#39;linux/linux-sysv-stat-any.c&#39;: {},<br>
=C2=A0 =C2=A0multiarch/&#39;linux/linux-test.c&#39;: {},<br>
+=C2=A0 multiarch/&#39;linux/linux-zero-len-iovec.c&#39;: {},<br>
=C2=A0 =C2=A0multiarch/&#39;linux/proc-openat.c&#39;: {},<br>
=C2=A0 =C2=A0multiarch/&#39;linux/proc-openat2.c&#39;: {},<br>
=C2=A0 =C2=A0multiarch/&#39;linux/test-vma.c&#39;: {},<br><br><div data-sma=
rtmail=3D"gmail_signature">TAKANO Mitsuhiro &lt;<a href=3D"mailto:takano32@=
gmail.com" target=3D"_blank">takano32@gmail.com</a>&gt;</div></div>

--000000000000a34abd0663500d63--

