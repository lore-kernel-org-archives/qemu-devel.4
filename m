Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9717A606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 06:38:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=nKmL4RA3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgcSL-0000WW-Qi; Thu, 24 Dec 2026 01:37:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xgcSJ-0000W4-Jh; Thu, 24 Dec 2026 01:37:39 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xgcSG-0001fo-7M; Thu, 24 Dec 2026 01:37:39 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BO5UYiB1462404; Thu, 24 Dec 2026 06:37:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=pp1; bh=zWfALHlwIiX2BGqSv7w8woXzkczktm
 soX/akWmY/0x8=; b=nKmL4RA3QT2Lh6dI44zM3TkvjJN7m/bJ3eLrvRrKzRJHRu
 XHJlS5zzy92dqAhj1EZFknLO4wd/PcbsKii0/jFIGvfaidIbiKCVqNcqpF0zW1+X
 UpEMeXEV/DYwPBiBCsdv2Fl+XqnquZsVjtDJOE0lAAZNYotNEtDHmO+LIKYITnKt
 9F37eEqlxrJA+RAXTswbmLQQ2B2fbV+CWOhnCG6mdB4Irv43hFgZVP/QHuB8ecWe
 1JODr/I+fwcI0iZYRHXlQWLN5PqrLgQJsWbV7mzR3bVVN9SV9oRWNiwIsv74eJb1
 qaCtL9wbtCJom0l+C+EtCqhPA7XHM1hq1YL8LA/A==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmkmyhy-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 24 Dec 2026 06:37:28 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BO5YSG12264556; Thu, 24 Dec 2026 06:37:27 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jr40vmgrf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 24 Dec 2026 06:37:27 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BO6bQGM22217404
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 24 Dec 2026 06:37:27 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E562158058;
 Thu, 24 Dec 2026 06:37:26 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 45CBB58057;
 Thu, 24 Dec 2026 06:37:26 +0000 (GMT)
Received: from fedora (unknown [9.5.7.39])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTPS;
 Thu, 24 Dec 2026 06:37:26 +0000 (GMT)
Date: Thu, 24 Dec 2026 12:16:52 +0530
From: Amit Machhiwal <amachhiw@linux.ibm.com>
To: Harsh Prateek Bora <harshpb@linux.ibm.com>
Cc: BALATON Zoltan <balaton@eik.bme.hu>, Chinmay Rath <rathc@linux.ibm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Frederic Barrat <fbarrat@linux.ibm.com>,
 Aditya Gupta <adityag@linux.ibm.com>, Glenn Miles <milesg@linux.ibm.com>,
 Gautam Menghani <gautam@linux.ibm.com>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Nikhil Kumar Singh <nikhilks@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-ppc@nongnu.org,
 qemu-devel@nongnu.org
Subject: Re: [PATCH 2/5] target/ppc: Add Power12 exception model
Message-ID: <20261224120652.ebcdda23-95-amachhiw@linux.ibm.com>
Mail-Followup-To: Harsh Prateek Bora <harshpb@linux.ibm.com>, 
 BALATON Zoltan <balaton@eik.bme.hu>, Chinmay Rath <rathc@linux.ibm.com>, 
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
 <20261223235020.89433899-74-amachhiw@linux.ibm.com>
 <e6c549ee-555f-4fe4-bbd9-08448997dce2@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e6c549ee-555f-4fe4-bbd9-08448997dce2@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: OUwRnaKOmJye29ncuTvsT4LyzA-XFhkE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyNSBTYWx0ZWRfX0Cj4kfOGQO2i
 +SDjWO+VWfu6T4BOGCGfCtPiW6gWSW/LWKKFWrEVV/5FEEQAAEFu20AW9HWIXhxkbaytnmUBFd/
 stSenHAAzkOKBxvM4XL/HEf4mo3NSB8=
X-Proofpoint-ORIG-GUID: EdLzTd-IwFMBq4SsZ75k1SdSTLes1DkH
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b2cbda9 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=Nxi4Zv_lfKjc0H7aD88A:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyNSBTYWx0ZWRfX9Jy8PH+HNFi+
 oEKX6B6qVytkUIUWSbv8YKkXnjm09jiy/GrzTpfG+j8h5cV31bMpFeHJqC+d1TESnx+ZsBoEooT
 mvo48iRGS02LrvRvKuSybhRh5a+XNGdecdNHUsMexMTg/sF7hT1U//8mzQw7piWppZAU+npF6al
 jaUk+Be2IwbzypSwObZhFoUr2t6xVpsfO9DLFgbvyZb7sk1X4GNiZD27NEaT4oZ5paNW8PnUKT8
 bnY+4P7QSptxVtegWi3BNdvawLjlxQixesscF102gbH+ZsYwg7imIUTxRmaLncDPck4LVCLNx1X
 q87iM1S6S9mKfAoued5pEB9DwLnzTjBI0uOEAN/pa++fzH+EE9ro05vZIfLxwY04fquVrs0sdjg
 pozGPexfVwOTjcwmfDlNlFaHudUYGOGsjzNg82lvHy6K5dH+12DCLvDXk2kQNXxCQqgLI+hHCCq
 AemZlU/IRFneQcoMiRQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1011 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240025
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

On 2026/12/24 12:48 AM, Harsh Prateek Bora wrote:
> 
> 
> On 24/12/26 12:02 am, Amit Machhiwal wrote:
> > Hi BALATON,
> > 
> > Thanks for the review.
> > 
> > On 2026/12/23 01:34 PM, BALATON Zoltan wrote:
> > > On Wed, 23 Dec 2026, Amit Machhiwal wrote:
> > > > From: Frederic Barrat <fbarrat@linux.ibm.com>
> > > > 
> > > > Add the POWERPC_EXCP_POWER12 exception model, same as Power10/Power11,
> > > > and handle it wherever the Power11 exception model is handled.
> > 
> > <snip>
> > 
> > > > @@ -222,6 +222,8 @@ typedef enum powerpc_excp_t {
> > > >      POWERPC_EXCP_POWER10,
> > > >      /* POWER11 exception model           */
> > > >      POWERPC_EXCP_POWER11,
> > > > +    /* POWER12 exception model           */
> > > > +    POWERPC_EXCP_POWER12,
> > > 
> > > It's up to you but if there's no difference in the exception model why add a
> > > new constant for it? I think we could also remove POWERPC_EXCP_POWER11 and
> > > just use POWERPC_EXCP_POWER10 for Power11 and 12 until this will have
> > > differences modelled rather than adding a new constant for it which is just
> > > repeated everywhere where POWERPC_EXCP_POWER10 and POWERPC_EXCP_POWER11
> > > appears. (In fact even Power10 seems to reuse Power9 exception handling so
> > > maybe even POWERPC_EXCP_POWER10 is not needed.) I think a POWERPC_EXCP_*
> > > constant means a family of CPUs with similar exception handling like the
> > > other ones which are shared by multiple CPUs so unless the Power12 has
> > > something unique that needs a new constant to differentiate I don't think we
> > > need a new constant for it. Currently there seems to be no branch or check
> > > for POWERPC_EXCP_POWER12 that is not shared with POWERPC_EXCP_POWER9 as far
> > > as I see.
> > 
> > You're right.  I added the constant to follow what Power11 did, but there's no
> > Power12 exception behaviour that differs from Power11 today, so it is just
> > another alias repeated in the case lists.
> > 
> > I can drop this patch in v2 and have Power12 use POWERPC_EXCP_POWER11.  If
> > Power12 ever needs its own exception behaviour, the constant can be added back
> > then.
> > 
> > @Harsh, what are your views on this?
> > 
> 
> Ideally, we could just have POWERPC_EXCP_POWER1x like we have 'x' suffix
> for some of the other CPU families. I think we can just merge the
> _POWER10 and _POWER11 into _POWER1x as a prep patch, which would also
> fix the gap in ppc_cpu_dump_state, and will just work for P12 as well.

Sure, sounds good to me.  Will send the v2 with this change soon.

Thanks,
Amit

