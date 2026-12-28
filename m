Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41BBE606A682
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 14:37:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ID1qFccG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiBqJ-0005d9-Kh; Mon, 28 Dec 2026 09:36:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gautam@linux.ibm.com>)
 id 1xiBqE-0005ci-4Z; Mon, 28 Dec 2026 09:36:50 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gautam@linux.ibm.com>)
 id 1xiBqC-0000vz-D3; Mon, 28 Dec 2026 09:36:49 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BSC0D9f938478; Mon, 28 Dec 2026 14:36:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=pp1; bh=RYWWGeZNnm6OTcv3kn9B1u1K3xte8I
 62f2GzfCodPt8=; b=ID1qFccGSIkPfw/tQxuaEwIS5SXyO2DKlUO4wGPv33NI6c
 o7S+pUPYlE/FEl743QxeOnGM4MaGA+QEoHPZDNj4g2WWBO9SbAqiXKw9u2iLxc3W
 c0LtmPdI7+E7XOtwWU9qfKwlcPSwejHty0aztlvVDbkarVJxBK9icSWNNvw2/+Me
 BZOgFh2u5dd2ppgY/jZZ4TjYOsYFayWd1YQcjFISuyQ218b9DdJBN0j51R6WNGY9
 Y2tNuplnFWSbF1IGl7wnaajE6q/vmKxFRkxyRNyThjuJJsn/cl43IWhMGzDH6jUc
 qwbAnFRmEi8QTnw/gPR7MNSXUsqD1cP3JPn6rXHQ==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt533q0a7-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 28 Dec 2026 14:36:41 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BSBw1Vv2900642; Mon, 28 Dec 2026 14:36:41 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jtrwjmqer-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 28 Dec 2026 14:36:41 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com
 [10.39.53.229])
 by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BSEadIH20841092
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 28 Dec 2026 14:36:39 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A893258058;
 Mon, 28 Dec 2026 14:36:39 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9E1C75805C;
 Mon, 28 Dec 2026 14:36:34 +0000 (GMT)
Received: from li-fbf77acc-29ba-11b2-a85c-e8e934f50a46.ibm.com (unknown
 [9.39.25.170]) by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
 Mon, 28 Dec 2026 14:36:34 +0000 (GMT)
Date: Mon, 28 Dec 2026 20:06:29 +0530
From: Gautam Menghani <gautam@linux.ibm.com>
To: Amit Machhiwal <amachhiw@linux.ibm.com>
Cc: Chinmay Rath <rathc@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Frederic Barrat <fbarrat@linux.ibm.com>,
 Aditya Gupta <adityag@linux.ibm.com>, Glenn Miles <milesg@linux.ibm.com>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Nikhil Kumar Singh <nikhilks@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>,
 BALATON Zoltan <balaton@eik.bme.hu>, qemu-ppc@nongnu.org,
 qemu-devel@nongnu.org
Subject: Re: [PATCH v2 0/5] ppc/pseries: Add Power12 support for TCG pseries
 guests
Message-ID: <azJzjS3asUDX1gy-@li-fbf77acc-29ba-11b2-a85c-e8e934f50a46.ibm.com>
References: <20261228072803.5171-1-amachhiw@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261228072803.5171-1-amachhiw@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA1NiBTYWx0ZWRfX4qZYB2kjq8IE
 BBz8LvLKH25+On8GnWRlh1gwP9MLeIA8phxGyUH6QE3XXcVQuyy/xvs10gch+hYFuYLPRKQEbG6
 thk+wMz+DXI6Dhuj8TIhFPITTWNcApR2n4MJCNGARPV7u9ce6b/C+Rl8gpYc61Y8zCUjLmVrNJx
 CWwtiVeIPTjjNWcwpN4J0fDJewLGtoZUZPX6K3HbciT2kNOdsKp3MLr2TRPGa5JNRxwl4+jXyab
 zWfLNHQ23jHSDlBtotUeKF9cAmYeQ/5Vv80EjUT/tSkcjthvuq82uI9lQ7nKx7hgEjeV3RkoSs2
 UxHtFP07lQzbq3En27AAaATgLrn1/NQ/ZxFG3PglrsQhw4QlJgWT/pOUy6TCtBenAE7EZe/Vr3b
 HUoe+KibKdFJosftg9gL6OoS0tXxzcC18m0iQXKr6KMY8YnVMomw93SIq73Mhvlv2gGIcsaC28P
 qHx7gLMwvFIcuoKYFlw==
X-Authority-Analysis: v=2.4 cv=cLF1IVeN c=1 sm=1 tr=0 ts=6b3273fa cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8
 a=xT-coUNcUZN-ZZ9YISkA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: cq16qK5865x_rR5Sz4a4BzM6O0pnPNe1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA1NiBTYWx0ZWRfX8Hyl8Y3ibiV4
 eGg/gY1i1C0ao/6jw63afcrwIyGBHAi5F83DO0FnM3g7KpH4KR2WEhfF6exs/jrPdqXQrjWt1nX
 IvAr+Q6CbQIwjdrOp500WlsTS21ztIM=
X-Proofpoint-ORIG-GUID: Sx_8X9tUAVM4TvogtZlrujaz1EN-kBQ2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 malwarescore=0
 phishscore=0 clxscore=1011 priorityscore=1501 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280056
Received-SPF: pass client-ip=148.163.156.1; envelope-from=gautam@linux.ibm.com;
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 12:57:58PM +0530, Amit Machhiwal wrote:
> This series adds the Power12 processor (ISA 3.2, PVR 0x83) so that a
> pseries guest can be booted with '-cpu power12' under TCG.
> 
> Power12 is modelled the same way Power11 was: it reuses the Power10
> initialisation, and differs from it only by the PVR, the logical PVR,
> the ISA 3.2 PCR compat bit and the ISA 3.2 insns flag.
> 
> Patch 1 merges POWERPC_EXCP_POWER10 and POWERPC_EXCP_POWER11 into a
> single POWERPC_EXCP_POWER1x exception model, which Power12 then shares.
> Patch 2 adds PCR_COMPAT_3_20, the logical PVR for ISA 3.2 and the
> "power12" compat mode.
> Patch 3 adds the Power12 DD1.0 CPU model.
> Patch 4 adds the Power12 sPAPR CPU core type.
> Patch 5 lists Power12 in the pseries documentation.


LGTM, I boot-tested the following scenarios for both the host and guest:

1. P12 native
    - Host : ok
    - kvm guest: ok
    
2. P11 compat
    - Host : ok
    - kvm guest: ok
    
3. P10 compat
    - Host : ok
    - kvm guest: ok

Tested-by: Gautam Menghani <gautam@linux.ibm.com>


