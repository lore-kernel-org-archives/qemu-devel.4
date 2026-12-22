Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06A66606A333
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:44:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Sb+gGio0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfzDM-0005R2-81; Tue, 22 Dec 2026 07:43:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xfzDJ-0005Q1-Q8; Tue, 22 Dec 2026 07:43:34 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xfzDH-0005JJ-LS; Tue, 22 Dec 2026 07:43:33 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BM9Ublj3011503; Tue, 22 Dec 2026 12:43:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=VVg+gT
 tB3OyjLl8f0LIzjh800ttSqLDVoLfrvkuNS1M=; b=Sb+gGio0Ern/0bu80G7xV8
 xSXjw9PXQknMRgVPFZUHLHGXSwDklfkq3ZaoFmjAGz8btuwTJgDn4FB8IQf4HnxG
 38TCRja5cFxfHHc25OVOX5xkG3GwKF7hppUM4okvt9ILaVI/XJkXU6oLcKgiGU5A
 kerwMwNIw0eiwvcMz7+Ua8Z5cnEsoHSFvL6xiKnteJ6zCfOhcV5G7XU0xGQLgH/b
 Mo2oCy0JZOT0nPYhzhsBZKkHxEXWdl0r6LILTUFAAPDiAYIcA586OHZq+ux5EQvE
 Rihj4NzbGMHhJuz4yyOlw/VKLKb+f8MenRhlJBRO42asIQsXtAyqfeCbKIxVfAuw
 ==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sfu1wf-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 12:43:29 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BMCZDHZ649554; Tue, 22 Dec 2026 12:43:28 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp48q0uxn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 12:43:28 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BMChRuE23790252
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 22 Dec 2026 12:43:27 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 50CAF5806E;
 Tue, 22 Dec 2026 12:43:27 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 61A905806B;
 Tue, 22 Dec 2026 12:43:24 +0000 (GMT)
Received: from [9.87.138.187] (unknown [9.87.138.187])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 22 Dec 2026 12:43:24 +0000 (GMT)
Message-ID: <f8bab460-3e68-4f52-b9ef-a5e3f1e9cc41@linux.ibm.com>
Date: Tue, 22 Dec 2026 18:13:22 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 05/23] target/ppc: Correct cache line size for e6500
To: Bin Meng <bin.meng@processmission.com>, QEMU <qemu-devel@nongnu.org>
Cc: Bernhard Beschow <shentey@gmail.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-stable@nongnu.org, Glenn Miles <milesg@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-ppc@nongnu.org
References: <20261108120034.1755008-1-bin.meng@processmission.com>
 <20261108120034.1755008-6-bin.meng@processmission.com>
Content-Language: en-US
From: Chinmay Rath <rathc@linux.ibm.com>
In-Reply-To: <20261108120034.1755008-6-bin.meng@processmission.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: Q5OEJbIajuKrDYUBV4ujGtDgvd9A8Cfu
X-Proofpoint-GUID: OxSVOxtCmJo07jq5pmHdWAA61XWvwLlj
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b2a7071 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=8AirrxEcAAAA:8
 a=69wJf7TsAAAA:8 a=FRSEYCzRAAAA:8 a=VnNF1IyMAAAA:8 a=yvmcwkYDVX6zfrsoHKEA:9
 a=QEXdDO2ut3YA:10 a=ST-jHhOKWsTCqRlWije3:22 a=Fg1AiH1G6rFz08G2ETeA:22
 a=H4N_Y-AU75W7NKDNhZlT:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzMyBTYWx0ZWRfXyFN9D4GJgr3R
 TZIYX09yf1E+Mh0J1UR49edj8i835ynuJxar3KnApcBJ6PgKh8k/pVqYLTb5feNg0sdBRf8+616
 38IVO11okO7vJpx3Fdbcq6fIYWzbUuw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzMyBTYWx0ZWRfX37kBD7fhEVlk
 Gh+SPVoHiT6lFi9fJwWmFf2KNASxstCWfJtsXt/8TGxb9v8Chyg3hKH2FE0+o8Gsrud/oMPCyEm
 iJGp3FBKci4RGEI2ffiC1M/gSw1YPOK2zr8CsCeNxJP+Gw494siD9VR19lUQraeChI7AYFBAhEh
 79TE7xzx0cUQzLK97j4TDamZkhRplvqdOhe8q2KXZ69+a3d+vuww9f1l5TMVcSHCVkhokMdMLzC
 iCoLe0mtOxH0iQ7uQqoctFKBTNtLUHGrtjFfRSRPbyQ9yDBnsrO0l6rfaWkFsDkkbgx3KJGl2Qj
 DsoHFoLCdxc1XFch/UYz55KOh9pMVdl28VSyWg9ii4rmRLZXm4sQFgP3cSX21+z/5C4gz1Xsfn9
 pP2FaoVV6tIvX8gFjqNfvpZ8c/jcdIMtXM7cPDehHiZDDyRn7pQzTXOy9Pl6Ax06h0iyLOoaVq/
 QvH6vrRNH5kqwCgI1LA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220033
Received-SPF: pass client-ip=148.163.158.5; envelope-from=rathc@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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


On 11/8/26 17:30, Bin Meng wrote:
> The e6500 L1 instruction and data caches use 64-byte cache lines.
> The cache configuration registers already describe this geometry,
> but the translator used 32-byte lines for cache operations.
>
> Match the line sizes to the hardware so that guest cache management
> and dcbz agree with the reported configuration.
>
> Fixes: 54a50dae93fa ("ppc64: introduce e6500")
> Cc: qemu-stable@nongnu.org
> Signed-off-by: Bin Meng <bin.meng@processmission.com>
>
> ---
> Reference: E6500RM (Rev.0), section 2.11.4 and 2.11.5
> https://www.nxp.com/docs/en/reference-manual/E6500RM.pdf
>
> (no changes since v1)
>
>   target/ppc/cpu_init.c | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/target/ppc/cpu_init.c b/target/ppc/cpu_init.c
> index 5549728ec2..e2182720a3 100644
> --- a/target/ppc/cpu_init.c
> +++ b/target/ppc/cpu_init.c
> @@ -2891,8 +2891,8 @@ static void init_proc_e500(CPUPPCState *env, int version)
>           l1cfg1 |= 0x00B80000;
>           break;
>       case fsl_e6500:
> -        env->dcache_line_size = 32;
> -        env->icache_line_size = 32;
> +        env->dcache_line_size = 64;
> +        env->icache_line_size = 64;
Reviewed-by: Chinmay Rath <rathc@linux.ibm.com>
>           l1cfg0 |= 0x0F83820;
>           l1cfg1 |= 0x0B83820;
>           break;

