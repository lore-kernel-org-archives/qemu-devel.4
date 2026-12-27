Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B409F606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 27 Dec 2026 08:28:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unpredictable.fr header.i=@unpredictable.fr header.a=rsa-sha256 header.s=sig1 header.b=teJvcktJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhjby-0005Qd-JA; Sun, 27 Dec 2026 03:28:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xhjbq-0005Q8-UX
 for qemu-devel@nongnu.org; Sun, 27 Dec 2026 03:28:07 -0500
Received: from qs-2005d-snip6-10.eps.apple.com ([2a01:b747:3006:205::2a]
 helo=outbound.qs.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xhjbn-00074e-39
 for qemu-devel@nongnu.org; Sun, 27 Dec 2026 03:28:05 -0500
Received: from outbound.qs.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-east-2d-100-percent-1 (Postfix) with ESMTPS id
 D7CF3300053A; Sun, 27 Dec 2026 08:27:53 +0000 (UTC)
X-ICL-RepId: 01a2b69d-05a1-7d7d-8423-f0f89e773a88
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unpredictable.fr;
 s=sig1; t=1798360076; x=1829896076;
 bh=LIODCZi2p5xF0TxVXxunEkl6B3UOmvOE4pLVT9JepoY=;
 h=Content-Type:Mime-Version:Subject:From:Date:Message-Id:To:x-icloud-hme;
 b=teJvcktJDv9cFcnkxNsVIPEenvT/l5neWjMLF1usbij3oqkE0oyAv3K1byKZL8kNKVdhU5o6eLuzDti01nXL6ytU5xxvwKiDx5ZByaOMePeAF+fAEUktWMoEGnIE9A1F7N24qP78sA9ObWIqaaebvslxY/TALpfsd/rY/HoCTJt09efj+DxzfnjZootqSD2qoxsqOQlciJpmCdUdKOQkPHTKkwIxbQxejdBY06DSp+6JK9zA+MkqfOdT3B9ctau83mij8Qc32qx/PSPvBvD90t3YMtwvmG6NJoQIxVIujQGAJtTnzo3fECpDiw2Qhv6+fE9rhwvzBsxYoXwod5bTkw==
mail-alias-created-date: 1752046281608
Received: from smtpclient.apple (unknown [17.57.155.37])
 by p00-icloudmta-asmtp-us-east-2d-100-percent-1 (Postfix) with ESMTPSA id
 19A4F3000207; Sun, 27 Dec 2026 08:27:52 +0000 (UTC)
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: [PATCH] target/i386/kvm: Set HV_PERF_MONITOR_AVAILABLE when vPMU
 is enabled
From: Mohamed Mediouni <mohamed@unpredictable.fr>
In-Reply-To: <tencent_A450AC67B7988B2CC9288F6683A39AF7690A@qq.com>
Date: Sun, 27 Dec 2026 09:27:40 +0100
Cc: qemu-devel@nongnu.org, pbonzini@redhat.com, mtosatti@redhat.com,
 kvm@vger.kernel.org
Content-Transfer-Encoding: 7bit
Message-Id: <6E7EDCF5-118D-4AE3-AEC7-479F1260972F@unpredictable.fr>
References: <tencent_A450AC67B7988B2CC9288F6683A39AF7690A@qq.com>
To: xin guo <459498995@qq.com>
X-Mailer: Apple Mail (2.3901.300.60.1.1)
X-Proofpoint-ORIG-GUID: hcEYoaiPOQxPTLL83lYtkvyggBCrD0Yh
X-Proofpoint-GUID: hcEYoaiPOQxPTLL83lYtkvyggBCrD0Yh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfX/edOdaOIJqW0
 S/Dh0nbWvOmertCWcRVKe1aAnCq7uHywfWU50z+0iSd+enBlifzJKdHk7SytPqQjTxfw0PECnRe
 Io9i/nmHT2GEktVPWebp9b/nm1360iA=
X-Authority-Info-Out: v=2.4 cv=CIe/zhrD c=1 sm=1 tr=0 ts=6b30cc0a
 cx=c_apl:c_pps:t_out a=bsP7O+dXZ5uKcj+dsLqiMw==:117
 a=bsP7O+dXZ5uKcj+dsLqiMw==:17 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=fajnDIswKVxD1YtQT70F:22 a=MUMyTuqJ5fOr1Nv7BSmb:22
 a=dZbOZ2KzAAAA:8 a=KKAkSRfTAAAA:8 a=EekFhBb7dJqdK3HjRj8A:9 a=CjuIK1q_8ugA:10
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfX0cFaj1vXM2+W
 pDhElhTyNwZlTZ/YMsmZ5i9iDxLcaIjo5yU/csMpKBio0gtvVIffJ5+dolo2A3ZyvM1txh9x7Dq
 CCKJ0v2XrLbQtVMO0BFl9WsZyRqQS84mu7VvmHbJCiASPfFQ1ikq6WtTgnn/nNtZRMU0k7QOvhd
 L84N4QSdmjMbBJ6pADAicv4GHtbfYn8l/Xc+H/4pqqY4Z1nLYCpK6nagEBy/ZnmL42z5oyD/Yeq
 YmknctBJOMNP64ImYnv/eeGE5yWgeDd2DYs8VwTJy13X1/q0nHU+ee0sRro8SkAisnay7+kCUe4
 9E9VW+9eUfarwuu8c3iHOeZxWZ/m57vEuh14AYJt2yOIwISx9S4No0WfOPJCyg=
X-JNJ: AAAAAAAB84oeGMxeeCDLpjpfwYWYPf4ALgmFOouVQJwMRY9PAZEgwGz5fiePx4pwdeiFm0
 wjoH7SOnKz2PaSzaypZOGhrkNziJCipeIXKKF6bBwLFe5OTzDnNZCZ5ke08JfAAFWL6cft
 pboxFdOoQoiuJ6cM+Rdev/857DN6vuA7GiveNeMMgSF1CNqCbocnbI2jwy7KoLAESMCkf3
 qYgctoROGV0Z9JnWynJtDq69qLeh8FrJFeZYvMk+PtRE1ePhINNx6tz6S78bUR5rpDiCCp
 BOvoVtySW/L1mMmyfm1UQaen+3fLh67em8FdXZHATUYEw3jlludwQRVamdCrEn8PhzMtAT
 OsXblK+DE6ia+TiwCr1fUN3z9ocw470OzqS1XEDNVcG4hsUpz8R8v9Mn99pz82aaKbrP2o
 FMFUwJyg06AF9Zdxqo5f1OfPH5FzgWR29qHpv45noJcGCPThTRfFoPk1BR6UDztNfCFVD0
 XrIl4zVUnuXYWSBxJk24V7TJjVQXgg6JEfu8eeHA9uWSBSxWFVoxXKAbqlynMiMhXMZD58
 Tj7cPYiqTh2zpTHETEUoytjFi2HT6CjqPR2Y4fqfvvrFayOb/7Oiy9msy+2/c9JJnXzTTy
 ieSB/y9lIENbPAJ6OcMeX3vsf5vDTRAICDVkuIVuYTRWp5tsvAGuiv+gAYxLTGP76HcuMc
 sOhn0uBbdXpgBkPAHv48r3DJV77kDYcun7bsdCqs/5vXFYpu0ejwdqbkBr8g2mTnyzdgVL
 pcFjfK/0fWe6isE2xPtCKGkzIOYWlXKaX36QXVnMIu4YPu7ZgqQqwh1GARL6+LAqZNES0e
 Ntu51ISkOe+2WZS4GMhkPeaYFbOF6Evfl8R0WfcSLtQXxhniW6R42POxXKz/KUdi3vyybm
 FD8IlgTNxoAZQYI3JZjaXtHnvKdLXMwfq0sgWfX70YJkOJjPgjDkyWi3+cfVp+SK4PYyuB
 gG9oqrIV3LnzMNmnMa6efzZq2U6bWTJ9sbkFq4be5rGyKQ8NBjxciwOCdfg2sb7MBTrufy
 8TOFqcraaZ95W2d1mz3AZQCTmQRsvutYTGlXwybYCzUpqoXAiWCkKZeIGOO0IVfmhiN9VV
 5WKmXS8ktzwoR1DeI6lZ0pfTif93DfgUXmUMLQjAYvkeIlSqAf+azBEsrs6BYKJx3HIpah
 TnNHcN4G36SdRDTdSHdRUpbO2TzUW2OuoxxOYsvvyIG2vkItPiVgvVSSBBvZBaKhcBAuh5
 M2XIUbHreQk+jgAJKkYCsUQgbjmjOYi2Z6GR9T8V2q6S9I9P/GRDscXU+GFp6xRgCflSAy
 4aotw13i2iOKE0UaH2qtszP66DNg2Tx0kTRVkoYrKoeN5Ek9gzixhXpkopRqOIpa7D2jKR
 qBiVy0YOeaIxZv+Du7ltjvBsV7tLLrUSm5SIUVhYF2hJHxFwHCygOfcKoy/s8RRe3/rOYo
 3cRRRAcaxGQ4Ot/DmpkEOg6A==
Received-SPF: pass client-ip=2a01:b747:3006:205::2a;
 envelope-from=mohamed@unpredictable.fr; helo=outbound.qs.icloud.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On 27. Dec 2026, at 04:02, xin guo <459498995@qq.com> wrote:
> 
> When vPMU is available, set HV_PERF_MONITOR_AVAILABLE (CPUID
> 0x40000003 EDX[2]) in the Hyper-V features leaf.
> Windows HAL checks this bit to select the hardware PMU profile source
> over DefaultProfileInterface.
> 
> Signed-off-by: xin guo <459498995@qq.com>
Reviewed-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>

> ---
> target/i386/kvm/kvm.c | 3 +++
> 1 file changed, 3 insertions(+)
> 
> diff --git a/target/i386/kvm/kvm.c b/target/i386/kvm/kvm.c
> index 302621f30a..46a945d1e4 100644
> --- a/target/i386/kvm/kvm.c
> +++ b/target/i386/kvm/kvm.c
> @@ -1614,6 +1614,9 @@ static int hyperv_fill_cpuids(CPUState *cs,
> 
>     /* Not exposed by KVM but needed to make CPU hotplug in Windows work */
>     c->edx |= HV_CPU_DYNAMIC_PARTITIONING_AVAILABLE;
> +    if (cpu->enable_pmu) {
> +        c->edx |= HV_PERF_MONITOR_AVAILABLE;
> +    }
> 
>     c = &cpuid_ent[cpuid_i++];
>     c->function = HV_CPUID_ENLIGHTMENT_INFO;
> -- 
> 2.43.7
> 
> 


