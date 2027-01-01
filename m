Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AF3B606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 06:47:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=k5gP0Z4c
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjWPM-0004eH-Ms; Fri, 01 Jan 2027 01:46:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xjWPL-0004e0-GI; Fri, 01 Jan 2027 01:46:35 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xjWPJ-0002Mn-Ph; Fri, 01 Jan 2027 01:46:35 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 7013U9cI2940701; Fri, 1 Jan 2027 06:46:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=pp1; bh=JzfggcMY2xzOe0BvhPZzdXjOzWyU46
 IRBxfaROQxtIE=; b=k5gP0Z4cRfPReUoHSGkGH4dC6ngh/F+5DLc/hD2SzAV7N+
 xMZhaMinq1kkADHXBZ0EXxoc2v0vNgO6POa3cnFF94xb/iBYixoOsbZ3B2WS7M6n
 +9cXHH6EofClxG2XRVx3ZM56Akqk2BRP33gVrm7iQj0M1BHRi+/RcCOY+w++CbN6
 0gzJOCB2g6PKyZRkouZW6uL056xF6f5QqXzn4y1lk+UX1orWWy2fWDXq93LOw/IS
 ub0hj4F+qlVi+Mkip+WjWLIDDqcthjdNfXrxdKFiGUWtOpNZbAGXzGBHt6hsDD7s
 DLIQoDYwvsr50m1TdG2Eg9ma1nl++IiWLc6Wv3CQ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt5344fuv-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 06:46:20 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 70134R0V3854205; Fri, 1 Jan 2027 06:46:19 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jwqabjk92-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 06:46:19 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 7016kHjF31851262
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 1 Jan 2027 06:46:17 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7795458062;
 Fri,  1 Jan 2027 06:46:17 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C963F58059;
 Fri,  1 Jan 2027 06:46:16 +0000 (GMT)
Received: from fedora (unknown [9.5.7.39])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTPS;
 Fri,  1 Jan 2027 06:46:16 +0000 (GMT)
Date: Fri, 1 Jan 2027 12:25:47 +0530
From: Amit Machhiwal <amachhiw@linux.ibm.com>
To: Chinmay Rath <rathc@linux.ibm.com>
Cc: Amit Machhiwal <amachhiw@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Frederic Barrat <fbarrat@linux.ibm.com>,
 Aditya Gupta <adityag@linux.ibm.com>, Glenn Miles <milesg@linux.ibm.com>,
 Gautam Menghani <gautam@linux.ibm.com>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Nikhil Kumar Singh <nikhilks@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>,
 BALATON Zoltan <balaton@eik.bme.hu>, qemu-ppc@nongnu.org,
 qemu-devel@nongnu.org
Subject: Re: [PATCH v2 0/5] ppc/pseries: Add Power12 support for TCG pseries
 guests
Message-ID: <20270101122349.d115cad0-2c-amachhiw@linux.ibm.com>
Mail-Followup-To: Chinmay Rath <rathc@linux.ibm.com>, 
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Frederic Barrat <fbarrat@linux.ibm.com>, Aditya Gupta <adityag@linux.ibm.com>, 
 Glenn Miles <milesg@linux.ibm.com>, Gautam Menghani <gautam@linux.ibm.com>, 
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Nikhil Kumar Singh <nikhilks@linux.ibm.com>, 
 Nicholas Piggin <npiggin@gmail.com>, BALATON Zoltan <balaton@eik.bme.hu>,
 qemu-ppc@nongnu.org, qemu-devel@nongnu.org
References: <20261228072803.5171-1-amachhiw@linux.ibm.com>
 <961a180e-5517-478b-a6f0-dad3bbd5a1e2@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <961a180e-5517-478b-a6f0-dad3bbd5a1e2@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDAyNSBTYWx0ZWRfXxiMihgu4ysZZ
 F7PxTbRSXQQsAKasScWIeg2VuJkEf6We5qB7FlFJTvPVTpoyOSopXqFep89pPNjygKlS8PnbARH
 xCVVfj/RhqCNgJS27CVfsRhgAE+MqumKR+wR4aq/c76BtaZRYyieDuZg5cprCD4KR2aoS8dpF5F
 uZAxPakMcxHHM2GTbVo4E7PkD656mIgFGPcQWvWgU3k2dm5/ximhkA+88ONF2xlgxusO56KgFHs
 x9RsclQiO4+hqWFCV0JgCMK0Ak9gE1TFK4S+6SAgaIlTgEKfvu0Rx/3nK92HVKXwL6QRCXN/J46
 0bCcv0mvspRoTM4kiBnUnQnvZmHg+NA46U5Ci2t9ONsgQta+qrm2K2gSckVQuaMHG6TQ4a4ffkm
 SEw0NpyAmkw0tJoJy7LMDYvcv8YwYdbb5oX4DK403t+kLRtlowIInEeQniWlfe8lrqhKPUKRcPX
 wg4GfOvOgVUiPnLTPaQ==
X-Authority-Analysis: v=2.4 cv=cLF1IVeN c=1 sm=1 tr=0 ts=6b374bbc cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=kj9zAlcOel0A:10 a=YY_-XKmoFe4A:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22
 a=VnNF1IyMAAAA:8 a=e5VpAnNPK_-QgKGYfp0A:9 a=CjuIK1q_8ugA:10
 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-GUID: 051PalTylj0UAkw5y86zsjkhfq25tKdJ
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDAyNSBTYWx0ZWRfX2UDjU1nhatI+
 SvYO+VeSvkS1zr0uhPmzd+I2vlgiBAL8WqUfz3cGzIvysVwaW/Yd5blka11bqZfewtp3igu3iLw
 /gS2B1rG+7u4qahM4Ihlb1yALiAVkzo=
X-Proofpoint-ORIG-GUID: rE3M_YvZeDz0DeyDq6C1xQ70U_K8Ruuu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 malwarescore=0
 phishscore=0 clxscore=1015 priorityscore=1501 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701010025
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=amachhiw@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chinmay,

On 2026/12/29 05:06 PM, Chinmay Rath wrote:
> 
> On 12/28/26 12:57, Amit Machhiwal wrote:
> > This series adds the Power12 processor (ISA 3.2, PVR 0x83) so that a
> > pseries guest can be booted with '-cpu power12' under TCG.
> > 

<snip>

> > Changelog:
> > ==========
> > v2:
> >    - Dropped "target/ppc: Add Power12 exception model" and, as suggested
> >      by BALATON Zoltan and Harsh, added a prep patch merging
> >      POWERPC_EXCP_POWER10 and POWERPC_EXCP_POWER11 into
> >      POWERPC_EXCP_POWER1x.  Power12 uses it, so no new exception model
> >      constant is added.
> >    - The merge also covers POWER11 in ppc_cpu_dump_state(), where it was
> >      missing (BALATON Zoltan).
> >    - Rebased on current master.
> LGTM.
> Reviewed-by: Chinmay Rath <rathc@linux.ibm.com>

Thanks for the review.

> 
> Couple follow-up nits :
> 1. This was already discussed in the v1. But FWIW, I too am of the opinion
> that it would make sense to merge the Power9 exception model into it the new
> merged exception model. Else it might give the wrong impression that it is
> functionally distinct. Of course that would require the check in
> ppc64_v3_get_pate and the pnv thread-state read to rely on some other
> parameter to identify Power9 and the new excp model could not longer be
> named EXCP_POWER1x.
> 
> 2. We may wanna check if any of the other duplicates are worth merging as a
> followup. For instance, the ppc_pvr_match_power{10,11,12} are essentially
> the same functionally, apart from one variable.

Yeah, I have some thoughts arounds these and will take them as a follow up.

Thanks,
Amit

