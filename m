Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBF8B606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 12:11:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vsHiEjj7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiW2T-0007HJ-R0; Tue, 29 Dec 2026 07:10:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xiW2S-0007Gv-1g
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 07:10:48 -0500
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xiW2Q-0003j9-8r
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 07:10:47 -0500
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4efcbe2087dso4011707f8f.3
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 04:10:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798546242; x=1799151042; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ORpFjG+kZiv/EhT83sNJo2dg7QLMgTdr69CGqcRPlIw=;
 b=vsHiEjj74YnuAfdEQXPDDosxmZOMKm6JEf2sFKuSvnxupH8Q+XlQp56keVMJIbkPU4
 sPgcLXgxk9MyevI/Bnp7lBDLFeXczsPSne0/r/5/SNWdj+JYMNW+xebArk7IjhD7V5/3
 p7AKQToJcLEy0ZHyoxT8YWFMw4swjh27UfkP/+h1HHSswf+rdZvsyJ+DvG9HhqusGILN
 iINQlT0OVHGwOn0RNdJRSbOz96OKO0dqRNr9hWpc3ZFIwdhWOdr96RNzKDwZYJL9QcCZ
 fW/o4zrC3IPJdmciw4RHyEAsQRriWHp1y1uRnQ4tBkbe71MyYNMfbQGHq3KbYe1LcqxX
 UGGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798546242; x=1799151042;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ORpFjG+kZiv/EhT83sNJo2dg7QLMgTdr69CGqcRPlIw=;
 b=ijCV8eeLH05QO6UTy1zPnx3k9xAAk6WAKM4DiKtOdElV+bFzEs319HmjmW/xqPNRJj
 i0OT2M8JlXMBjUcC15laO1XUtGD+vFD4O4frYgl99Gg71eMh13VEhGAVi1I9LBMdIUJJ
 2/FM8NaDcVFGFPKGmwqAPoZYhxd4O6Ae5DzNjByKfXspnRS8tsGv3EijhWuPVJT6uNpg
 hRReBaPPGTSO6ywp0KmynIFcixof7EnZGd0wLZ34w8xxKLEcJ9wYM4/ynTGNvobd19Cn
 r3/9/wcX3SiAr8VYqPLxv/G4cTd/duXAs9KDWxYlCdseaPeoLDUe8FZxax0AHDaaLV+K
 9T+g==
X-Forwarded-Encrypted: i=1;
 AL+hErGt95NJJuFz0Oq79AXz9sW39j1k2zgxcy9NaiHK26amSQAnvufJvocXbo/qB6ZzpbB9QutYmd2qSFwV@nongnu.org
X-Gm-Message-State: AB4q+uEq8SsRzKOLZ3HjQeJK5NcdIsCz3AUIJblvZtqjPKrkA+Oy2NyO
 E9nLql13UUWYOYzP1X/KSOFJr3T6cgmv2KrFaaT3iFI0D+9XOtq95LVGNfTrpS1tu4M=
X-Gm-Gg: AZFdTZfLcZo2oKE7EZSBUYN5pl4tuMzZUp9aSMuiG5VyH/HjN95L//qtjHhJAWBsIIs
 aARedRW45YB4VaTlXbSK9tf5SbZNXiSGP2koVWC9y8k3NJzEpK/XTPU9mfWbpkV5F1cbOXJe9DR
 SrxF93ALhFfPCKBewOmyKpzF0z9jrBHC3nPlH9KP1pqSmvoYaA3ZzkxNIC1I8EPu6IUyCEQwB2d
 gK00WfBv4GVbELrp+0SzD8Q7vCDZT9ZqjesUopcdRV1gLEnc6y7Bm0cxuFpAadupbvhEa54Vx3F
 mdZarAAZeC0b8jRO6MzPFvk8khkzoAxhxuFM60usbaKo9NAemeBJxPYXMllRB93kWDf4IVpPV2a
 zHshyhEDNgKg5J/od8ZAFdYyJ7nKzmBz28E1+z3jXDw92fPrtFKbMCdTFEN8I28W4+K3C2VIKpR
 gr3hs4u8aEg9d9RjanHyaiwwSGhLIwBZEoeiUBwWBY0hxes48KoT8FaHmNHuKvpLzpxJik6wpF1
 w2RrIkq8shapUZA2FGnzd+ecxwE8FsQOHBRYJbQ7XfLsNogYLhT5NMvY4vWuZqBERgvwNXbNNk5
 HxlYfWPyvqaYMQJRlL5WOEvISgt+5l1s29kGFN+NywTJk/GHaISSdYcNjs2BqDAUOYqvXiQ=
X-Received: by 2002:a05:6000:601:b0:4f1:57c9:5b59 with SMTP id
 ffacd0b85a97d-4f157c95e1fmr19070370f8f.51.1798546241833; 
 Tue, 29 Dec 2026 04:10:41 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f14e68a5c3sm33976032f8f.3.2026.12.29.04.10.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 04:10:41 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id EC86D5F7A5;
 Tue, 29 Dec 2026 12:10:39 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Michael Tokarev <mjt@tls.msk.ru>
Cc: Helge Deller <deller@gmx.de>,  TAKANO Mitsuhiro <takano32@gmail.com>,
 qemu-devel@nongnu.org,  Laurent Vivier <laurent@vivier.eu>,  Pierrick
 Bouvier <pierrick.bouvier@oss.qualcomm.com>,  QEMU Stable
 <qemu-stable@nongnu.org>
Subject: Re: [PATCH] linux-user: do not write mtype when msgrcv fails
In-Reply-To: <224534b5-ce37-4d90-a08f-8a4b287e6ca9@tls.msk.ru> (Michael
 Tokarev's message of "Mon, 28 Dec 2026 10:11:17 +0300")
References: <20261215145557.1170687-1-takano32@gmail.com>
 <82605211-9211-4152-b9df-c95d2fcc95bb@tls.msk.ru>
 <2580b7a6-87d1-4bb3-9e78-f1866596d269@tls.msk.ru>
 <cee36cc8-3756-41ea-95ff-c8a08f7fe235@tls.msk.ru>
 <0dcff8df-53c0-450c-ba8c-c8efc2592953@gmx.de>
 <224534b5-ce37-4d90-a08f-8a4b287e6ca9@tls.msk.ru>
User-Agent: mu4e 1.14.5-pre3; emacs 30.1
Date: Tue, 29 Dec 2026 12:10:39 +0000
Message-ID: <87ik0cjni8.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::42c;
 envelope-from=alex.bennee@linaro.org; helo=mail-wr1-x42c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Michael Tokarev <mjt@tls.msk.ru> writes:

> On 12/28/26 01:56, Helge Deller wrote:
>
>> this hackish patch seems to fix it (for sparc64, copy&pasted here, incom=
plete!).
>> On sparc msgrcv() seems to be done via ipc() syscall:
>
>> diff --git a/linux-user/syscall.c b/linux-user/syscall.c
>> index 2308163d78..775cddb56d 100644
>> --- a/linux-user/syscall.c
>> +++ b/linux-user/syscall.c
>> @@ -4675,8 +4675,7 @@ static abi_long do_ipc(CPUArchState *cpu_env,
>>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ret =3D -TARGET_EFAULT;
>>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 break;
>>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0 }
>> -
>> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 ret =3D do_msgrcv(first, tswapal(tmp->msgp), second, =
tswapal(tmp->msgtyp), third);
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 ret =3D do_msgrcv(first, (unsigned long)tmp, (size_t)=
second, fifth, (int)third); // sparc_ipc
>
> Hmm.  So we apparently have long-standing issue with msgrcv on sparc64 and
> no one noticed..
>
> And I know how this change passed the tests: we do NOT run sparc64 tests
> anymore, at least not for linux-user, - apparently since makefile->meson
> tcg tests conversion.

It's because since e9206163d9d9 ("tests/tcg: Remove run-test-mmap-*") we
never had sparc specific Makefiles and just relied on multi-arch tests.
I guess that's why it got missed in the sweep during the conversion. The
compilers are available in the debian-all-test-cross container.

We should probably check if there where any other multi-arch test only
architectures we missed.


>
> Interesting.
>
> Anyway, I'm applying this change (with the failing test) to the today
> qemu stable releases, and there's some work to do still :)
>
> Thank you!
>
> /mjt

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

