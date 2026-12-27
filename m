Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB3AF606A685
	for <qemu-devel@archiver.kernel.org>; Sun, 27 Dec 2026 22:57:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=fWy7NPiQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhxAN-0002JU-Vg; Sun, 27 Dec 2026 17:56:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@gmx.de>) id 1xhxAK-0002J9-SP
 for qemu-devel@nongnu.org; Sun, 27 Dec 2026 17:56:38 -0500
Received: from mout.gmx.net ([212.227.15.18])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@gmx.de>) id 1xhxAH-0006Jg-Hh
 for qemu-devel@nongnu.org; Sun, 27 Dec 2026 17:56:36 -0500
DKIM2-Signature: i=1; m=1; t=1798412192; mf=PGRlbGxlckBnbXguZGU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=; d=gmx.de;
 s=s31663417:rsa-sha256:adeYxACPjN3R2YbKg1YgWLa9jFh0
 Kg6dCOaRjtF0t/ByYpgpRAno41/FEsDnZ2OzisgA5Ca5Zrg3B3wfxEg8QhsjsfOibFxm83zgw7f
 OJzPcwt9WfJe9dCXRKDnjxDxXXNO35/BnNXVB8bgnPG5uY2I/6nG+IkCBDRF5M33K/pI2RMC5Lm
 PPu6mge/L1zd17axuLej2AaUQWjvSHf0WIiYOpNybgISgDA6rMCXeNKaJ21Y043rlHaDo25kTM4
 FgtguESxqujcix2IHBmNSg/wHWrcG7QHiZ4nLzPiAslwFp54O9et15ga74rxnz8jFMeR//20nTM
 P9HtAD7Ix832SQ==;
Message-Instance: m=1; h=sha256: A8qVVcedgvIDjh4y9hBUOvO1BhvJjA+PqhxBZHN9dyc=:
 m3APw2pL61RfqLY12PspTsTpC+EVurJU0KP+pvVY14I=, sha512:
 Kdrl4c/cJtWhjFzK1YXP3csfWyi+Oi3NTQDY/Qv4mQGh6H2w30nP3WB+nWCsAKns95vLaOPYdjTjY0zuvd962Q==:
 iQXJUaghX3nw7Wwu/zMJ2E0+eQTuHjaWWEyAV5B4MNyOt1dl6j083mvIdFr7iiKwyXNb0HDufvb+C8WReATqfQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1798412188; x=1799016988; i=deller@gmx.de;
 bh=X/WD/wPEMDEUQNziXbEDBbg1ifhWKZlfSe4c4EuQH+Q=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=fWy7NPiQ82qNQECV5fq7dpjIr+uCiI3SO377E/7V+TWK4A8zSR3mjpIg7PPwKGRM
 CIUR56Yn2ybGY1Pt6lLspHA7C55SFEkFjF8AxXWa+OewtOxx/dMahEE9vO1P9QTdy
 +fNtVB06EdxFbcee18oNhlLYUGLgZj+ZkFPIwisNCK3ru0hCPpkFQeeStpnKnAT9K
 S8BpYNAXacynriPBvVyxbRTHwnQx/vMm+JCulZLPOWl58SIRpPrqX5d/6/Dw3AJ72
 wXVEzfqIycmBr9D6gPAuncxydC2hqAKnHf97va33TM/pHF6D0BMXatuiRTn5Mll0P
 V2res4NbYyCXJF3uug==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MiacH-1yDxnA0R0h-00njB2; Sun, 27
 Dec 2026 23:56:27 +0100
Message-ID: <0dcff8df-53c0-450c-ba8c-c8efc2592953@gmx.de>
Date: Sun, 27 Dec 2026 23:56:25 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] linux-user: do not write mtype when msgrcv fails
To: Michael Tokarev <mjt@tls.msk.ru>, TAKANO Mitsuhiro <takano32@gmail.com>,
 qemu-devel@nongnu.org
Cc: Laurent Vivier <laurent@vivier.eu>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 QEMU Stable <qemu-stable@nongnu.org>
References: <20261215145557.1170687-1-takano32@gmail.com>
 <82605211-9211-4152-b9df-c95d2fcc95bb@tls.msk.ru>
 <2580b7a6-87d1-4bb3-9e78-f1866596d269@tls.msk.ru>
 <cee36cc8-3756-41ea-95ff-c8a08f7fe235@tls.msk.ru>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <cee36cc8-3756-41ea-95ff-c8a08f7fe235@tls.msk.ru>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:IYk8lzfRaMHx3Hq2xLxm2Zcz1PPZH5OFiWzF1WeA346SmyX3LCa
 4Q+ZoGxRXX51dBG45JuTNLGMz0n9dIKbw8emvYYME1paWes9Z7zVyaDEE2k3ax+rQKDFOHz
 TjO+ujy4Lh529i2HGUvPvrMjPS9Wk4QhrW6BAQ4Z3JtQyoJll58TuvQ/q0Ae3lWa8mjOUQN
 1QIVuV5/mqvyltOzMrq3g==
UI-OutboundReport: notjunk:1;M01:P0:UG+wtXLjkW0=;LpFblwkc4FfRMmAvLIiqcYJnRC9
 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
 51IDIBjU6k6jbqzf3I/cg=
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
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/25/26 15:06, Michael Tokarev wrote:
> On 12/25/26 11:17, Michael Tokarev wrote:
> ..
>>> It's interesting that, when I cherry-picked this one (together with th=
e
>>> test) to stable-11.1 series, the test - which checks for errno=3D=3DEN=
OMSG -
>>> fails on sparc64 -- there, errno is EFAULT, not ENOMSG (the first test=
).
>>> No other architectures seems not affected. I'm not yet sure where this
>>> EFAULT (errno=3D14, "Bad address") comes from.=C2=A0 The code change s=
eems to
>>> be valid.=C2=A0 Maybe there's some other change in 11.2 which is relev=
ant
>>> here.=C2=A0 I don't see any mentions of msgrcv since its introduction =
in
>>> 524fa3408ed, in 2019. Lemme debug it...
>>
>> It fails here in linux-user/syscall.c:
>>
>> static inline abi_long do_msgrcv(int msqid, abi_long msgp,
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ssize_t msgsz, a=
bi_long msgtyp,
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 int msgflg)
>> {
>> =C2=A0=C2=A0=C2=A0=C2=A0 struct target_msgbuf *target_mb;
>> =C2=A0=C2=A0=C2=A0=C2=A0 char *target_mtext;
>> =C2=A0=C2=A0=C2=A0=C2=A0 struct msgbuf *host_mb;
>> =C2=A0=C2=A0=C2=A0=C2=A0 abi_long ret =3D 0;
>>
>> =C2=A0=C2=A0=C2=A0=C2=A0 if (msgsz < 0) {
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return -TARGET_EINVAL;
>> =C2=A0=C2=A0=C2=A0=C2=A0 }
>>
>> =C2=A0=C2=A0=C2=A0=C2=A0 if (!lock_user_struct(VERIFY_WRITE, target_mb,=
 msgp, 0))
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return -TARGET_EFAULT;=
=C2=A0 <=3D=3D=3D=3D here
>>
>> msgsz is 16, msgp is 4660.
>>
>> +=C2=A0=C2=A0=C2=A0 struct msg m;
>> +=C2=A0=C2=A0=C2=A0 assert(msgrcv(id, &m, sizeof(m.mtext), 0, IPC_NOWAI=
T) =3D=3D -1);
>>
>> Now, I'm not sure how to run this test in the new framework :)
> Actually it fails the same way on master too.
> And I wonder how it passed the tests.

this hackish patch seems to fix it (for sparc64, copy&pasted here, incompl=
ete!).
On sparc msgrcv() seems to be done via ipc() syscall:

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index 2308163d78..775cddb56d 100644
=2D-- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -4675,8 +4675,7 @@ static abi_long do_ipc(CPUArchState *cpu_env,
                      ret =3D -TARGET_EFAULT;
                      break;
                  }
-
-                ret =3D do_msgrcv(first, tswapal(tmp->msgp), second, tswa=
pal(tmp->msgtyp), third);
+                ret =3D do_msgrcv(first, (unsigned long)tmp, (size_t)seco=
nd, fifth, (int)third); // sparc_ipc
 =20
                  unlock_user_struct(tmp, ptr, 0);
                  break;



