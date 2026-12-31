Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92C0C606A683
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 09:36:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=XQGx5l/y
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjCZl-0004KO-JE; Thu, 31 Dec 2026 04:36:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@gmx.de>) id 1xjCZk-0004KE-NJ
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 04:36:00 -0500
Received: from mout.gmx.net ([212.227.15.15])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@gmx.de>) id 1xjCZi-0004IU-PQ
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 04:36:00 -0500
DKIM2-Signature: i=1; m=1; t=1798709756; mf=PGRlbGxlckBnbXguZGU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=; d=gmx.de;
 s=s31663417:rsa-sha256:KKgp4OUGakvik932Bo4sTCVUip5b
 N1ph/z0jTgVSJgEY7QYA+cD8vUJmwfer8kOVSvtgjKtzmgv0+154sk51KQ5xd3YtU3JGzaU5+23
 j1s+u8dw64FMOUzpWMnfF9mslskKPnPUQkOk0QGW5EpwKUp6ugJmk7W7nNCYbnkfzbCNuBPCZF6
 BbmYHJzGh7x9KNSa5kVtbn9Pd0rZviOJOjYuSqq7ZJbvMmmTWaHGnDZfSbGDEWoFqr052CEvNnQ
 CZzFDu5YMLsRk2922RscxrcmuvACk2eRDMH2CVnL6ywbxQjHhe7ZIeQel2gPRhVDDCIrXebO9Db
 5V0HrG9RQ4R5uw==;
Message-Instance: m=1; h=sha256: RB9kVOSG6AeUFj6GZM0g8tnz61m9MyjmHb/pibmRtUs=:
 F6S1bVW+sNSmqJy74IhOtgg6mW4dYXyeq09lDA71OD0=, sha512:
 l6yj2s5lKsJ2y9eFwG02Lggav4Y34Q7tzoEhQ2pkJTlENr8wneqrSHaNEDkevfmUNCi8B+BBzE34If3h3EDObA==:
 cf44QFE9HXRoSNfasbN3BGbhV0UKgCoczq5XXKbxQMyhd/zX2fhLz6oLD8ckB5PoJ6dKXPGIekqTr8csYMvCCA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1798709753; x=1799314553; i=deller@gmx.de;
 bh=F6S1bVW+sNSmqJy74IhOtgg6mW4dYXyeq09lDA71OD0=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=XQGx5l/yqKZn2MLcejjLw9cmJtglyLcEujvBRiL8JNWxeMSTAxea+rt28nO+jaFN
 fpiwoKzK78MSuFsDx0JBOykwpFaFkbzUOnpuQ2rsI7Nn/3hDBX2bSzk9j9bSu9Yi+
 ujCTFfi/7oRatBGE9bjNBe7Rq/wnMUepN0mEE9snUAMonYPefsvOpIMeeuyHcoOVR
 N7vJOFmM8M/a2VM2O8Kf+XKH0VBv8CS6PE9+r2FhmnZfVZm/7Ultn+UDtSOevupMG
 72IBl4Ilid5B5digXVNpPPT8UaA3dmPB1Ab3vB2Cl258dlO555ec7qFZwXwCiydmG
 EpeVW9pz3WRiu8zczw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1N1fis-1yTZuy43vk-00u388; Thu, 31
 Dec 2026 10:35:53 +0100
Message-ID: <ea846fc6-117c-4d08-b103-daa0301cd172@gmx.de>
Date: Thu, 31 Dec 2026 10:35:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL v3 00/18] Linux user updates
To: Michael Tokarev <mjt@tls.msk.ru>, TAKANO Mitsuhiro <takano32@gmail.com>,
 qemu-devel@nongnu.org
Cc: Laurent Vivier <laurent@vivier.eu>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>, qemu-stable@nongnu.org
References: <20261220175217.13751-1-deller@kernel.org>
 <cb7ad3f2-d074-4a9f-b31b-e24accc383b4@tls.msk.ru>
 <179856431368.2535422.894450792550683833@gmail.com>
 <d1a85629-60f3-4d33-ac09-511da7e09957@tls.msk.ru>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <d1a85629-60f3-4d33-ac09-511da7e09957@tls.msk.ru>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:myvGT9wrpS/sc0V7QtZMDmdoJM8bKfaaJL4ZjVoEXSm13/+bAiF
 QGQSYBtmGgUlpDC0DHFjCiuCH+LbRVMtPci2+37AHC7FyQmEfwfw7nXEgzzlAVDf9rb5xDB
 qP7/KeRZAdzfjtcrmjxEnLtAp5Y3JqZYSgRH/HobmZnjj3pyu3QB/CIlBvqweLL8mY2SUXU
 WYNSNYNFh7MU+c2EhMWeg==
UI-OutboundReport: notjunk:1;M01:P0:CMo+g3LKPJI=;SNTm/xRuX4gJ6F1C5drSKypulGW
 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
 4dPfNej3ImAosMadcr514lNdkt8cPrX4pk6QgmED9y5PidXDuhUH/0Glwb8qMDfYpoCEt4jPy
 qG3jq3BkBlVyzvDhXTiOy0Ka8cjGXrPxT7sXGb1rBLDPNv6lhLUVWW4mlSSwLHkdzkqr3eSJB
 GF4OTNLdM5qQ/xZig/7afBAMt0AabGIl07hqUGscdzkIFJr7qO4t9IqrIRZ+ZDFtRTbTqVbe2
 8JP8Z5Xns1AOQ5avwqyhm484zpham8TttCXLdx76cWLttMZ53OYO0s4aQ+wGCVXVzB9izd3wC
 UWsw2mT44RFkEC/4y29eaVwf7vDb87qaWFimOyi/r+oCfWhXy9dd4jM49dgif1ja5apbLLaBT
 SWYwJHEqqPvO47CaNlmdMomkuIiRsC4XXb5/CAm7yif5o+QLJmS80IuIyJ8tPbDdbT5SlDSX+
 1DKiWmE9qozuJAI+xyLnjst9TkKhEmP3KoLCvRr/BxCWx+p1GKlkGJU8DnLiQzrSHyQwiNC3t
 iDDdlld0H2+WmP43Xe2MnXNduSjAnJQI2xfcqjc8rUTQpn+Ely3d7uwEY/iZukIrMs1qPo2xk
 Xroavxi7khQ5lKf0OPvL0nG4B3M6qIkdliVlAf3UMo8ZE0U7x1nSrrCjcZBbYCSYXUa8TwtDG
 xgrV7Nbu9jl/ecp9zD28Sc/biH837loyJNRCVv9kIlqAiAY0C5+fU9mqLd+2nUr6RpzoBC10b
 kAYbe3hjvFy+Nz1J5Y/RTJDlWs2pAMbxfHpnxEtHWYn+mOiY/8aBCTmLy+Nmge61Nr46sj3R9
 Osi3Wsg8QlWVqYwraHwknzXbj7oGLsUy674N+0Tgp2QNy5szZWl1DjvzvYL6aA+kR9OkSTAzY
 htCVFrNNnihjssgMp7dBXG8XVxMTYlbWHUFwupOXuljVtw9ZXtzrC1Q9xC/07aQN9iI64ZPJ8
 TFsUZQCnuWBiHhJvya+7//Z4PAorbhZSOyqNHbUNP0kWtcN+w9CgvuF7ibhw7q7shlT3WnVxL
 5QtxCT6i5Q+9+43MVred8QaPjn6IGpxEjCTrUcjV/jPBAfZM22hji9TpDEwnw9rFZ0DkLX/zM
 GY8DEFznnklDpM/A7zHQfq4zLwrE+Xs4q6zQkBN4zzU50G8KAxKLSzkqEaKR3KLOuqNrXqvSb
 Yi8IdzNkOKfA/P7iCYqN0RLMxU3K/mJsJMk9Q4jTcZLp8KDmhIYHqPNr3Ru0XuDtwt+G9tU6U
 nfEOkvCxcOnhTUEM613/oxCgcaFG0Vs/9zNpgemBKaN6sfOko64W1c0b4L6/RWMoWWSiyAN2e
 pU0mXNrRikO6vfT7gdjxkHs8R5iRD5FC/wT2WPfCAXJB4+gyjUX/WZ4LcQw33wRl1+f0rQxjs
 LDrPofhgBfvxFrTxUkVPhuOSz4OWUHuhpmy4R23LxGlLU+fNPfhsQDAJqOkDpL6LaDn1tteIP
 TWvRUdykYPcD+f3kKon+FIJ6r5wSIx/Sj8Jxp/4qrC9XYLo3LnXQXnhvxb0WpkzhQfYCRg4RX
 SGvc8pA/4Zn82Oc7IyXNp2dHpVKrr+Jk3yHVMdDfiI08nqt6Qi5/MqEJjcsiHOLOXW8+5dYgY
 aXJ/uWm4WW2xeP09DE+3w/VcuHpa79SQBJ+4XV19c5Wav4wg1D4VzMFHByYF1PZ7WNHAjdSBA
 6/liGKs0Am5hGJfjKT1qK7F3IxNE9wYfqWIpXdezAZmuM+n/NIXJBO7OV0XxpE5pcDfZp0FDC
 oMlT3z2SR2043Or86YYb4WnhfPzd/hq/bQpMDbbGaXwV1UIryFfgRYAMB+IkOIURo92cfGgZ/
 7Zk3U88kVfpKAp7wVG9CxFt+eJ3GYxIFnnLFFwJAck80/SyWKg3GY/28rg0SFF58fplEXoVqy
 CH4WEHiKrfxNJp3hKkT7xZ0ZZodyMAXjjFdVrM5gRmDV1z7Gk8uDa/a+zTeY5QdeIXQvZZMLo
 X6bZv6OAYEdZyEhvxFsjZFGEFuY20IkgklWatPdN9c3h1rY25CgMk1ZZ/FT+rQrRh2qIuP1b6
 9OcIkJKsUpnqOlk62KbA1UX6Gi/pGNCXBEs/gIetqKXuaXGgra3ZAIvMJN/cyAXAS51X5xhMk
 1eQJWpmYaadS+DS7EjmEoB4D+t4aQgV2pjUaFIqYZ3B18CRxFiERfgvObib7BZQFXpH5ZjFmE
 YYCI7giA97J/cbXU/AiehSLW/z5E0W9spojVTCRbtQRPIknLbL1TY/+evdbRWlQ/bCQpoM4jX
 TY+9vb/XwsMBMr/pLVjkWVmBRU8WoQ6I89TZbyp4fmFum7jiegu5DJHqmzYtApu7o7KS79lUs
 9LVOeyr91t5dTEXctvFh2UzZi661xNibfuSBgPnNQnJbWshVnbaMET3XVe23sMLVMKkRHUdRr
 n1ZGyNjtGs7RaqLi9Sf3fFnA3hXvBgMBcqEaPsVsA9waTTl1HwJkndYaja7/UEEbvX9L7j5Rq
 hapzfuP/xBuIyvtWQztBWISApWk4zwpvRMIWgil+gevQPQDEkLvDHNm1EEwSH1RfqmQh27OPw
 5b8BAzQIxAXkPnUoXGNrVgbumEmvKcaOCXXcEARr2dA77Nm4sc6cLHmtKKQUovHTuYymTuZFv
 d02j+lliRSSFCMbDppKY54iM+UIDnVc/YcytK+AHe5Hor5Ve0vtnQY58TLladF4LIE8C9XTLf
 mP6kyDA6bPh5xypqbN/QOzBz3i4sy6yLsCs4yg7XzzzCgJtZuyx5pxBq2YLkfGr/r/nUNHiaN
 WC1juIZxaD+NaRseU+7WIgWrwqkdCxdidzokMRG5M40h8be+9DO4VhRvnz7wFqU0b8oIhbiDP
 pHd05huZ3KAKPYOBwRUcwv2MKFj1ek3kc3A9TceI4j9MOxWtpTezeGkP7NCcO2jxiiq/KusqL
 z3wum9WUtnj3gveR9HIp4olLvLIhPpTOw8DxPYBEt49XN4fcKiMIPzfBrsmxrX3u9MFTF7l2x
 OssdHDu32FME+Jglq+eLAxertobnzjzj78EaU9JVPTNgy2sd+HL1vbCawFrDXWXjHemnHaXER
 6hRCF2WSV8cvBZhHUFVrWLLe18JnYqwnjm/KGkuncmZCTsjlsz7bIPjuCdZkzhGf7xS7vdTpw
 Pt79ERYdyYFnNtrpIsS4GeLGpjyAUCi0x+G24CdROAp1kZzAwTlkofTQkpGZhgdnK71aqR4dK
 dPapDEihMy863Uj1qQTkHsxb2DwcNeYQSGpE0fo3EoQ3M4QoImIDKH2jFycVFzIaozuaD5e4d
 ONNl6JhJqw5FM+1nhogDJFRAUnRqonVTGtZ07y0+b6+JekBXkNP6/RSiTWPH24sLIimv0Fuze
 WywuToGOnPYsX0/pExOLyHKcywDSuG4F9TwsJyhXEJd5Ahqg2sPEChXmF6YZ4SUeq4GQBXctu
 hFL+6z8I07d9J0E0I2ZfGf8GZsEZUoaZIfeVjAB6htqUT+wMRt3
Received-SPF: pass client-ip=212.227.15.15; envelope-from=deller@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/31/26 03:00, Michael Tokarev wrote:
> On 12/29/26 20:11, TAKANO Mitsuhiro wrote:
>> Hi Michael,
>>
>> the two that carry Cc: qemu-stable are the ones where I had checked
>> which release introduced the bug while writing them: the
>> getsockopt(SO_RCVTIMEO) regression (08dc3e240fc0) and the 32-bit
>> msqid_ds layout (9e3df3019d21), both introduced in v11.1.0.
>>
>> For the rest I had only the Fixes: commit and no release check, and I
>> did not want to tag on a guess.=C2=A0 I have checked now:
>=20
> There's nothing wrong with adding Cc: stable when you have Fixes: commit
> but haven't checked which releases has that commit - I'll check on apply=
.
>=20
> It's worse to not mark some change as good to have in stable series when
> it is actually needed there.
>=20
>> - SIOCGIFCONF (059c2f2cd773) has been broken since v0.15.0 (2011),
>> =C2=A0=C2=A0 pidfd_send_signal and si_signo (cc054c6f139c) since v7.2.0=
, and
>> =C2=A0=C2=A0 mprotect (7bdc1acc249b) and mremap (4c13048e02d9) since v8=
.1.0.
>> - The setsockopt filter length check (f57d419241e7) goes back to
>> =C2=A0=C2=A0 v1.7.0.
>> - msgsnd, msgrcv and the setsockopt argument check (01b2aaf181d) have
>> =C2=A0=C2=A0 no Fixes: commit; that code is older than the current rele=
ases.=C2=A0 The
>> =C2=A0=C2=A0 *_STAT_ANY support and the second mremap check (b3046aed21=
d) are new
>> =C2=A0=C2=A0 in this pull.
>>
>> So there is nothing I want to hold back: please pick up whichever ones
>> you think belong in stable.=C2=A0 That is fine with me.
>=20
> Heh.=C2=A0 And this is the most tricky one: I can't "think" about which =
belongs
> to where, because for this, I need real expertise in every subsystem, ev=
ery
> part of qemu, which I can't have due to my limited brain capacity :)
> And this is why tagging stable patches is essential - when you change
> something in an area of your expertise, you're in a much better position
> to decide if this fix needs to be back-ported or not.=C2=A0 The rest is =
more
> mechanical, but the first step is to understand which changes should
> trigger an attention for the stable series.
In the case of linux-user, I think you should backport all patches,
unless they give build failures or test failures in the stable series.

Helge

