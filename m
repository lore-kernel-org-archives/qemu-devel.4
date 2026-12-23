Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0A22606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 17:02:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yblSmUtJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgPj2-0003qI-3n; Wed, 23 Dec 2026 12:02:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xgPig-0003hn-K7
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 12:01:50 -0500
Received: from mail-oi1-x230.google.com ([2607:f8b0:4864:20::230])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xgPib-0000YD-BI
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 12:01:39 -0500
Received: by mail-oi1-x230.google.com with SMTP id
 5614622812f47-55650fe1f0dso1153663b6e.2
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 09:01:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798045282; cv=none;
 d=google.com; s=arc-20260327;
 b=DgIFLpAwZD0SjUwVVH1Z7GAxYdNlkFTdbxAO72H2syxcPQfhf0t3zgbBdyXdv0gW3o
 2MVgaX9qzFsr+5QO6kZDxZePhCEzIgkoQSWnVK8md/X9TvHc8HOn+ZWDxMWcLty5+Dnz
 BxS8sW+THEJHMNeAcSX79DDKSxqZkT6MJuWj8XXTmvMffSHty3RcMy3lsDdkxD4vkYVE
 ux/fw70ujvhKtYJ8o8+GWdtr64lOzbhts9ExOf8xCVhQULPd8ZMLVuCFqBNCUh6k4hhQ
 Qitf9ZdfBx2FVbwS+6O5snLOuI4jdUoah6Gb0QKzsJ1amErCY5+cQraAxbDhEZM/zOjd
 yozQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=sX0eZUSas+J6WutxmwKkWnX4Vc54ekBRRaVO0KmXc/U=;
 fh=/lSRyL5j7O2mVhz9wwvRMq4ZREHqRMk9c2qbr85O+TI=;
 b=ayKqe4fQvC8k+7kL1YjRVRWyqP8EfMgfK5LiSvAMs+knnIJBF1/K/DgOTnjTp3GiJZ
 FrTYZhngs4CzPaNzdpk2m5RnGxOCksE5PhLFYkPcG30ZyyM5igc6O8S5Ps+OQ2mq1h5A
 wWFTTyxgQiVfgzAbpPTs3rkF950AOm3nH4sXGp1bC/t2g8xUpELeXuxPeu2vatj3ZB3k
 NxglSNPB5yZksN9Y3ZVUyBlGB1ieOZnwCMb2pHG0h2P2o1x4F1rBMVtcygSVrKRdEzNF
 aTzjdGd0iSfKD9M4BDsx4MyHj1YHezkDJG72BkRc+S8FodWJ8RtgwCKRveUcMjY0AVvC
 MZrw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798045282; x=1798650082; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=sX0eZUSas+J6WutxmwKkWnX4Vc54ekBRRaVO0KmXc/U=;
 b=yblSmUtJpvvHDHUekLoPujLghpurRjDq8z4L+wOj2qlDpf04EQl5oFurZeQnIk9KYk
 LJ2rT5viF2hkjrdF7aBmk4OgD5RSvzU7pqRFSpjlVBrVROxRty7Wf5tmYLmmGxyR6iAz
 u+FMyVxParD2uQoT/qBIu0TopEX9hJdB9Y6pHZ1TuhiwueH43hX5j5xMf4pgVlsbSdhR
 H7Yp5DuW5PCeKAZjPfkA/C8C5znb+KJONZQI5Dj838CR2nv4WQoCHESX1V5SXMfigd/n
 RYodNIfbiqHeM+rWA2Ws52NR9nwLFAs1fE0XIVnS6mnQ+e6418V1k4xIohgsyONeq4Ky
 7ivA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798045282; x=1798650082;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=sX0eZUSas+J6WutxmwKkWnX4Vc54ekBRRaVO0KmXc/U=;
 b=mlxUkaNIK8aLomXTewrU0VBfTGv5Ab4248X0tHVgojq8lI+xlSa4xzs14EN4rIXMdZ
 PhBX3OmW7KaJ04P9yalcGBfnZ/UYcFeVfJILi7osEPgfh5vuEkrQ9aJCodRuabRYXcgK
 QCCEf06qasQ9TlUR7PBGKTrurM1uVsYm5NjMlzEhIzXXccbCLOlPzWZRQUGHtuj9eZ1R
 VH7NZzc6niphVDotx0kE6Wrk0yGITMwINvxzHXRREqzAWkImfto86Wbhb/E1AHZj2njc
 8B5gh+06xhA5o8eemrHsGLKQCzeVAuGl5HsCeppbORrDm+oM0HTxEVW1RBX67WWqgwZJ
 86dQ==
X-Gm-Message-State: AB4q+uEo+7g9QNDqks5GI1SALChQtuQ0hz3CG57iwTCMlxYBk9LwizKs
 9PpVNuNV6hnRzBNBtng0nQRHatXYmRfLXrzG4EMgHB+6iJoNqAVP6CN1PvEhuB2psOCFg/BHlgN
 K/gqKgSjGvYwXGhJvLAACf7qxov4+jOQHXc/P
X-Gm-Gg: AZFdTZe0As5eUqkElWlpXOpejOWoFKVyqFcGK/CFNeNivZoxEMMXLxbXAfqZJfcT60y
 80mgN8w+GSl432RpxzAl6CmT+6WkVVZqNCWFvKmaNe3jCN6fNEubT9R0Oltv395MpIkRC9v9iTK
 8y4nm8INuChqBzHU0YIlvhxdltcvoCPTTm/SqNNWQ0rFW/KxxoH0hPvVFTvpLlNoQwnVLYerqG8
 HfLSzS3Os5HKf++grfaRpWKaYFE6WTYgpOMFwId+dPBydqzyeRL3u7MZwILkZc/nAVynrQE0MFB
 FygOqjmATDWCkfvYNrT4zTuFtzKv1JkTHFhF+BlkKqEHmWx4KWiliuYqYpDpGOriG09WyeYukvK
 YJ/ENHOSK7MsYIqsgXqHBKt7Xv7lOrpuu15SxYhEvWEVvtOcdz69rXyJ3UpU=
X-Received: by 2002:a05:6808:444a:b0:573:8745:a980 with SMTP id
 5614622812f47-5899d9b63cdmr5634866b6e.64.1798045282110; Wed, 23 Dec 2026
 09:01:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: TAKANO Mitsuhiro <takano32@gmail.com>
Date: Thu, 24 Dec 2026 02:01:10 +0900
X-Gm-Features: Aa3M54rueEy9Xb-xRGeRg-dU67j-UmeLabGz03LG2B5BQJDRvmDvfcQrZkg6YDc
Message-ID: <CAG8L8Sr8b6qX2AAeYWEfxhYQF=dezOBmjVFRDyR-xKZZw3GnUQ@mail.gmail.com>
Subject: [PATCH 00/12] linux-user: resend the remaining patches on current
 master
To: qemu-devel@nongnu.org
Cc: Helge Deller <deller@gmx.de>, Laurent Vivier <laurent@vivier.eu>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?B?QWxleCBCZW5uw6ll?= <alex.bennee@linaro.org>, 
 Richard Henderson <richard.henderson@linaro.org>,
 Michael Tokarev <mjt@tls.msk.ru>, qemu-stable@nongnu.org
Content-Type: multipart/alternative; boundary="0000000000005490240663500af6"
Received-SPF: pass client-ip=2607:f8b0:4864:20::230;
 envelope-from=takano32@gmail.com; helo=mail-oi1-x230.google.com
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
X-Spam-Status: No, score=0.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000005490240663500af6
Content-Type: text/plain; charset="UTF-8"

Hi Helge,

as you asked, I checked which of my linux-user patches are missing from
current qemu master (096b0687e608) and rebased them onto it, all in one
series.  The 12 patches from your PULL v3 and the two NULL-buffer
patches are already in; this series is the rest.

Patches 1-10 were posted on 20 Dec as four single patches and two
3-patch series.  Nothing changed except rebasing: the test list in
tests/tcg/multiarch/meson.build moved, and patch 3 now applies after
the si_signo conversion.

Patches 11-12 are the readv/writev v2 from 26 Oct.  They are not in
master either and had no reply, so I included them at the end; please
drop them if you would rather handle them separately.

Michael: about Cc'ing qemu-stable only on some patches -- that was
inconsistent on my side.  These are all bug fixes, so I Cc'ed
qemu-stable on the whole series this time.

TAKANO Mitsuhiro (12):
  linux-user: convert ipc_perm mode and __seq by their size
  linux-user/ppc: put the high word first in 32-bit semid64_ds
  linux-user/mips: convert SI_TIMER, SI_MESGQ and SI_ASYNCIO
  linux-user: resend a signal that reaches a thread without a CPU
  linux-user: reject an oversized address in bind, connect and sendto
  linux-user: limit msg_namelen to a sockaddr_storage in sendmsg/recvmsg
  linux-user: allocate the control buffer of sendmsg/recvmsg on the heap
  linux-user: limit the address buffer to a sockaddr_storage
  linux-user: allocate the sched_*affinity mask on the heap
  linux-user: allocate the pollfd array of poll/ppoll on the heap
  linux-user: validate the fd for a zero-length readv/writev
  tests/tcg: check that a zero-length readv/writev validates the fd

base-commit: 096b0687e608d8b29fb16768af27c46bb4a44da1


TAKANO Mitsuhiro <takano32@gmail.com>

--0000000000005490240663500af6
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Hi Helge,<br>
<br>
as you asked, I checked which of my linux-user patches are missing from<br>
current qemu master (096b0687e608) and rebased them onto it, all in one<br>
series.=C2=A0 The 12 patches from your PULL v3 and the two NULL-buffer<br>
patches are already in; this series is the rest.<br>
<br>
Patches 1-10 were posted on 20 Dec as four single patches and two<br>
3-patch series.=C2=A0 Nothing changed except rebasing: the test list in<br>
tests/tcg/multiarch/meson.build moved, and patch 3 now applies after<br>
the si_signo conversion.<br>
<br>
Patches 11-12 are the readv/writev v2 from 26 Oct.=C2=A0 They are not in<br=
>
master either and had no reply, so I included them at the end; please<br>
drop them if you would rather handle them separately.<br>
<br>
Michael: about Cc&#39;ing qemu-stable only on some patches -- that was<br>
inconsistent on my side.=C2=A0 These are all bug fixes, so I Cc&#39;ed<br>
qemu-stable on the whole series this time.<br>
<br>
TAKANO Mitsuhiro (12):<br>
=C2=A0 linux-user: convert ipc_perm mode and __seq by their size<br>
=C2=A0 linux-user/ppc: put the high word first in 32-bit semid64_ds<br>
=C2=A0 linux-user/mips: convert SI_TIMER, SI_MESGQ and SI_ASYNCIO<br>
=C2=A0 linux-user: resend a signal that reaches a thread without a CPU<br>
=C2=A0 linux-user: reject an oversized address in bind, connect and sendto<=
br>
=C2=A0 linux-user: limit msg_namelen to a sockaddr_storage in sendmsg/recvm=
sg<br>
=C2=A0 linux-user: allocate the control buffer of sendmsg/recvmsg on the he=
ap<br>
=C2=A0 linux-user: limit the address buffer to a sockaddr_storage<br>
=C2=A0 linux-user: allocate the sched_*affinity mask on the heap<br>
=C2=A0 linux-user: allocate the pollfd array of poll/ppoll on the heap<br>
=C2=A0 linux-user: validate the fd for a zero-length readv/writev<br>
=C2=A0 tests/tcg: check that a zero-length readv/writev validates the fd<br=
>
<br>
base-commit: 096b0687e608d8b29fb16768af27c46bb4a44da1<br>
<br><br><div data-smartmail=3D"gmail_signature">TAKANO Mitsuhiro &lt;<a hre=
f=3D"mailto:takano32@gmail.com" target=3D"_blank">takano32@gmail.com</a>&gt=
;</div></div>

--0000000000005490240663500af6--

