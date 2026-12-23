Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA31E606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 17:04:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fLKy1bse
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgPl0-00055z-VT; Wed, 23 Dec 2026 12:04:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xgPjB-0003wo-1t
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 12:02:13 -0500
Received: from mail-oi1-x22e.google.com ([2607:f8b0:4864:20::22e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xgPj6-0006F7-RV
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 12:02:12 -0500
Received: by mail-oi1-x22e.google.com with SMTP id
 5614622812f47-5863053fbfdso1270528b6e.1
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 09:02:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798045325; cv=none;
 d=google.com; s=arc-20260327;
 b=iPrNUsWxUtt9YEPAyNzQlBgS39tkG82LcfAf5vu2PPP18GFHbZZLCGkknLhURjuUaB
 52Y62xEho1El7u9k6lTQ0DcmXLDaCpUYP8+jRD9vaQzpjKq2T2ZORk3z+18nbNf9O36N
 1AMWTqscX5qn4BUnidnnUUFJdw4JCIGsrik1L3M2m30ixs7KCU0p+sH4CNmMXOviV8ht
 ttRjyB+QVnlNmwclb8ukDhxBLuNn9sWhj8fV9xdZ+X1liqB5Kz9sbTOaCaFMmSu16udu
 W+zBQK+AvX+lV31n3H/Tn6V1Qemx4EEBlSoD5Qg2LzLMzlQ0Ud6PuwLMEPYgUHawYKo3
 fMxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=7qDmBNWs3G7HDIh+nEUhqp4FT7EPwnLRrWWj7FVo2LQ=;
 fh=/lSRyL5j7O2mVhz9wwvRMq4ZREHqRMk9c2qbr85O+TI=;
 b=RgPDF9bHMWNxZAIOug2kFfT9uJBUQtZrHznZ5EapgANNn88yBoz0AMCSuPR+qqqFy7
 tdU8YZqy5ukLAb4kwlQFnR6z3O8hjYr+RjW8fvcYLAN/8SyqUScA4OjpWqTnVCvdqoY+
 PtpvT0IImOAJQM2hp3gCrGklqPD+VVrMr1nQ09YPFXMtHoam0bFM7h93eb5FRnNNk45r
 oXZz4f8PKGugSCnL8hujbV/N1Bi0c1IN8GQobguSWcmEvqzuhcdHKHQmjH2mTq2JZw1o
 z/a+lY/k0pQgbNLmCpuAag7tQI5SezRA8l8t+zhmOlaRSyXZ/nN2BVxn2Yov30BsqYbg
 gICg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798045325; x=1798650125; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=7qDmBNWs3G7HDIh+nEUhqp4FT7EPwnLRrWWj7FVo2LQ=;
 b=fLKy1bse6udavvnSp9skIwv1hehyLvtGZNMfKP8ul5BtXgWohP1+yYFvs71NIxTEwo
 1gyTZ2DS5zb7kQFEZ1+pC7cDx91YyR8obVmfWTfQBo7pJOszM6RBb4h5osYWDZrd+7tc
 TuaMSIq/TaDWuumX+5cik7lqcwoVb4bCN+eyHeq+sGQBC2Vlryqeb7odWB6/6L2OIRPk
 yWcFvLaNBH1R2usylWXfzLvmQnOxfCiM38bKf6Yvjwm6QU43mKrmh7DMoMPlA8m5LtWq
 wgyQpq9YnASHCQXe82aofN3xjMqBhkp6+qaiHP6LzYyIE8vTFSKpzPDyvGW27TYR1d3H
 +tXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798045325; x=1798650125;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=7qDmBNWs3G7HDIh+nEUhqp4FT7EPwnLRrWWj7FVo2LQ=;
 b=VNjCEnQdSE8GZRC8uTL98oV3yrnobMG19EMROxK5QHgPaZxOktMOqHZVvJARfBEnKG
 8bcVguBN72WKx1OzNaAGIesigKt41LmW29Im+PcA6MEgVuooN76M6qGnqUYzqPMzvt5E
 TCx0E/5G6xUymwxXd7P5ChYOuse0ocBfse/79GOIhoQkEX94cAn8qnsdCtWurG9KCEMj
 q4yLDDgZUlnfBo80KSSY5ZYisddOimluIyqZQR3KbH6pCUX1UZytp9GAEpz4TFdxsX9O
 TKvbHbf6zQ0mjUoG/qzNybEfAcR73yCT0gbQ+DeVZaH9msis//oAbO+KbCW4AckRTXo0
 mKaA==
X-Gm-Message-State: AB4q+uFRG8K2aYIiLkV361Yp5C11Y7Id6ubfR5PWVZIsM/YnSa8Slo31
 /cW/dHz6+AdS4PyWsDtKVG8f8OZd1O4cjaiZzS5v0F8yaS6wxNjh1XxrFS9wgN+0IvoOxApML3I
 RfPAoJ9mYqHYM+LeRP91GJvCNrAxgEZH4yVvH
X-Gm-Gg: AZFdTZdq6vEOOZTx79Q3YWw6iCskGeXtGzpUiKcAhCX85OokcB83avrNkJCOTd3X7bS
 gP9fQcubuf/OC6rYMRPWn494XRywQZdcJqGufT52c871tuCPh7E4B9X2DcFCfzw5Wshg8qtxY5A
 Xxr3RGm/TbqJtxbwetc4AhRPUihniGiXdr79ErEuleDQhJaeMWuo6diNtevWCW7uN8+QaobIve6
 o9OJey+z+gkG+pgSCsFNsNM7hmJRHQPYoe2G+DnZUtI3N5kOcvzO3dfwafAloZ4HY97Apq0D61L
 1VbhcR7bUN9a+lbSbqCDaXqST3hnDeHR5a11MnrKhzLfDzUy03av8y2pTDGerFKFogAwz7Oa4SM
 USupsQs3WauXnvGkwlC1DFSfCv7KlmXAEBjeBoH70idMws3ClJgv0hxucDwhq3IE4zTOKe43O9n
 ks19kZWQ==
X-Received: by 2002:a05:6808:2205:b0:583:4345:a13f with SMTP id
 5614622812f47-5899cdb9cdcmr5531109b6e.32.1798045324984; Wed, 23 Dec 2026
 09:02:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: TAKANO Mitsuhiro <takano32@gmail.com>
Date: Thu, 24 Dec 2026 02:01:53 +0900
X-Gm-Features: Aa3M54pAj35GmVp-RaXF3c_Hq47mml4eMLF72tdHpXkPeoJ3n1XUNkT15sEpZt0
Message-ID: <CAG8L8Sq_A3Vu-zLjF+w+iOpnsBKpWJJqUCGZ=2SjRSDr+twGLQ@mail.gmail.com>
Subject: [PATCH 09/12] linux-user: allocate the sched_*affinity mask on the
 heap
To: qemu-devel@nongnu.org
Cc: Helge Deller <deller@gmx.de>, Laurent Vivier <laurent@vivier.eu>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?B?QWxleCBCZW5uw6ll?= <alex.bennee@linaro.org>, 
 Richard Henderson <richard.henderson@linaro.org>,
 Michael Tokarev <mjt@tls.msk.ru>, qemu-stable@nongnu.org
Content-Type: multipart/alternative; boundary="000000000000e2ca100663500c09"
Received-SPF: pass client-ip=2607:f8b0:4864:20::22e;
 envelope-from=takano32@gmail.com; helo=mail-oi1-x22e.google.com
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

--000000000000e2ca100663500c09
Content-Type: text/plain; charset="UTF-8"

sched_getaffinity and sched_setaffinity allocate a mask of the guest's
length on the stack, so a large length crashes QEMU.  The kernel only
uses as many bytes as a CPU mask needs.  Allocate the mask with
g_try_malloc0() instead, and fail with ENOMEM if that fails.

AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
 linux-user/syscall.c                      | 15 ++++++++++-----
 tests/tcg/multiarch/linux/linux-big-len.c | 10 ++++++++++
 2 files changed, 20 insertions(+), 5 deletions(-)

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index 763925c4ae..9f3f89897f 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -12174,7 +12174,7 @@ static abi_long do_syscall1(CPUArchState *cpu_env,
int num, abi_long arg1,
     case TARGET_NR_sched_getaffinity:
         {
             unsigned int mask_size;
-            unsigned long *mask;
+            g_autofree unsigned long *mask = NULL;

             /*
              * sched_getaffinity needs multiples of ulong, so need to take
@@ -12185,8 +12185,10 @@ static abi_long do_syscall1(CPUArchState *cpu_env,
int num, abi_long arg1,
             }
             mask_size = (arg2 + (sizeof(*mask) - 1)) & ~(sizeof(*mask) -
1);

-            mask = alloca(mask_size);
-            memset(mask, 0, mask_size);
+            mask = g_try_malloc0(mask_size);
+            if (mask_size && !mask) {
+                return -TARGET_ENOMEM;
+            }
             ret = get_errno(sys_sched_getaffinity(arg1, mask_size, mask));

             if (!is_error(ret)) {
@@ -12214,7 +12216,7 @@ static abi_long do_syscall1(CPUArchState *cpu_env,
int num, abi_long arg1,
     case TARGET_NR_sched_setaffinity:
         {
             unsigned int mask_size;
-            unsigned long *mask;
+            g_autofree unsigned long *mask = NULL;

             /*
              * sched_setaffinity needs multiples of ulong, so need to take
@@ -12224,7 +12226,10 @@ static abi_long do_syscall1(CPUArchState *cpu_env,
int num, abi_long arg1,
                 return -TARGET_EINVAL;
             }
             mask_size = (arg2 + (sizeof(*mask) - 1)) & ~(sizeof(*mask) -
1);
-            mask = alloca(mask_size);
+            mask = g_try_malloc0(mask_size);
+            if (mask_size && !mask) {
+                return -TARGET_ENOMEM;
+            }

             ret = target_to_host_cpu_mask(mask, mask_size, arg3, arg2);
             if (ret) {
diff --git a/tests/tcg/multiarch/linux/linux-big-len.c
b/tests/tcg/multiarch/linux/linux-big-len.c
index d0c9019b43..b8f6190b3b 100644
--- a/tests/tcg/multiarch/linux/linux-big-len.c
+++ b/tests/tcg/multiarch/linux/linux-big-len.c
@@ -4,8 +4,10 @@
  *
  * SPDX-License-Identifier: GPL-2.0-or-later
  */
+#define _GNU_SOURCE
 #include <assert.h>
 #include <errno.h>
+#include <sched.h>
 #include <stdlib.h>
 #include <sys/mman.h>
 #include <sys/socket.h>
@@ -31,6 +33,13 @@ static void test_sockaddr_len(void *buf)
     close(sv[1]);
 }

+static void test_affinity_len(void *buf)
+{
+    /* The kernel only uses the bytes that a CPU mask needs. */
+    assert(sched_getaffinity(0, BIG_LEN, buf) == 0);
+    assert(sched_setaffinity(0, BIG_LEN, buf) == 0);
+}
+
 int main(void)
 {
     void *buf;
@@ -39,5 +48,6 @@ int main(void)
                MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
     assert(buf != MAP_FAILED);
     test_sockaddr_len(buf);
+    test_affinity_len(buf);
     return EXIT_SUCCESS;
 }

TAKANO Mitsuhiro <takano32@gmail.com>

--000000000000e2ca100663500c09
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">sched_getaffinity and sched_setaffinity allocate a mask o=
f the guest&#39;s<br>
length on the stack, so a large length crashes QEMU.=C2=A0 The kernel only<=
br>
uses as many bytes as a CPU mask needs.=C2=A0 Allocate the mask with<br>
g_try_malloc0() instead, and fail with ENOMEM if that fails.<br>
<br>
AI-used-for: code, tests<br>
Signed-off-by: TAKANO Mitsuhiro &lt;<a href=3D"mailto:takano32@gmail.com" t=
arget=3D"_blank" rel=3D"noreferrer">takano32@gmail.com</a>&gt;<br>
---<br>
=C2=A0linux-user/syscall.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 | 15 ++++++++++-----<br>
=C2=A0tests/tcg/multiarch/linux/linux-big-len.c | 10 ++++++++++<br>
=C2=A02 files changed, 20 insertions(+), 5 deletions(-)<br>
<br>
diff --git a/linux-user/syscall.c b/linux-user/syscall.c<br>
index 763925c4ae..9f3f89897f 100644<br>
--- a/linux-user/syscall.c<br>
+++ b/linux-user/syscall.c<br>
@@ -12174,7 +12174,7 @@ static abi_long do_syscall1(CPUArchState *cpu_env, =
int num, abi_long arg1,<br>
=C2=A0 =C2=A0 =C2=A0case TARGET_NR_sched_getaffinity:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0unsigned int mask_size;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 unsigned long *mask;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 g_autofree unsigned long *mask =
=3D NULL;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/*<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * sched_getaffinity needs =
multiples of ulong, so need to take<br>
@@ -12185,8 +12185,10 @@ static abi_long do_syscall1(CPUArchState *cpu_env,=
 int num, abi_long arg1,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0mask_size =3D (arg2 + (size=
of(*mask) - 1)) &amp; ~(sizeof(*mask) - 1);<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 mask =3D alloca(mask_size);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 memset(mask, 0, mask_size);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 mask =3D g_try_malloc0(mask_size=
);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (mask_size &amp;&amp; !mask) =
{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return -TARGET_ENO=
MEM;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D get_errno(sys_sched=
_getaffinity(arg1, mask_size, mask));<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!is_error(ret)) {<br>
@@ -12214,7 +12216,7 @@ static abi_long do_syscall1(CPUArchState *cpu_env, =
int num, abi_long arg1,<br>
=C2=A0 =C2=A0 =C2=A0case TARGET_NR_sched_setaffinity:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0unsigned int mask_size;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 unsigned long *mask;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 g_autofree unsigned long *mask =
=3D NULL;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/*<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * sched_setaffinity needs =
multiples of ulong, so need to take<br>
@@ -12224,7 +12226,10 @@ static abi_long do_syscall1(CPUArchState *cpu_env,=
 int num, abi_long arg1,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return -TARGE=
T_EINVAL;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0mask_size =3D (arg2 + (size=
of(*mask) - 1)) &amp; ~(sizeof(*mask) - 1);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 mask =3D alloca(mask_size);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 mask =3D g_try_malloc0(mask_size=
);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (mask_size &amp;&amp; !mask) =
{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return -TARGET_ENO=
MEM;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D target_to_host_cpu_=
mask(mask, mask_size, arg3, arg2);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (ret) {<br>
diff --git a/tests/tcg/multiarch/linux/linux-big-len.c b/tests/tcg/multiarc=
h/linux/linux-big-len.c<br>
index d0c9019b43..b8f6190b3b 100644<br>
--- a/tests/tcg/multiarch/linux/linux-big-len.c<br>
+++ b/tests/tcg/multiarch/linux/linux-big-len.c<br>
@@ -4,8 +4,10 @@<br>
=C2=A0 *<br>
=C2=A0 * SPDX-License-Identifier: GPL-2.0-or-later<br>
=C2=A0 */<br>
+#define _GNU_SOURCE<br>
=C2=A0#include &lt;assert.h&gt;<br>
=C2=A0#include &lt;errno.h&gt;<br>
+#include &lt;sched.h&gt;<br>
=C2=A0#include &lt;stdlib.h&gt;<br>
=C2=A0#include &lt;sys/mman.h&gt;<br>
=C2=A0#include &lt;sys/socket.h&gt;<br>
@@ -31,6 +33,13 @@ static void test_sockaddr_len(void *buf)<br>
=C2=A0 =C2=A0 =C2=A0close(sv[1]);<br>
=C2=A0}<br>
<br>
+static void test_affinity_len(void *buf)<br>
+{<br>
+=C2=A0 =C2=A0 /* The kernel only uses the bytes that a CPU mask needs. */<=
br>
+=C2=A0 =C2=A0 assert(sched_getaffinity(0, BIG_LEN, buf) =3D=3D 0);<br>
+=C2=A0 =C2=A0 assert(sched_setaffinity(0, BIG_LEN, buf) =3D=3D 0);<br>
+}<br>
+<br>
=C2=A0int main(void)<br>
=C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0void *buf;<br>
@@ -39,5 +48,6 @@ int main(void)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 MAP_PRIVATE | MAP_A=
NONYMOUS, -1, 0);<br>
=C2=A0 =C2=A0 =C2=A0assert(buf !=3D MAP_FAILED);<br>
=C2=A0 =C2=A0 =C2=A0test_sockaddr_len(buf);<br>
+=C2=A0 =C2=A0 test_affinity_len(buf);<br>
=C2=A0 =C2=A0 =C2=A0return EXIT_SUCCESS;<br>
=C2=A0}<br><br><div data-smartmail=3D"gmail_signature">TAKANO Mitsuhiro &lt=
;<a href=3D"mailto:takano32@gmail.com" target=3D"_blank">takano32@gmail.com=
</a>&gt;</div></div>

--000000000000e2ca100663500c09--

