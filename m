Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 210D2606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 19:22:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=p2VTg+Mo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiclf-000268-P8; Tue, 29 Dec 2026 14:21:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@gmx.de>) id 1xiclS-0001y9-VG
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 14:21:45 -0500
Received: from mout.gmx.net ([212.227.17.20])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@gmx.de>) id 1xiclQ-0007cS-Vx
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 14:21:42 -0500
DKIM2-Signature: i=1; m=1; t=1798572099; mf=PGRlbGxlckBnbXguZGU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=; d=gmx.de;
 s=s31663417:rsa-sha256:DIX5SZtl9syH39HwIZx8kQ75Nf9e
 I7U8zC3IzCrAy6SY2yYz2AhMgcgFqe99bv8D64cm6GNzDQkkvFcLx0dFaCRvMNfVZJIUOECirS3
 LrokoxRjJtExF21UUNWr13Kh/BAnoCrmEh5JAyhwb4HLOL3qqcHigpn0mIJRwmfeBfdfXu6w4Tc
 3HmUyvSH18j56Iil6HMX311hTv0KfY59wz9xh7ugFjy/NZXozpM4M3RdG0tbax+8OgY8gLwFwOS
 KzWw1EaU1qu/JnBwQxKdF1oIiiCQQDVh9fTY8E8F+qG90gbXb/gRqQnqRcy9bkD7o7JlyxdL8px
 2k3JMYvus64Sfw==;
Message-Instance: m=1; h=sha256: PUJccW1myLyETjGutWgXZYwh7ICClysYFWf0TPVLYRE=:
 X6akvw+IYo5iB+lzuqO+/X6BXMxl9VfISzAGdYWCx4M=, sha512:
 /Vop7I40DyzUwfW3rjMpFNw6OriW+j9XWzgbVMblKEpx/bLvr97dXjlYIUtrSfhOvxKsCpMpQfsXkbG9xWFQNw==:
 YW6gO8GGFX6fmjH8pvDy94txgcGO0yhia0p5cofmEz+HViOeSI5yaLY5wW/Qt+Ql9Vqu4U/nqsnPV2ZpHnZyfw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1798572099; x=1799176899; i=deller@gmx.de;
 bh=thCRrXgZUP1cSQTAuu4nO/iTergXKxVFDMFld6SdDrg=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=p2VTg+Mov1KyZtd/NLBd0JTfaYG4NZSPcGOns4/AxBNzJsWSAU+Zo0y8tI2wyDrL
 Px1VsD9xs0uXsIEhwgs/Uuplb2OZFAFl3VyNKM/5uKVLJPbV4MoD3imtdl+LJic/h
 ZiQx/5BxxkgehoeTa0+wmMG/4Fx1CksanVhTzCLomvDmlE7bOz26EbCTOoBvu+sd0
 i05eAxFv+JNPAjIaFfNFChs+yhiUNFcRPISAgZDhdzEga7AnP1aT7mOPAdqEnHYlR
 +0jGfx0Mgk1mZfx6Z/SafOdjRfeJ0ijodTYhDioVNUS3jq+FX6FEkXfSlSZyNEL2N
 FtUIhbeCi62v6Setsg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1Mbir8-1yJbkC3LQ6-00kfaO; Tue, 29
 Dec 2026 20:21:38 +0100
Message-ID: <c21a7929-1413-4a56-b9ce-b42086bb17c1@gmx.de>
Date: Tue, 29 Dec 2026 20:21:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] linux-user/loongarch64: Deliver SIGSEGV for failed
 bounds checks
To: Quintin Kong <quintin.kong@foxmail.com>, qemu-devel@nongnu.org
Cc: maobibo@loongson.cn, 17746591750@163.com, laurent@vivier.eu
References: <tencent_A2C2B9040D4EAFE8EA95A67247963380E006@qq.com>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 xsFNBF3Ia3MBEAD3nmWzMgQByYAWnb9cNqspnkb2GLVKzhoH2QD4eRpyDLA/3smlClbeKkWT
 HLnjgkbPFDmcmCz5V0Wv1mKYRClAHPCIBIJgyICqqUZo2qGmKstUx3pFAiztlXBANpRECgwJ
 r+8w6mkccOM9GhoPU0vMaD/UVJcJQzvrxVHO8EHS36aUkjKd6cOpdVbCt3qx8cEhCmaFEO6u
 CL+k5AZQoABbFQEBocZE1/lSYzaHkcHrjn4cQjc3CffXnUVYwlo8EYOtAHgMDC39s9a7S90L
 69l6G73lYBD/Br5lnDPlG6dKfGFZZpQ1h8/x+Qz366Ojfq9MuuRJg7ZQpe6foiOtqwKym/zV
 dVvSdOOc5sHSpfwu5+BVAAyBd6hw4NddlAQUjHSRs3zJ9OfrEx2d3mIfXZ7+pMhZ7qX0Axlq
 Lq+B5cfLpzkPAgKn11tfXFxP+hcPHIts0bnDz4EEp+HraW+oRCH2m57Y9zhcJTOJaLw4YpTY
 GRUlF076vZ2Hz/xMEvIJddRGId7UXZgH9a32NDf+BUjWEZvFt1wFSW1r7zb7oGCwZMy2LI/G
 aHQv/N0NeFMd28z+deyxd0k1CGefHJuJcOJDVtcE1rGQ43aDhWSpXvXKDj42vFD2We6uIo9D
 1VNre2+uAxFzqqf026H6cH8hin9Vnx7p3uq3Dka/Y/qmRFnKVQARAQABzRxIZWxnZSBEZWxs
 ZXIgPGRlbGxlckBnbXguZGU+wsGRBBMBCAA7AhsDBQsJCAcCBhUKCQgLAgQWAgMBAh4BAheA
 FiEERUSCKCzZENvvPSX4Pl89BKeiRgMFAl3J1zsCGQEACgkQPl89BKeiRgNK7xAAg6kJTPje
 uBm9PJTUxXaoaLJFXbYdSPfXhqX/BI9Xi2VzhwC2nSmizdFbeobQBTtRIz5LPhjk95t11q0s
 uP5htzNISPpwxiYZGKrNnXfcPlziI2bUtlz4ke34cLK6MIl1kbS0/kJBxhiXyvyTWk2JmkMi
 REjR84lCMAoJd1OM9XGFOg94BT5aLlEKFcld9qj7B4UFpma8RbRUpUWdo0omAEgrnhaKJwV8
 qt0ULaF/kyP5qbI8iA2PAvIjq73dA4LNKdMFPG7Rw8yITQ1Vi0DlDgDT2RLvKxEQC0o3C6O4
 iQq7qamsThLK0JSDRdLDnq6Phv+Yahd7sDMYuk3gIdoyczRkXzncWAYq7XTWl7nZYBVXG1D8
 gkdclsnHzEKpTQIzn/rGyZshsjL4pxVUIpw/vdfx8oNRLKj7iduf11g2kFP71e9v2PP94ik3
 Xi9oszP+fP770J0B8QM8w745BrcQm41SsILjArK+5mMHrYhM4ZFN7aipK3UXDNs3vjN+t0zi
 qErzlrxXtsX4J6nqjs/mF9frVkpv7OTAzj7pjFHv0Bu8pRm4AyW6Y5/H6jOup6nkJdP/AFDu
 5ImdlA0jhr3iLk9s9WnjBUHyMYu+HD7qR3yhX6uWxg2oB2FWVMRLXbPEt2hRGq09rVQS7DBy
 dbZgPwou7pD8MTfQhGmDJFKm2jvOwU0EXchrcwEQAOsDQjdtPeaRt8EP2pc8tG+g9eiiX9Sh
 rX87SLSeKF6uHpEJ3VbhafIU6A7hy7RcIJnQz0hEUdXjH774B8YD3JKnAtfAyuIU2/rOGa/v
 UN4BY6U6TVIOv9piVQByBthGQh4YHhePSKtPzK9Pv/6rd8H3IWnJK/dXiUDQllkedrENXrZp
 eLUjhyp94ooo9XqRl44YqlsrSUh+BzW7wqwfmu26UjmAzIZYVCPCq5IjD96QrhLf6naY6En3
 ++tqCAWPkqKvWfRdXPOz4GK08uhcBp3jZHTVkcbo5qahVpv8Y8mzOvSIAxnIjb+cklVxjyY9
 dVlrhfKiK5L+zA2fWUreVBqLs1SjfHm5OGuQ2qqzVcMYJGH/uisJn22VXB1c48yYyGv2HUN5
 lC1JHQUV9734I5cczA2Gfo27nTHy3zANj4hy+s/q1adzvn7hMokU7OehwKrNXafFfwWVK3OG
 1dSjWtgIv5KJi1XZk5TV6JlPZSqj4D8pUwIx3KSp0cD7xTEZATRfc47Yc+cyKcXG034tNEAc
 xZNTR1kMi9njdxc1wzM9T6pspTtA0vuD3ee94Dg+nDrH1As24uwfFLguiILPzpl0kLaPYYgB
 wumlL2nGcB6RVRRFMiAS5uOTEk+sJ/tRiQwO3K8vmaECaNJRfJC7weH+jww1Dzo0f1TP6rUa
 fTBRABEBAAHCwXYEGAEIACAWIQRFRIIoLNkQ2+89Jfg+Xz0Ep6JGAwUCXchrcwIbDAAKCRA+
 Xz0Ep6JGAxtdEAC54NQMBwjUNqBNCMsh6WrwQwbg9tkJw718QHPw43gKFSxFIYzdBzD/YMPH
 l+2fFiefvmI4uNDjlyCITGSM+T6b8cA7YAKvZhzJyJSS7pRzsIKGjhk7zADL1+PJei9p9idy
 RbmFKo0dAL+ac0t/EZULHGPuIiavWLgwYLVoUEBwz86ZtEtVmDmEsj8ryWw75ZIarNDhV74s
 BdM2ffUJk3+vWe25BPcJiaZkTuFt+xt2CdbvpZv3IPrEkp9GAKof2hHdFCRKMtgxBo8Kao6p
 Ws/Vv68FusAi94ySuZT3fp1xGWWf5+1jX4ylC//w0Rj85QihTpA2MylORUNFvH0MRJx4mlFk
 XN6G+5jIIJhG46LUucQ28+VyEDNcGL3tarnkw8ngEhAbnvMJ2RTx8vGh7PssKaGzAUmNNZiG
 MB4mPKqvDZ02j1wp7vthQcOEg08z1+XHXb8ZZKST7yTVa5P89JymGE8CBGdQaAXnqYK3/yWf
 FwRDcGV6nxanxZGKEkSHHOm8jHwvQWvPP73pvuPBEPtKGLzbgd7OOcGZWtq2hNC6cRtsRdDx
 4TAGMCz4j238m+2mdbdhRh3iBnWT5yPFfnv/2IjFAk+sdix1Mrr+LIDF++kiekeq0yUpDdc4
 ExBy2xf6dd+tuFFBp3/VDN4U0UfG4QJ2fg19zE5Z8dS4jGIbLg==
In-Reply-To: <tencent_A2C2B9040D4EAFE8EA95A67247963380E006@qq.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:Yxxvqvtuv8R+Le9tEcV+CHYx83lF0d+NcB4opnXLaVX1WjChHVU
 Nlw/ctchOrMawFqinVxHEcHCYsYI0wGDsvfWureKSb9I8W7w20UQjHezEbUAMHY34N1JV4D
 x/iK0eX/D4AkNwhGygbCEzByLA0sEhipLmF7aLwBeENsvZgpuznLOj2gXeW60txYsjxRhVo
 RkXZrjUeTcpxvH12tBkZA==
UI-OutboundReport: notjunk:1;M01:P0:BkkRxFCniLU=;lrXwrXzsRRrnA18R9OXieUPRCeE
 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
Received-SPF: pass client-ip=212.227.17.20; envelope-from=deller@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-19.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/29/26 17:58, Quintin Kong wrote:
> When a LoongArch64 program fails a bounds check, for example with
> asrtle.d, qemu-loongarch64 delivers SIGSYS. Current Linux delivers SIGSE=
GV
> with si_code SEGV_BNDERR.
>=20
> QEMU's cpu_loop() still uses the mapping that Linux had before commit
> c23e7f01cf62 ("LoongArch: Relay BCE exceptions to userland as SIGSEGV wi=
th
> si_code=3DSEGV_BNDERR"). It also reports the PC as the fault address, wh=
ile
> Linux reports the value that failed the check.
>=20
> Send SIGSEGV with SEGV_BNDERR and use exception.badv, which already hold=
s
> the checked value, as the fault address. The si_lower and si_upper field=
s are
> still not filled in.
>=20
> I added a regression test that covers asrtle.d, asrtgt.d, ldgt.d and
> ldle.d. It fails on unpatched QEMU and passes with the fix.
>=20
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5255
> AI-used-for: code (partial), tests
> Signed-off-by: Quintin Kong <quintin.kong@foxmail.com>
> ---
> Changes in v2:
> - In v1, the test used a misaligned address, which gives SIGBUS on real
>    hardware. It passed on QEMU because of another issue, a missing
>    alignment check. The test now uses an aligned address, so that it
>    reaches the bounds check.
> - Use exception.badv, because CSR_BADV is no longer set in user mode
>    with the series below.
>=20
> Based-on: <20261228091028.2732953-1-maobibo@loongson.cn>
>=20
>   linux-user/loongarch64/cpu_loop.c |  3 ++-
>   tests/tcg/loongarch64/meson.build |  1 +
>   tests/tcg/loongarch64/test_bce.c  | 45 +++++++++++++++++++++++++++++++
>   3 files changed, 48 insertions(+), 1 deletion(-)
Reviewed-by: Helge Deller <deller@gmx.de>

applied to linux-user-next git tree.
(Bibo, let me know if you prefer to take this and other loongarch linux-us=
er
related patches through the loongarch git tree. I will then drop it.)

Helge

