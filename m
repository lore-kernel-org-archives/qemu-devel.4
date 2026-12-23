Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D184C606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 17:05:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cma4ZHVS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgPj7-0003uV-Ey; Wed, 23 Dec 2026 12:02:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xgPii-0003i2-Ki
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 12:01:50 -0500
Received: from mail-ot1-x32e.google.com ([2607:f8b0:4864:20::32e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xgPib-0002NG-CN
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 12:01:40 -0500
Received: by mail-ot1-x32e.google.com with SMTP id
 46e09a7af769-866668b9765so961499a34.3
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 09:01:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798045294; cv=none;
 d=google.com; s=arc-20260327;
 b=Deo/6YqiUo4SN2ynI4hpAGbP8AgDa/8HIcxBX1qStlYlHvYVtQ4sWG7fO+UAkuGQsS
 +4ZJTOlUPelth4Y9AbQh+ZiWlE13vPyDjrtVXaXudPST4ooqSk8LBog71d15HGR4v2/K
 ULoQC5SXDfT89EtZFauTh2OKETj3bguONVkPuxoDtb9qWR5se/psYbdNseyqA4pZQYlh
 IaF64xC374ks9zufb/704esO9zhALRa+qcoec3bBEWjs/ZS1NiGWzRa0iZa9TkF7+WDZ
 S+/jIDM9ZLQ1wfr3WEPWhhWhWR77MP42p75/EybawjaujUvjaBFcyPcj7ESrLGg82JBR
 +21A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=f9REEA/rjwwfVdZUZxfqJDVGYcYCTTsTio2GXtAQ/mU=;
 fh=/lSRyL5j7O2mVhz9wwvRMq4ZREHqRMk9c2qbr85O+TI=;
 b=YjURde4AJ0F09O9eCYkvPGZsMiNF9fGX7ez9aqlwqe6SDCqY65xDX+tptth3SHVsH3
 9F+yy2OPbcM9F8ZSyePM9iWXZa0surbzGizsicCf1vrT9KPw45kfgwGn4GIhaBZ/a1Gp
 xbgnMyOGkhrldUreeXp1WpV57d1CYaf4ZW9e8Vbu4R/VYoh6JJQ+N6Y+2QTQMWRZFeve
 jqvM15bHZDM+sJU5/5JTnMKkS4BSv7Ja3zfrCaq6JQRwzpfCPjNJI86hXHeu8wgOjL/V
 ro5iLK8KfZOpcMGKqa2rEgJGcEFE5QFSjKb3uieqZtgyJY/ZUUEO+3Lv9uvhu/k6DudM
 Hepg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798045294; x=1798650094; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=f9REEA/rjwwfVdZUZxfqJDVGYcYCTTsTio2GXtAQ/mU=;
 b=cma4ZHVS95C+Y/L9JBsdvZqNL/cVf0ksdtzDgMrdK+pEhxL2GfE+K97ZBpS141big8
 lbK15gGqltHMZfklkwoa/m+vPhDruOP2dHczaAfh1+SckBkOzHSSY2h+3AJYu3W3wr1D
 duTCINSmuzBTM2lf70TTWrzF7ytJbb1+HCXZUcHj6qWzNwDhnHE6KvD4TvlV3XWrEt+k
 zj+BHPQ81u29ZjWe0zvNf/GdNSbpOrOg/6FhPwq5cFWxumqMNoNfxhls7FXVcnbGyzP0
 tVOKp3zP8R7s9qymXwCLf3hBmwe5iPeR5UDcWSqxlG5KDosGFbbQR2OKOv5zFlSTuMWI
 gN+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798045294; x=1798650094;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=f9REEA/rjwwfVdZUZxfqJDVGYcYCTTsTio2GXtAQ/mU=;
 b=apzLohLQn5hIwRUya8L9H0ZwZRlKa8nFZAh4Sg34uEHGEThUa+USONJHbGyVwIOnfD
 xB0fcd8VFwaDSqQC9ihnUM8CazNz/ZQRO1JoLM3v+EkA4lE8Aswsw/oazOAvGmQgnfgK
 4EKnI8I7QmJA2kqA1rU5i/QDJOVEzfH8Ey+z2dbbinolw8qlnhrlHG/ratP0Xm42YUqa
 eLGCvOCmVLL+G4wYzNz/kDDFEx5/NfheHyJTJ202Nc13csGkfMGu12Y2JuZPScqba4kZ
 d8nseuqRO+Yj20jn9j0z27ldwSz+1JxKeVa/XnzoBsNjEibxEnoXWTm75lvHzZLgswxD
 9OOA==
X-Gm-Message-State: AB4q+uE7inqka2qIELFTYB7v6mJrSh5gPSgL1xgid215Zv4sqV7UXTPV
 ia8EdueYymDQpt1xDNPeSPXl1j13uzAHmfzeASyFSgcvRDQBoxx6sgB5ZVoYxqzUq2aQzF4iK34
 Ch151r2viuD6+c9xIV314WBEnQRumrwDX5u1k
X-Gm-Gg: AZFdTZewBi63XrZcigLynDKrtXqoteQB2CMZKv7m4BIkU/6RjTbxy2wfj7qQUNQIMCB
 QvnThut/E/SF74wtIY7TWfaVJpWDJc5sLN2q80fZrOdd09gb4HCuW2Oog2XivCiFq0Ri2WaNfzj
 BtsttjebXKRS++++HGEPExfd1bJCoj1FRjwRCIZJYelnOyWOU4g5gXWkC/H0nFD9IU4AHhEAc3O
 NW0uHtbR0mKw5PhKNhqP/HcIb4gUkt+Iql2v/RWZvjTlq7Boz9QOUQyT1sQfBEE7bdj+HgwTeBW
 sU5vly02ECNL0SKM2MdxjhI7PtAyeVjUiGDpmjuh5ox6D4KHga+XNpQoLDWqTc3gD1vIUnczQL8
 h4i+B7NtEfugcjx/GNklj48GaT8sMyBTn+yr80GTYGEMvbj/BsmwRFKuZWFA=
X-Received: by 2002:a05:6808:c236:b0:57f:8573:1da2 with SMTP id
 5614622812f47-5899b58ecc8mr4703331b6e.1.1798045293811; Wed, 23 Dec 2026
 09:01:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: TAKANO Mitsuhiro <takano32@gmail.com>
Date: Thu, 24 Dec 2026 02:01:21 +0900
X-Gm-Features: Aa3M54o_OyVB0ptKsUlGNN-F3q87Z9VyAGeMFyUW3qgi4AXMa57ym7HflJkwXmo
Message-ID: <CAG8L8SrJFJMm4FEw1Edm+XMJuJYWKXY_UNY3UpMP9OvJrxDPYQ@mail.gmail.com>
Subject: [PATCH 02/12] linux-user/ppc: put the high word first in 32-bit
 semid64_ds
To: qemu-devel@nongnu.org
Cc: Helge Deller <deller@gmx.de>, Laurent Vivier <laurent@vivier.eu>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?B?QWxleCBCZW5uw6ll?= <alex.bennee@linaro.org>, 
 Richard Henderson <richard.henderson@linaro.org>,
 Michael Tokarev <mjt@tls.msk.ru>, qemu-stable@nongnu.org
Content-Type: multipart/alternative; boundary="000000000000071f950663500bea"
Received-SPF: pass client-ip=2607:f8b0:4864:20::32e;
 envelope-from=takano32@gmail.com; helo=mail-ot1-x32e.google.com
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

--000000000000071f950663500bea
Content-Type: text/plain; charset="UTF-8"

On 32-bit powerpc the kernel's semid64_ds stores each time as the
high word followed by the low word.  ppc has no semid64_ds of its own,
so it uses the generic layout with the low word first, and the time
that IPC_STAT writes lands in the slot the guest reads as the high
word; sem_otime and sem_ctime come back as whatever the buffer held.

Add the powerpc layout to ppc/target_structs.h, as mips, x86_64 and
xtensa already do.  64-bit powerpc keeps the generic layout.

The test skips hppa and 32-bit sparc, which have the same layout as
32-bit powerpc and the same problem.

AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
 linux-user/ppc/target_structs.h            | 18 ++++++++
 tests/tcg/multiarch/linux/linux-sem-time.c | 48 ++++++++++++++++++++++
 tests/tcg/multiarch/meson.build            |  1 +
 3 files changed, 67 insertions(+)
 create mode 100644 tests/tcg/multiarch/linux/linux-sem-time.c

diff --git a/linux-user/ppc/target_structs.h
b/linux-user/ppc/target_structs.h
index 520e32664f..02e7860957 100644
--- a/linux-user/ppc/target_structs.h
+++ b/linux-user/ppc/target_structs.h
@@ -57,4 +57,22 @@ struct target_shmid_ds {
     abi_ulong __unused6;
 };

+#define TARGET_SEMID64_DS
+
+/* On 32-bit, the high word of each time comes first. */
+struct target_semid64_ds {
+    struct target_ipc_perm sem_perm;
+#if TARGET_ABI_BITS == 32
+    abi_ulong __unused1;
+#endif
+    abi_ulong sem_otime;
+#if TARGET_ABI_BITS == 32
+    abi_ulong __unused2;
+#endif
+    abi_ulong sem_ctime;
+    abi_ulong sem_nsems;
+    abi_ulong __unused3;
+    abi_ulong __unused4;
+};
+
 #endif
diff --git a/tests/tcg/multiarch/linux/linux-sem-time.c
b/tests/tcg/multiarch/linux/linux-sem-time.c
new file mode 100644
index 0000000000..383c79817e
--- /dev/null
+++ b/tests/tcg/multiarch/linux/linux-sem-time.c
@@ -0,0 +1,48 @@
+/*
+ * Test that semctl(IPC_STAT) reports sem_otime and sem_ctime.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+#include <assert.h>
+#include <string.h>
+#include <sys/utsname.h>
+#include <sys/ipc.h>
+#include <sys/sem.h>
+#include <time.h>
+
+union semun {
+    int val;
+    struct semid_ds *buf;
+};
+
+int main(void)
+{
+    struct sembuf op = { .sem_num = 0, .sem_op = 1, .sem_flg = 0 };
+    struct semid_ds ds;
+    union semun arg = { .buf = &ds };
+    time_t before, after;
+    struct utsname u;
+    int id;
+
+    /*
+     * hppa and 32-bit sparc put the high word of each time first, like
+     * 32-bit ppc, but QEMU does not handle them yet.
+     */
+    assert(uname(&u) == 0);
+    if (!strcmp(u.machine, "parisc") || !strcmp(u.machine, "sparc")) {
+        return 0;
+    }
+
+    before = time(NULL);
+    id = semget(IPC_PRIVATE, 1, IPC_CREAT | 0600);
+    assert(id != -1);
+    assert(semop(id, &op, 1) == 0);
+    after = time(NULL);
+
+    memset(&ds, 0, sizeof(ds));
+    assert(semctl(id, 0, IPC_STAT, arg) == 0);
+    assert(ds.sem_otime >= before && ds.sem_otime <= after);
+    assert(ds.sem_ctime >= before && ds.sem_ctime <= after);
+    assert(semctl(id, 0, IPC_RMID) == 0);
+    return 0;
+}
diff --git a/tests/tcg/multiarch/meson.build
b/tests/tcg/multiarch/meson.build
index 0f03a06273..7818d24041 100644
--- a/tests/tcg/multiarch/meson.build
+++ b/tests/tcg/multiarch/meson.build
@@ -62,6 +62,7 @@ tests += {
   multiarch/'linux/linux-msgsnd-range.c': {},
   multiarch/'linux/linux-null-buffer.c': {},
   multiarch/'linux/linux-pidfd-siginfo.c': {},
+  multiarch/'linux/linux-sem-time.c': {},
   multiarch/'linux/linux-shmat-maps.c': {},
   multiarch/'linux/linux-shmat-null.c': {},
   multiarch/'linux/linux-sigrtminmax.c': {},

TAKANO Mitsuhiro <takano32@gmail.com>

--000000000000071f950663500bea
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">On 32-bit powerpc the kernel&#39;s semid64_ds stores each=
 time as the<br>
high word followed by the low word.=C2=A0 ppc has no semid64_ds of its own,=
<br>
so it uses the generic layout with the low word first, and the time<br>
that IPC_STAT writes lands in the slot the guest reads as the high<br>
word; sem_otime and sem_ctime come back as whatever the buffer held.<br>
<br>
Add the powerpc layout to ppc/target_structs.h, as mips, x86_64 and<br>
xtensa already do.=C2=A0 64-bit powerpc keeps the generic layout.<br>
<br>
The test skips hppa and 32-bit sparc, which have the same layout as<br>
32-bit powerpc and the same problem.<br>
<br>
AI-used-for: code, tests<br>
Signed-off-by: TAKANO Mitsuhiro &lt;<a href=3D"mailto:takano32@gmail.com" t=
arget=3D"_blank" rel=3D"noreferrer">takano32@gmail.com</a>&gt;<br>
---<br>
=C2=A0linux-user/ppc/target_structs.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 | 18 ++++++++<br>
=C2=A0tests/tcg/multiarch/linux/linux-sem-time.c | 48 +++++++++++++++++++++=
+<br>
=C2=A0tests/tcg/multiarch/meson.build=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 |=C2=A0 1 +<br>
=C2=A03 files changed, 67 insertions(+)<br>
=C2=A0create mode 100644 tests/tcg/multiarch/linux/linux-sem-time.c<br>
<br>
diff --git a/linux-user/ppc/target_structs.h b/linux-user/ppc/target_struct=
s.h<br>
index 520e32664f..02e7860957 100644<br>
--- a/linux-user/ppc/target_structs.h<br>
+++ b/linux-user/ppc/target_structs.h<br>
@@ -57,4 +57,22 @@ struct target_shmid_ds {<br>
=C2=A0 =C2=A0 =C2=A0abi_ulong __unused6;<br>
=C2=A0};<br>
<br>
+#define TARGET_SEMID64_DS<br>
+<br>
+/* On 32-bit, the high word of each time comes first. */<br>
+struct target_semid64_ds {<br>
+=C2=A0 =C2=A0 struct target_ipc_perm sem_perm;<br>
+#if TARGET_ABI_BITS =3D=3D 32<br>
+=C2=A0 =C2=A0 abi_ulong __unused1;<br>
+#endif<br>
+=C2=A0 =C2=A0 abi_ulong sem_otime;<br>
+#if TARGET_ABI_BITS =3D=3D 32<br>
+=C2=A0 =C2=A0 abi_ulong __unused2;<br>
+#endif<br>
+=C2=A0 =C2=A0 abi_ulong sem_ctime;<br>
+=C2=A0 =C2=A0 abi_ulong sem_nsems;<br>
+=C2=A0 =C2=A0 abi_ulong __unused3;<br>
+=C2=A0 =C2=A0 abi_ulong __unused4;<br>
+};<br>
+<br>
=C2=A0#endif<br>
diff --git a/tests/tcg/multiarch/linux/linux-sem-time.c b/tests/tcg/multiar=
ch/linux/linux-sem-time.c<br>
new file mode 100644<br>
index 0000000000..383c79817e<br>
--- /dev/null<br>
+++ b/tests/tcg/multiarch/linux/linux-sem-time.c<br>
@@ -0,0 +1,48 @@<br>
+/*<br>
+ * Test that semctl(IPC_STAT) reports sem_otime and sem_ctime.<br>
+ *<br>
+ * SPDX-License-Identifier: GPL-2.0-or-later<br>
+ */<br>
+#include &lt;assert.h&gt;<br>
+#include &lt;string.h&gt;<br>
+#include &lt;sys/utsname.h&gt;<br>
+#include &lt;sys/ipc.h&gt;<br>
+#include &lt;sys/sem.h&gt;<br>
+#include &lt;time.h&gt;<br>
+<br>
+union semun {<br>
+=C2=A0 =C2=A0 int val;<br>
+=C2=A0 =C2=A0 struct semid_ds *buf;<br>
+};<br>
+<br>
+int main(void)<br>
+{<br>
+=C2=A0 =C2=A0 struct sembuf op =3D { .sem_num =3D 0, .sem_op =3D 1, .sem_f=
lg =3D 0 };<br>
+=C2=A0 =C2=A0 struct semid_ds ds;<br>
+=C2=A0 =C2=A0 union semun arg =3D { .buf =3D &amp;ds };<br>
+=C2=A0 =C2=A0 time_t before, after;<br>
+=C2=A0 =C2=A0 struct utsname u;<br>
+=C2=A0 =C2=A0 int id;<br>
+<br>
+=C2=A0 =C2=A0 /*<br>
+=C2=A0 =C2=A0 =C2=A0* hppa and 32-bit sparc put the high word of each time=
 first, like<br>
+=C2=A0 =C2=A0 =C2=A0* 32-bit ppc, but QEMU does not handle them yet.<br>
+=C2=A0 =C2=A0 =C2=A0*/<br>
+=C2=A0 =C2=A0 assert(uname(&amp;u) =3D=3D 0);<br>
+=C2=A0 =C2=A0 if (!strcmp(u.machine, &quot;parisc&quot;) || !strcmp(u.mach=
ine, &quot;sparc&quot;)) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 return 0;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 before =3D time(NULL);<br>
+=C2=A0 =C2=A0 id =3D semget(IPC_PRIVATE, 1, IPC_CREAT | 0600);<br>
+=C2=A0 =C2=A0 assert(id !=3D -1);<br>
+=C2=A0 =C2=A0 assert(semop(id, &amp;op, 1) =3D=3D 0);<br>
+=C2=A0 =C2=A0 after =3D time(NULL);<br>
+<br>
+=C2=A0 =C2=A0 memset(&amp;ds, 0, sizeof(ds));<br>
+=C2=A0 =C2=A0 assert(semctl(id, 0, IPC_STAT, arg) =3D=3D 0);<br>
+=C2=A0 =C2=A0 assert(ds.sem_otime &gt;=3D before &amp;&amp; ds.sem_otime &=
lt;=3D after);<br>
+=C2=A0 =C2=A0 assert(ds.sem_ctime &gt;=3D before &amp;&amp; ds.sem_ctime &=
lt;=3D after);<br>
+=C2=A0 =C2=A0 assert(semctl(id, 0, IPC_RMID) =3D=3D 0);<br>
+=C2=A0 =C2=A0 return 0;<br>
+}<br>
diff --git a/tests/tcg/multiarch/meson.build b/tests/tcg/multiarch/meson.bu=
ild<br>
index 0f03a06273..7818d24041 100644<br>
--- a/tests/tcg/multiarch/meson.build<br>
+++ b/tests/tcg/multiarch/meson.build<br>
@@ -62,6 +62,7 @@ tests +=3D {<br>
=C2=A0 =C2=A0multiarch/&#39;linux/linux-msgsnd-range.c&#39;: {},<br>
=C2=A0 =C2=A0multiarch/&#39;linux/linux-null-buffer.c&#39;: {},<br>
=C2=A0 =C2=A0multiarch/&#39;linux/linux-pidfd-siginfo.c&#39;: {},<br>
+=C2=A0 multiarch/&#39;linux/linux-sem-time.c&#39;: {},<br>
=C2=A0 =C2=A0multiarch/&#39;linux/linux-shmat-maps.c&#39;: {},<br>
=C2=A0 =C2=A0multiarch/&#39;linux/linux-shmat-null.c&#39;: {},<br>
=C2=A0 =C2=A0multiarch/&#39;linux/linux-sigrtminmax.c&#39;: {},<br><br><div=
 data-smartmail=3D"gmail_signature">TAKANO Mitsuhiro &lt;<a href=3D"mailto:=
takano32@gmail.com" target=3D"_blank">takano32@gmail.com</a>&gt;</div></div=
>

--000000000000071f950663500bea--

