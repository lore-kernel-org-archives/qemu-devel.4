Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32162606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 18:34:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MyVZ9WsF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgRA5-00060d-Bq; Wed, 23 Dec 2026 13:34:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xgR9S-0005t7-7r; Wed, 23 Dec 2026 13:33:35 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xgR9Q-0002Jd-7l; Wed, 23 Dec 2026 13:33:26 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BNG0JPZ3978766; Wed, 23 Dec 2026 18:33:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=pp1; bh=0TXKWczj8EiclVH2c+tH8fmjeEk7o5
 gDE41DzuM3/a0=; b=MyVZ9WsFGtcAPbTs8Kr+ZUMXxj/wH8ZHeaw8LpMMGsM9KM
 FbVnCVQolLcJDrZtxuldB2YaABLeeC7okHmxMRKCGe8gF94P4eOgS6eu3MnNlI9n
 J91N+00jQUab+FJxpTj1AWPSgYNGQ7Y1v1saC1nYfNaCJ9/uB8+ZcQSkZDGyvcpw
 8f4jSKdhucYI16eJWOWYvylFBUG/cPPGCv1tH50tL2UWwnSaYiEOgb8VqJmrh+3g
 /4yTU5SEktMwnfPCdAbRwD0mt+vg32nS/avcVz2lzd7DfhaFAbPin/9EubIk44Td
 LWNJ4z/yV0BWUFY8sXt2tNPkb5cwI+vae0xrKcAg==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmkk5rh-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 23 Dec 2026 18:33:13 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BNFpBcm3615525; Wed, 23 Dec 2026 18:33:12 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp5rh5cf5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 23 Dec 2026 18:33:12 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com
 [10.39.53.228])
 by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BNIXBeO57803086
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 23 Dec 2026 18:33:11 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 2C4375804B;
 Wed, 23 Dec 2026 18:33:11 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5D19058067;
 Wed, 23 Dec 2026 18:33:05 +0000 (GMT)
Received: from Amits-MacBook-Pro-2.local (unknown [9.124.213.54])
 by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
 Wed, 23 Dec 2026 18:33:04 +0000 (GMT)
Date: Thu, 24 Dec 2026 00:02:40 +0530
From: Amit Machhiwal <amachhiw@linux.ibm.com>
To: BALATON Zoltan <balaton@eik.bme.hu>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>
Cc: Amit Machhiwal <amachhiw@linux.ibm.com>,
 Chinmay Rath <rathc@linux.ibm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Frederic Barrat <fbarrat@linux.ibm.com>,
 Aditya Gupta <adityag@linux.ibm.com>, Glenn Miles <milesg@linux.ibm.com>,
 Gautam Menghani <gautam@linux.ibm.com>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Nikhil Kumar Singh <nikhilks@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-ppc@nongnu.org,
 qemu-devel@nongnu.org
Subject: Re: [PATCH 2/5] target/ppc: Add Power12 exception model
Message-ID: <20261223235020.89433899-74-amachhiw@linux.ibm.com>
Mail-Followup-To: BALATON Zoltan <balaton@eik.bme.hu>, 
 Harsh Prateek Bora <harshpb@linux.ibm.com>, Chinmay Rath <rathc@linux.ibm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Frederic Barrat <fbarrat@linux.ibm.com>, 
 Aditya Gupta <adityag@linux.ibm.com>, Glenn Miles <milesg@linux.ibm.com>, 
 Gautam Menghani <gautam@linux.ibm.com>,
 Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Nikhil Kumar Singh <nikhilks@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-ppc@nongnu.org, 
 qemu-devel@nongnu.org
References: <20261223061629.35016-1-amachhiw@linux.ibm.com>
 <20261223061629.35016-3-amachhiw@linux.ibm.com>
 <3956ac43-2bda-8219-3410-3a118d891891@eik.bme.hu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <3956ac43-2bda-8219-3410-3a118d891891@eik.bme.hu>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: yX_QTWueBmLFxTyJeFvcLKPRgXGHeebQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA3MSBTYWx0ZWRfXxb9gpQLh9NQG
 C3cahhdXdZNSXHAINibUzU9gaxRd7a9ND5fB4BmR8k+M/AKzblIUiH4dABS77RR/yICv3a6OX/a
 l+mRoNDQ0uMS3QqoxoTmearBScWDOAI=
X-Proofpoint-ORIG-GUID: GqLKDrWbja5VspF1IlOnwN7fHylBfD5j
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b2c13e9 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=_Ka5qkGeuXCeT1gs5zIA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA3MSBTYWx0ZWRfXw34j6agvPjig
 PLyF6xra/fB+lm9d/wvbxDoJAoA24EFkXbO67SQm5QN6hc7fBf3RpF2AzQ/XjiabOSgVbhKA0T1
 lM+KvAsNSDxWADwqMO7WIZ8Cm2T7x0wGZwCH6M6sssGOJ2kFJYtwvxUTwwu6PGSmGj4Tig8TimU
 OHzQ5BXqkosMtFw0BPIve/SEnbUybjX+nk7S86w03lpZFtOxlYLEgoKYRbPpU+iSD9Y/9IieeLj
 Z6ARh3H231riyo5mCUVe891S+G05MtegxuF+6q1HUScn8J3mQMmBcKJ0x1sTwiWfp03M+Ccw/9Y
 xlYQerHbXjijDwrXO+GJ5yNarX2AuS5oWZ1SGys670YzhBscsyncJm7Duhk4rd1aQYKsVa0HjAz
 9iQH1cnT5mPbhvXd4fEhZVoq8A4xp1Wk0aleCuEWPum/6g/VOsZsGBfZkuilVAW4tb1/FtyAnNr
 8nzTxPsEc1JuMXhY7jg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230071
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=amachhiw@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi BALATON,

Thanks for the review.

On 2026/12/23 01:34 PM, BALATON Zoltan wrote:
> On Wed, 23 Dec 2026, Amit Machhiwal wrote:
> > From: Frederic Barrat <fbarrat@linux.ibm.com>
> > 
> > Add the POWERPC_EXCP_POWER12 exception model, same as Power10/Power11,
> > and handle it wherever the Power11 exception model is handled.

<snip>

> > @@ -222,6 +222,8 @@ typedef enum powerpc_excp_t {
> >     POWERPC_EXCP_POWER10,
> >     /* POWER11 exception model           */
> >     POWERPC_EXCP_POWER11,
> > +    /* POWER12 exception model           */
> > +    POWERPC_EXCP_POWER12,
> 
> It's up to you but if there's no difference in the exception model why add a
> new constant for it? I think we could also remove POWERPC_EXCP_POWER11 and
> just use POWERPC_EXCP_POWER10 for Power11 and 12 until this will have
> differences modelled rather than adding a new constant for it which is just
> repeated everywhere where POWERPC_EXCP_POWER10 and POWERPC_EXCP_POWER11
> appears. (In fact even Power10 seems to reuse Power9 exception handling so
> maybe even POWERPC_EXCP_POWER10 is not needed.) I think a POWERPC_EXCP_*
> constant means a family of CPUs with similar exception handling like the
> other ones which are shared by multiple CPUs so unless the Power12 has
> something unique that needs a new constant to differentiate I don't think we
> need a new constant for it. Currently there seems to be no branch or check
> for POWERPC_EXCP_POWER12 that is not shared with POWERPC_EXCP_POWER9 as far
> as I see.

You're right.  I added the constant to follow what Power11 did, but there's no
Power12 exception behaviour that differs from Power11 today, so it is just
another alias repeated in the case lists.

I can drop this patch in v2 and have Power12 use POWERPC_EXCP_POWER11.  If
Power12 ever needs its own exception behaviour, the constant can be added back
then.

@Harsh, what are your views on this?

Also, I'll leave removing POWERPC_EXCP_POWER10/11 out of this series.  Nothing
in the exception paths distinguishes them any more, but POWERPC_EXCP_POWER9 is
still used to tell POWER9 from later CPUs in ppc64_v3_get_pate() (PTCR[PATS])
and in the pnv core thread-state read, so folding POWER10 into POWER9 needs
those two reworked first.  That seems better as a separate cleanup.

> 
> >     /* PPE42 exception model            */
> >     POWERPC_EXCP_PPE42,
> > } powerpc_excp_t;
> > diff --git a/target/ppc/cpu_init.c b/target/ppc/cpu_init.c
> > index 7f3036d903ea..b1a2a25c8486 100644
> > --- a/target/ppc/cpu_init.c
> > +++ b/target/ppc/cpu_init.c
> > @@ -7684,6 +7684,7 @@ void ppc_cpu_dump_state(CPUState *cs, FILE *f, int flags)
> >     case POWERPC_EXCP_POWER8:
> >     case POWERPC_EXCP_POWER9:
> >     case POWERPC_EXCP_POWER10:
> > +    case POWERPC_EXCP_POWER12:
> 
> Is POWER11 deliberately missing here and if so is POWER12 needed?

As far as I can tell it's an oversight from the Power11 patch rather than
deliberate.  Since patch 2 goes away, Power12 won't touch ppc_cpu_dump_state()
in v2 and I'll leave that gap alone here.

I'll wait for some time before sending a v2, to see if there is any further
feedback on the other patches.

Thanks,
Amit

