Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A52DF606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 21:56:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=BRuazOHy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xifAf-0005ET-Jy; Tue, 29 Dec 2026 16:55:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@gmx.de>) id 1xifAU-0005D2-7q
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 16:55:43 -0500
Received: from mout.gmx.net ([212.227.17.22])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@gmx.de>) id 1xifAR-0004ZY-QH
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 16:55:41 -0500
DKIM2-Signature: i=1; m=1; t=1798581337; mf=PGRlbGxlckBnbXguZGU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=; d=gmx.de;
 s=s31663417:rsa-sha256:SXeb7ETbCzuSPdOYNQegNuTUZuoW
 odXz8MitC3HlbiN8ugQPsCqbOa0HruDso4PSQF/obJKbNXRk0lDENMoHlRtg9XjjeVOmkld5/Of
 m3ddV7sTNG3OddqjdhELiu2q3+9tNnY7N+FI7hRFVC1Ask0Ye+j01CiJg34fSRy0iZElpa5ANaI
 HRayYw8YZZdO0pXNPS+O5JJDoRmjFfIvhV1ccUdspmShB4870bufiabDvD3m5agVkaIKrPhfg/V
 J6s9xrPSNGl+l0EdysDKU8fzMNVihQcUuxrum1HWpXn9E0h2fgRtX+jmp8IrVpHYJUv64mpplRt
 rvm4Q8AD8Z1jkg==;
Message-Instance: m=1; h=sha256: SkgNAbZLi8ywzUYrIWFX6Iv0N67KWxVRBhssUcfA0/M=:
 7UtRzl4QFe6uzmqwNqsuBF0rgE/hbHgy1O73oUCDleQ=, sha512:
 SNcDub0ENHytCA6JzGnbYgqpbqb5pCio+DotSy6FECuWacgqxI+vWbs+Q9wkrOzi8/5ImPbHpDSrPPOX9K7z5g==:
 bdng83QubtuygSxAFiBqBqCt0oWKoHA1E1X1bfxTRTCNKRIB7gEZGzW8VCz7I0w6DihVu+odihfALbWXuMDgHA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1798581335; x=1799186135; i=deller@gmx.de;
 bh=7UtRzl4QFe6uzmqwNqsuBF0rgE/hbHgy1O73oUCDleQ=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=BRuazOHy1Xv3pX3Hi/2zITmYWizVKj0B6W8pkzwOynPADmmIiCwjpzA9pFaRBG2+
 gMoeg0g+6oSBQb9JPTZVH1i3nbGKAYmVFMRqUZyDE4tMS0YPauVau8FYeWYpYVAaH
 kIp/PFt12mwwfbjemKRG8E8ijrWo9u5FYUTERzokI9ZUXIKLiqbF5cH3rMd4q2z3W
 quNgzJFkK7beiEQRxmvr4qwScF4xFL/VnKYZ+fJR6ati5Woo436ufzpGWrDEhlHHb
 bVv1kuEAXUowBY67pG2O8VOosA45JXiVe0ksh5WTg4M83Qk2MM475sxRy5oyxzpCN
 bddh5GBsGzraNxvYlg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1N7zBb-1yNHIT3K79-018Bs9; Tue, 29
 Dec 2026 22:55:34 +0100
Message-ID: <a1ef74b6-a2cc-4cd6-890d-dcf68f86d709@gmx.de>
Date: Tue, 29 Dec 2026 22:55:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 0/7] LSI53c895 HP-UX fixes
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@mailo.com>,
 Helge Deller <deller@kernel.org>, qemu-devel@nongnu.org
Cc: Fabiano Rosas <farosas@suse.de>, Alexander Bulekov <alxndr@bu.edu>,
 Stefan Hajnoczi <stefanha@redhat.com>, Fam Zheng <fam@euphon.net>,
 Paolo Bonzini <pbonzini@redhat.com>, Darren Kenny <darren.kenny@oracle.com>,
 Laurent Vivier <lvivier@redhat.com>
References: <20261229203750.48144-1-deller@kernel.org>
 <9731c425-0bb8-46a1-a09c-f9993a679008@mailo.com>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <9731c425-0bb8-46a1-a09c-f9993a679008@mailo.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:udn2KVJuv5p0Jn6ugRmsSEC/MEt1WxK63w3NK28wonnPUao2/Cj
 G2X5EdFjGHyKQvba5BryHOOWT52mWtZJgBGJASDwdCzgjTdSnBkACT3enYKcxCzfdm43Ih5
 dYZbCSHY+GfNB6XG5535/lQzDLFehTbd52VY6bEDuvfZXUh8nzQU6lDHLHiVKkmB1isYKUp
 SNQg+n2w1nbxtib+OsH2g==
UI-OutboundReport: notjunk:1;M01:P0:f2P7Rv2J5+o=;mfRIDV5JiXO3LxPdFifpjU/ILLz
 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
Received-SPF: pass client-ip=212.227.17.22; envelope-from=deller@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Philippe,

On 12/29/26 22:44, Philippe Mathieu-Daud=C3=A9 wrote:
> On 29/12/26 21:37, Helge Deller wrote:
>> From: Helge Deller <deller@gmx.de>
>>
>> The following changes since commit 9e77297ebc3c0c8aeb1d29b3d8b57d846d67=
34e7:
>>
>> =C2=A0=C2=A0 Merge tag 'pull-tcg-20261229' of https://gitlab.com/rth768=
0/qemu into staging (2026-12-29 22:54:47 +1100)
>>
>> are available in the Git repository at:
>>
>> =C2=A0=C2=A0 https://github.com/hdeller/qemu-hppa.git tags/lsi53c895-hp=
ux-fixes-pull-request
>>
>> for you to fetch changes up to fdb9d001deefc1529f7441680f94da1ac59ed3b9=
:
>>
>> =C2=A0=C2=A0 tests/qtest/lsi53c895a: Test SFBR, STIME1 and ISTAT0.SRST =
(2026-12-29 21:30:44 +0100)
>>
>> ----------------------------------------------------------------
>> lsi53c895 HP-UX fixes
>>
>> Two fixes for the lsi53c895 driver which were found while testing
>> HP-UX and MPE on the parisc target.
>=20
> Sorry if I misunderstood, I thought you asked me to merge that
Oh, sorry! We probably really misunderstood us.

I'm fine with any solution, either if you merge it through your tree,
or if Richard or someone pulls it directly into upstream.

> (now merged so no need for that anymore).

Please let us be clear here.
Do I understand you correctly now, that YOU merged it now into some of you=
r trees,
so this (my) pull request can be ignored?

Helge

