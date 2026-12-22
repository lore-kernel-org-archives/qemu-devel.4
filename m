Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91FEE606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 13:03:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Q0WY7IQY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfzVw-0001fg-0T; Tue, 22 Dec 2026 08:02:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xfzVt-0001eW-Gv; Tue, 22 Dec 2026 08:02:45 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xfzVr-0006yV-Jd; Tue, 22 Dec 2026 08:02:45 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BMD0GJ4661829; Tue, 22 Dec 2026 13:02:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=i06jfv
 XdDKeKa0D+L+q4bzxxO/EAiaO2VT6uBwanclY=; b=Q0WY7IQYgWGpD8eDJx17Ot
 O0isTr+wD5pUMFMyz8zTqTl+dJRFtVT4fAfME6pFkzW/AgkUjm1hogbhFRFOu2/E
 lCTNrWKPqueOYWCCD8OHgCya1mcGIU2DfvV63fahU+UA6Vq12y1z0LPLGEXK1qhV
 O44tSsxk2RnMxymTFZBbFVAR19xaP2f9MuMCPIuw1yLqpJyp6z/Y643H8D4gxR9u
 WUPcDyQEAjC4J6Y0woG5oi7eiUyJxLHK4z6XbbA2jpfFWw63o33cRnweit0YaAr0
 /AuxGretxwC1YCXQRFYmayCPn67x9DnGI0TJWyhq0kkEGSuYQ4PUsvmHcMNrV2bQ
 ==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp5632x-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 13:02:40 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BMCZEJf649632; Tue, 22 Dec 2026 13:02:40 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp48q0xky-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 13:02:40 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BMD2dme15073876
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 22 Dec 2026 13:02:39 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 16F6758058;
 Tue, 22 Dec 2026 13:02:39 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0798F58057;
 Tue, 22 Dec 2026 13:02:36 +0000 (GMT)
Received: from [9.87.138.187] (unknown [9.87.138.187])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 22 Dec 2026 13:02:35 +0000 (GMT)
Message-ID: <a26c920a-42fe-484b-8cf3-4f71efb251f2@linux.ibm.com>
Date: Tue, 22 Dec 2026 18:32:34 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 06/23] target/ppc: Drop redundant e6500 L1 cache
 geometry bits
To: Bin Meng <bin.meng@processmission.com>, QEMU <qemu-devel@nongnu.org>
Cc: Bernhard Beschow <shentey@gmail.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Glenn Miles <milesg@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-ppc@nongnu.org
References: <20261108120034.1755008-1-bin.meng@processmission.com>
 <20261108120034.1755008-7-bin.meng@processmission.com>
Content-Language: en-US
From: Chinmay Rath <rathc@linux.ibm.com>
In-Reply-To: <20261108120034.1755008-7-bin.meng@processmission.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNSBTYWx0ZWRfX4GS0EYgdlr5h
 5QYb5AwS0cW2FEOjBDUr42JrqndRRWClh6xSulZCMXLbUmotT9dEHhbrPXAHCy5yM4B0EY9Smfb
 hX78pGhimWTNlgwfPOU0afYmQJxnP5A=
X-Proofpoint-GUID: yHzTSyUuJ3ZMxvrRNN0JOZev-DGXy6_3
X-Proofpoint-ORIG-GUID: eywBMl685BOhETKlGQuoRO1txZbs4OZO
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b2a74f1 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=8AirrxEcAAAA:8
 a=FRSEYCzRAAAA:8 a=VnNF1IyMAAAA:8 a=N3vB3EJqkA7wuxd3ddgA:9 a=QEXdDO2ut3YA:10
 a=ST-jHhOKWsTCqRlWije3:22 a=H4N_Y-AU75W7NKDNhZlT:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNSBTYWx0ZWRfX8rKSdKHl4Vd7
 wH6iD0LyAtpwZdVZRi9gR8Y44FELq5HzC6RVjb1vpsP3SUIu2Sa/p0xGBrihVtmR1L9BmVv5DXx
 AssgEGrCxUy1HEUrkcstoCen4MpKa5dCnXq4JxtccK4LD4F1SMY6sH/OAw0dlLfbhWSLPC2OSTK
 60V80+KoswNQr6zf7cigATNLIwi10LSyQyfo/aF13gbZMXG0PPBF3d9ka92UkssRlsvQ04uwsbV
 /m1T3Hkbw/sfDTGoBUInz29CMfaRwfHCf26/SMmF9e9ZHxpTYiXsPbzG4sK7MKKr8PMavyRqyPQ
 zF2o3/hBXmMCLFW/9KbRPq1gFH7hNirugInqK+hDawJu42wUpUAv9L/JSEx1OwxuZAMvRYh1eOe
 YeBCop7i6RNyTMN+X/bOWJt4JHCsrKVniW6JBZB6CP+G6t/nLbAIdpdGGxKrArBcCPYqM+Bplao
 2DRye2xRUhj3nd2HDPA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1015 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220035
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


On 11/8/26 17:30, Bin Meng wrote:
> The shared L1CFG0 and L1CFG1 initializers already set 0x3820 for
> eight ways and 32 KiB. The e6500 masks repeat those same bits.
> Keep only the e6500-specific upper fields in the masks.
>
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
> index e2182720a3..7a569970bc 100644
> --- a/target/ppc/cpu_init.c
> +++ b/target/ppc/cpu_init.c
> @@ -2893,8 +2893,8 @@ static void init_proc_e500(CPUPPCState *env, int version)
>       case fsl_e6500:
>           env->dcache_line_size = 64;
>           env->icache_line_size = 64;
> -        l1cfg0 |= 0x0F83820;
> -        l1cfg1 |= 0x0B83820;
> +        l1cfg0 |= 0x00F80000;
> +        l1cfg1 |= 0x00B80000;
Reviewed-by: Chinmay Rath <rathc@linux.ibm.com>
>           break;
>       default:
>           cpu_abort(env_cpu(env), "Unknown CPU: " TARGET_FMT_lx "\n",

