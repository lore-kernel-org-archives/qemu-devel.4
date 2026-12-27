Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95D3E606A31F
	for <qemu-devel@archiver.kernel.org>; Sun, 27 Dec 2026 21:33:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=akR0Mu5V
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhvrP-0004vs-SU; Sun, 27 Dec 2026 16:32:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@gmx.de>) id 1xhvrL-0004vd-Ra
 for qemu-devel@nongnu.org; Sun, 27 Dec 2026 16:32:55 -0500
Received: from mout.gmx.net ([212.227.15.18])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@gmx.de>) id 1xhvrJ-0007jc-Uq
 for qemu-devel@nongnu.org; Sun, 27 Dec 2026 16:32:55 -0500
DKIM2-Signature: i=1; m=1; t=1798407170; mf=PGRlbGxlckBnbXguZGU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=; d=gmx.de;
 s=s31663417:rsa-sha256:mfEqArrqc8F6ShBvVWO9eMdEaWYg
 L69WSPToZFGvLv+4pMF7vU9CjdRn7Iba/lNmvtAi86vKXW6t1VtGoVa7kEKNlDphldsWChEvpWN
 EM9csVtUfaxVrLf8kkPn4qPdWfOfyPSb6MMdcFpfX6fOJPs/OgsP+gvjpmYII6XoLNK6OW6bPx6
 2f/Nmg9VsOF4QCQtaoV32bggT+sGUI9ToqT8/x8/Eifkc0KCiGh0tv9xwUb1vZEcsfl60/3w2w/
 61cktQzR15XOqwjAezJIVf+/8AuKY9bPoyqZUkJEzSk4c6+zZQjUBPBUqcZyw6OKW/lcfmJYiXr
 YWJl+p4cIKZE1A==;
Message-Instance: m=1; h=sha256: Yk5wdCcjs2Fxkk0tuu5W2G6/705sLEjLVTANKw714g4=:
 6NH2NVJ8nFWuKEuseAjAOic2zooc0N0fnLG7qfKMlpU=, sha512:
 8KTyba27DAeGCHKsjBxlmiTNRlCap+vshw8F64n5rXj45ljcHPQERVPF1d9hua019llrdWKJmKIx6keLUJp6hw==:
 FbMrLLYvS0FwkEpzuMC68GB7uld7YTZJ1l5JqTpzoZkxmqnRX+3wrq0xl2L0Joj1skbUg1aTaLytC2lOtdrXGw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1798407170; x=1799011970; i=deller@gmx.de;
 bh=6NH2NVJ8nFWuKEuseAjAOic2zooc0N0fnLG7qfKMlpU=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=akR0Mu5Vb7GQKdPlmwKhMc5eeyvCI7xJTdLw7eRxA8Buf6TXUbaA7AhCl6cMYNcq
 8F02Y0USe5EEK6bpvkrvN8AUcmKZfSdQMubkaCWPUvU+MMZL7uBisNfrxNTR5hZfZ
 Or3CST0eTHNDChf66Yjoc9qHWQ9WfBJCPYp5P/nMUuTswmngTGgUJO6sTu72SPeoW
 FT84REHnYvfRMcfUvDIJcRUr5Pol5JXabPK4WBiAhHVrqgbrj2Cjp3AVXqNiAhxZa
 BV7kqZR7R10HV7an++aQ3Bj+0bPFZE2DjXjD/adKdW8LckON2eJRYS8cg9X68N2Ym
 m4Wvs/G5b40ZuwKEbA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MLR1V-1xzsW11kR9-00QX3c; Sun, 27
 Dec 2026 22:32:50 +0100
Message-ID: <c1862f9c-73f8-4195-bf2d-9b766746828c@gmx.de>
Date: Sun, 27 Dec 2026 22:32:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] linux-user: add SEM_STAT_ANY, MSG_STAT_ANY and
 SHM_STAT_ANY
To: Michael Tokarev <mjt@tls.msk.ru>, TAKANO Mitsuhiro <takano32@gmail.com>,
 qemu-devel@nongnu.org
Cc: Laurent Vivier <laurent@vivier.eu>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
References: <20261215145713.1171595-1-takano32@gmail.com>
 <c48d0cfa-5205-49a5-8a49-9670c2c532a3@tls.msk.ru>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <c48d0cfa-5205-49a5-8a49-9670c2c532a3@tls.msk.ru>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:hLszRLfKd+BbJxIYl4c81ICHBc8YB9FECLpgoVkPVWm22imoM2X
 L/e4TOMw1aVuZ6TKX9/sQFSFEmw+SboJ4xEfWbDMBmwOpPd+uANoOoxPnaw1hLciasTjezt
 jNV+/Atyi6ReYzHwEAo7iITEE9ZRaAfPMDZgthtH3JC3J3jlfHTPoG8lTdw0Qe6oKhi5je4
 rDJa5G0xRYvtX+WNMBjtA==
UI-OutboundReport: notjunk:1;M01:P0:0xey9qDZcYU=;jc+EFG0rBzwbWK9o59Eb+7Kpcp6
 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
 Fg8=
Received-SPF: pass client-ip=212.227.15.18; envelope-from=deller@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -30
X-Spam_score: -3.1
X-Spam_bar: ---
X-Spam_report: (-3.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_MSPIKE_H5=-1, RCVD_IN_MSPIKE_WL=-0.01, SPF_HELO_NONE=0.001,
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Michael,

Thanks for backporting!

On 12/26/26 13:06, Michael Tokarev wrote:
> On 12/15/26 17:57, TAKANO Mitsuhiro wrote:
>> semctl(), msgctl() and shmctl() have no case for the *_STAT_ANY command=
s
>> added in Linux 4.17, so they fall through to the default and return
>> EINVAL without calling the host.=C2=A0 These commands fill the same buf=
fer as
>> IPC_STAT and *_STAT.
>>
>> AI-used-for: code, tests
>> Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
>> ---
>> =C2=A0 linux-user/syscall.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0 3 +
>> =C2=A0 .../tcg/multiarch/linux/linux-sysv-stat-any.c | 113 ++++++++++++=
++++++
>> =C2=A0 tests/tcg/multiarch/meson.build=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0 1 +
>> =C2=A0 3 files changed, 117 insertions(+)
>> =C2=A0 create mode 100644 tests/tcg/multiarch/linux/linux-sysv-stat-any=
.c
>>
>> diff --git a/linux-user/syscall.c b/linux-user/syscall.c
>> index d2a6cfb4547..85f6bd70c30 100644
>> --- a/linux-user/syscall.c
>> +++ b/linux-user/syscall.c
>> @@ -4109,6 +4109,7 @@ static inline abi_long do_semctl(int semid, int s=
emnum, int cmd,
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 case IPC_STAT:
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 case IPC_SET:
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 case SEM_STAT:
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 case SEM_STAT_ANY:
>=20
> FWIW, here we've tab-vs-space difference, the resulting 'case' statement
> does not align with other 'case' statements.

I think I manually fixed up the identing before I applied that patch.
So, in master tree it should be correct.
 =20
> What's more interesting is that this change introduces regression with 1=
0.0.x
> on build-legacy job, for alpha and sh4 architectures:
>=20
> linux-sysv-stat-any: linux-sysv-stat-any.c:105: test: Assertion `idx !=
=3D -1' failed.

I built the testcase in a alpha chroot (with qemu git head), and did not f=
ace this
test failure ?
Any idea/tree to reproduce?

Helge

