Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07147606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 09:41:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=h1FWTkJL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjCec-0006OL-Qg; Thu, 31 Dec 2026 04:41:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xjCeb-0006NT-3U; Thu, 31 Dec 2026 04:41:01 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xjCeZ-0004mG-1c; Thu, 31 Dec 2026 04:41:00 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BV9UX6F680985; Thu, 31 Dec 2026 09:40:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=ky4olt
 7LmL9dlfbPYS8xXdgrmRJblqeTb/YGcpgr8Eo=; b=h1FWTkJLbKvsxZvVxY2xyW
 6xC2dtHBkCvV70hg8MXNFpT+T5MCmvNS43pQs2YG5mqpYnUsTgs8v75jXVe8IbaX
 CHN5aFEF1+8e716DP4ZxIQxht8RiEg/gM0AuWO7eyGIosoiyRd1Qy22ApU/xJNC5
 WG8c4R9wIreJiv4EPtKVHr+paHiRVRnWmnTfxPTKlaOBuhoGOgjnXzGVRxacbSzW
 DguHVAYP50Hm+56FMtbdijGvyIOOri8zDNIRyQz9wjK6KTNkzeLXnj4n9KP2XpsE
 HtGgwDqwUD7eWOtoHtdvZswTL6EQFb3SApB1akUIGDhmG0ctxVAbpsqi67mx3fdQ
 ==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt5a4hcye-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 31 Dec 2026 09:40:55 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BV9YNKg3143139; Thu, 31 Dec 2026 09:40:54 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jvg5cpcn2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 31 Dec 2026 09:40:54 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com
 [10.241.53.101])
 by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BV9erRK6030238
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 31 Dec 2026 09:40:53 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id DBF295805C;
 Thu, 31 Dec 2026 09:40:52 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3BCA358051;
 Thu, 31 Dec 2026 09:40:51 +0000 (GMT)
Received: from [9.111.31.111] (unknown [9.111.31.111])
 by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Thu, 31 Dec 2026 09:40:50 +0000 (GMT)
Message-ID: <5f2a80e3-c19e-492a-b5f4-419f35636a9f@linux.ibm.com>
Date: Thu, 31 Dec 2026 15:10:49 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/ppc: Check CPU features for xxspltw and xxspltib
To: Quintin Kong <quintin.kong@foxmail.com>, qemu-devel@nongnu.org,
 qemu-ppc@nongnu.org
Cc: npiggin@gmail.com, Harsh Prateek Bora <harshpb@linux.ibm.com>
References: <tencent_F1FFB91ECD706FD36A94266747ADB385E006@qq.com>
Content-Language: en-US
From: Chinmay Rath <rathc@linux.ibm.com>
In-Reply-To: <tencent_F1FFB91ECD706FD36A94266747ADB385E006@qq.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzNyBTYWx0ZWRfX9UEfSNp5beyw
 sgE6GhF8MS1ChUJRUmgwInJCxtTQoK9NXpiTZVdnC2sPNi+2cMnyHbUcbg7NFf2nx1myp+9tbY/
 F8UIpOw0eonx1XO1XjFKaRVi0VbGLcKFFaS07/vSOMtg5+W0y0gJDZSPK1Sux4VKk3iYb9nepOr
 aR+QgLKHVmWiTdbTf5AvrvqKXj+E4ROtxSupNviu9oHlmUmAT17ax8927q8E5Igt1HpgZKXBK3b
 X3I7hRg+1mwyIIYgyGwROQa/B/9voPu5EDBtAHNzcSHgKdNiOwMJazNV7CXJKuwovyd9taSGv6N
 KWIGC+vz7+kBz/RyF0mR2PfiPbr2RKAcfB8wLfCOFk1nLNcZ2M+ZdW5qWMl7oc8AGbD7DJbZIQx
 kGnYWrglbMmXnSWqh+hKO7VZsxVnB2QmNO/bY0k4QAJ47s3d9VXGS1DmqeKC2OEthacbKfZfou8
 rr+Vot6KyCQ2D9o3/XQ==
X-Proofpoint-GUID: nN_Xbw4PZ6zMgXXhIZlGH8Q3GNPtRKzA
X-Authority-Analysis: v=2.4 cv=epNKXYpX c=1 sm=1 tr=0 ts=6b362327 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=bDN84i_9AAAA:8
 a=v44OVwpg5A1DMvXSnPcA:9 a=QEXdDO2ut3YA:10 a=J2PsDwZO0S0EpbpLmD-j:22
X-Proofpoint-ORIG-GUID: jetZ85xUavKMRwEs8Wd828EAiFR3q4q8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzNyBTYWx0ZWRfX7I2qCE0uYfOA
 VKkJ0FxReWN4zIeZ+iRMDsg1s3Otnob6SE9nADnyStOe6M6gFlspdU0S4iu4vN2xKyrQFOUujdt
 mMMGK/hQAIjzCEROmcMYcjRSDah5Rzo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 phishscore=0 suspectscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310037
Received-SPF: pass client-ip=148.163.156.1; envelope-from=rathc@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/31/26 04:35, Quintin Kong wrote:
> The instructions xxspltw and xxspltib abort QEMU on CPUs without VSX.
> Such a CPU does not know these instructions, so Linux should report
> SIGILL to the program. Instead, QEMU itself crashes.
>
> In November 2021, both instructions were moved to QEMU's new decoder. The
> old code checked that the CPU has them, but this check got lost in the
> move. Put the checks back, and add a test.
>
> This also makes xxspltib illegal on POWER7 and POWER8, because it was
> added in POWER9.
>
> Fixes: 30dfca8d8f83 ("target/ppc: moved XXSPLTW to using decodetree")
> Fixes: 6166fced10f6 ("target/ppc: moved XXSPLTIB to using decodetree")
> AI-used-for: code(partial), tests
> Signed-off-by: Quintin Kong <quintin.kong@foxmail.com>
>
> ---
>   target/ppc/translate/vsx-impl.c.inc |  3 +++
>   tests/tcg/ppc64/meson.build         |  8 +++++++-
>   tests/tcg/ppc64/vsx-splat-illegal.c | 40 +++++++++++++++++++++++++++++++++++++
>   3 files changed, 50 insertions(+), 1 deletion(-)
>
> diff --git a/target/ppc/translate/vsx-impl.c.inc b/target/ppc/translate/vsx-impl.c.inc
> index 95003be..67154e7 100644
> --- a/target/ppc/translate/vsx-impl.c.inc
> +++ b/target/ppc/translate/vsx-impl.c.inc
> @@ -1637,6 +1637,7 @@ static bool trans_XXSPLTW(DisasContext *ctx, arg_XX2_uim *a)
>   {
>       int tofs, bofs;
>   
> +    REQUIRE_INSNS_FLAGS2(ctx, VSX);
>       REQUIRE_VSX(ctx);
>   
>       tofs = vsr_full_offset(a->xt);
> @@ -1654,6 +1655,8 @@ static bool trans_XXSPLTW(DisasContext *ctx, arg_XX2_uim *a)
>   
>   static bool trans_XXSPLTIB(DisasContext *ctx, arg_X_imm8 *a)
>   {
> +    REQUIRE_INSNS_FLAGS2(ctx, ISA300);
> +
>       if (a->xt < 32) {
>           REQUIRE_VSX(ctx);
>       } else {
> diff --git a/tests/tcg/ppc64/meson.build b/tests/tcg/ppc64/meson.build
> index fb0bb7f..e004ebb 100644
> --- a/tests/tcg/ppc64/meson.build
> +++ b/tests/tcg/ppc64/meson.build
> @@ -52,7 +52,13 @@ if 'qemu-ppc64' in emulators
>         'folder': 'ppc64',
>         'gdb_arch': 'ppc64',
>         'qemu': emulators['qemu-ppc64'],
> -      'tests': tests,
> +      # Little-endian CPUs always have VSX, so this test is big-endian only.
> +      'tests': tests + [{
> +        'vsx-splat-illegal.c': {
> +          'cflags': ['-nostdlib', '-mcpu=970'],
> +          'qemu_args': ['-cpu', '970'],
> +        },
> +      }],
>       }
>     }
>   endif
> diff --git a/tests/tcg/ppc64/vsx-splat-illegal.c b/tests/tcg/ppc64/vsx-splat-illegal.c
> new file mode 100644
> index 0000000..bd2cb26
> --- /dev/null
> +++ b/tests/tcg/ppc64/vsx-splat-illegal.c
> @@ -0,0 +1,40 @@
> +/* SPDX-License-Identifier: GPL-2.0-or-later */
> +/*
> + * Test that xxspltw and xxspltib raise SIGILL on a CPU without VSX.
> + * Do not use libc, because it may need a newer CPU.
> + */
> +#include <asm/unistd.h>
> +#include <linux/signal.h>
> +
> +static void syscall4(long nr, long a, long b, long c, long d)
> +{
> +    register long r0 asm("r0") = nr;
> +    register long r3 asm("r3") = a;
> +    register long r4 asm("r4") = b;
> +    register long r5 asm("r5") = c;
> +    register long r6 asm("r6") = d;
> +
> +    asm volatile("sc" : "+r"(r0), "+r"(r3), "+r"(r4), "+r"(r5), "+r"(r6)
> +                 : : "r7", "r8", "r9", "r10", "r11", "r12", "cr0", "ctr",
> +                 "memory");
> +}
> +
> +static void handler(int sig)
> +{
> +    static int count;
> +
> +    if (++count == 2) {
> +        syscall4(__NR_exit, 0, 0, 0, 0);
> +    }
> +    asm volatile(".long 0xf00002d0");   /* xxspltib 0,0 */
> +    syscall4(__NR_exit, 1, 0, 0, 0);
> +}
> +
> +void _start(void)
> +{
> +    struct sigaction sa = { .sa_handler = handler, .sa_flags = SA_NODEFER };
> +
> +    syscall4(__NR_rt_sigaction, SIGILL, (long)&sa, 0, sizeof(sa.sa_mask));
> +    asm volatile(".long 0xf0000290");   /* xxspltw 0,0,0 */
> +    syscall4(__NR_exit, 1, 0, 0, 0);
> +}
Hey,
Thanks for the fix.
I am not sure if this minor change also warrants a test though. 
Nevertheless, please split the fix and test into different patches.

Regards,
Chinmay

