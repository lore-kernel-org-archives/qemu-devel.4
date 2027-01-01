Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00D32606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 16:20:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BipvEsap
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjfME-0004Dx-2G; Fri, 01 Jan 2027 11:19:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xjfM9-0004Bs-To; Fri, 01 Jan 2027 11:19:53 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xjfM7-0000l1-Pw; Fri, 01 Jan 2027 11:19:53 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 701F08xq072942; Fri, 1 Jan 2027 16:19:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=HlvThZ
 r47ZRus5o5wM9TmFQnDJERALEVgHXfeKir9Ok=; b=BipvEsapYz1CRvnQ5XxpY1
 LHxVUfFzNDaclkEzSvOadyRDbCpap/IpAVJfC+PQBZiUQC1LhkX5DYNz5oF3eEgp
 Wvqyo4yE5MQL+lDCaRrPF0mtNPq1V4aqHTjCLgUOZ7sBYFDrOlC7ocTGrYTbAndT
 Z6w3VQTOfXYrmfws0kupDlcwRnebBxdD3zJvmfWaqhrq4OPvMkT/xPs+Rrs9LpsF
 5XldOkkH+wMo7+Dqtl5NmfH0d9uX/UXfk/O7L1IKGFAvQYwSTGOvRj+v/cWk+B+P
 REqspH8eo7pb9YLzFIhN/ISDKensb03QQ/KwsjgvzBFGNNjGLNK9efcCxPP5TVBg
 ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt5345p1u-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 16:19:44 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 701EnX5J3429401; Fri, 1 Jan 2027 16:19:44 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jx7g9s98m-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 16:19:44 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 701GIkYi27591402
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 1 Jan 2027 16:18:46 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 80AD058054;
 Fri,  1 Jan 2027 16:19:42 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 2B7105805D;
 Fri,  1 Jan 2027 16:19:35 +0000 (GMT)
Received: from [9.43.69.204] (unknown [9.43.69.204])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Fri,  1 Jan 2027 16:19:34 +0000 (GMT)
Message-ID: <975b29e4-6484-47b2-ae32-70a2156ab943@linux.ibm.com>
Date: Fri, 1 Jan 2027 21:49:33 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/5] ppc/pseries: Add Power12 support for TCG pseries
 guests
To: Amit Machhiwal <amachhiw@linux.ibm.com>,
 Chinmay Rath <rathc@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Cc: Frederic Barrat <fbarrat@linux.ibm.com>,
 Aditya Gupta <adityag@linux.ibm.com>, Glenn Miles <milesg@linux.ibm.com>,
 Gautam Menghani <gautam@linux.ibm.com>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Nikhil Kumar Singh <nikhilks@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>,
 BALATON Zoltan <balaton@eik.bme.hu>, qemu-ppc@nongnu.org,
 qemu-devel@nongnu.org
References: <20270101130144.32963-1-amachhiw@linux.ibm.com>
Content-Language: en-US, en-ZM
From: Utkarsh Verma <uverma@linux.ibm.com>
In-Reply-To: <20270101130144.32963-1-amachhiw@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA2MyBTYWx0ZWRfX7GB1ibtqmvGu
 IFgII08ScaZj7smP20biU3TR31W/rEWR3+mYSvy1HuFhqb0VaHbuRt309dh11aGp81ysZ+ME8k6
 plu/RKUEMd+83LPtHUioZAqUCclmK9b/AHb8PVKeHHnr5wzdajiAmICXl3+8Wp3MKFSrZzm1vtM
 7lpHC6arVhDE5tbS+BpmgsdCsMmQ+1999diKvgwj7A8xnzhEJ2T0yv+ST+z94B4a8Mj0xaFZx7K
 KXiteTupKe0/FCFMby4CX/uwVa3P1fY6S0doe3Det6dU0GufE22tESJ0qDIWPJdVaZgJL+Pan17
 fxizQseUABZZuwxJ2y/KzLrifv1MWAGDMfhWKIaA/7IljaDu99q9X2sfA/PTbwg4qw/q7zFINd8
 5ywu2aVmlU9SfVuAOZLn4RWIJ0X42CedFYE6+Y185LSRzdsTyPRVadP2FXR+qqQ1T7USdHSX2Yh
 mLnmPFx4o2o/h//IkMg==
X-Authority-Analysis: v=2.4 cv=cLF1IVeN c=1 sm=1 tr=0 ts=6b37d221 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22
 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=QWWW4ULuOsft3SYhq1UA:9 a=QEXdDO2ut3YA:10
 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-GUID: y694Uxa_uN5dDeFCx_gulQbulS14sfX9
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA2MyBTYWx0ZWRfX2ffl8L+s063R
 C7luVNwGSljjYUh+T0MP3RS0kHQcDwm5Wh9UkCq4xkR5EWm5JKNnnqWAQuMPHvz2lADCUtytCPh
 H2wbJqKFTLhleshc0mXmC1EeJEKikso=
X-Proofpoint-ORIG-GUID: 0aVeolSza0BWYsLLUEGufR6IPhZptYYf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 malwarescore=0
 phishscore=0 clxscore=1015 priorityscore=1501 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701010063
Received-SPF: pass client-ip=148.163.156.1; envelope-from=uverma@linux.ibm.com;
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

Hi Amit,

On 1/1/27 6:31 PM, Amit Machhiwal wrote:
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
> 
> Testing:
> ========
> 1. booted a Linux guest to a login prompt under TCG with
> 
>     '-machine pseries[,max-cpu-compat=<mode>] -cpu <cpu> -smp 2'
> 
>     for each of the following CPU and compat mode combinations (patch 1
>     touches the Power10 and Power11 exception models, so they are
>     covered as well):
> 
>     -cpu POWER12: native, max-cpu-compat=power11, max-cpu-compat=power10
>     -cpu POWER11: native, max-cpu-compat=power10, max-cpu-compat=power9
>     -cpu POWER10: native, max-cpu-compat=power9
> 
>     The guest reports the following (logical PVR):
> 
>     -cpu POWER12                             "Power12 (architected) 0x831100 0xf000008"
>     -cpu POWER12 + max-cpu-compat=power11    "Power11 (architected) 0x831100 0xf000007"
>     -cpu POWER12 + max-cpu-compat=power10    "POWER10 (architected) 0x831100 0xf000006"
>     -cpu POWER11                             "Power11 (architected) 0x821200 0xf000007"
>     -cpu POWER11 + max-cpu-compat=power10    "POWER10 (architected) 0x821200 0xf000006"
>     -cpu POWER11 + max-cpu-compat=power9     "POWER9 (architected) 0x821200 0xf000005"
>     -cpu POWER10                             "POWER10 (architected) 0x801200 0xf000006"
>     -cpu POWER10 + max-cpu-compat=power9     "POWER9 (architected) 0x801200 0xf000005"
> 
>     For -cpu POWER12, lscpu/cpuinfo show the PVR as 1.0 (pvr 0083 1100).
> 
>     The POWER11 and POWER10 results are unchanged from v2, as v3 only
>     changes the Power12 PVR.
> 
> 2. '-cpu help' lists power12_v1.0 and the power12 alias.
> 
> 3. 'make check-qtest-ppc64' passes (34/34).
> 
> Changelog:
> ==========
> v3:
>    - Use 0x00831100 for CPU_POWERPC_POWER12_DD1, i.e. set the SMT4 small
>      core bit like the POWER9, POWER10 and POWER11 PVRs (Utkarsh Verma).

Thanks for making this change and sending the new version.

>    - Collected the Tested-by from Gautam Menghani and the Reviewed-by
>      from Chinmay Rath, both given on the v2 cover letter, on all the
>      patches.
>    - Rebased on current master.
> 
> v2: https://lore.kernel.org/qemu-devel/20261228072803.5171-1-amachhiw@linux.ibm.com/
>    - Dropped "target/ppc: Add Power12 exception model" and, as suggested
>      by BALATON Zoltan and Harsh, added a prep patch merging
>      POWERPC_EXCP_POWER10 and POWERPC_EXCP_POWER11 into
>      POWERPC_EXCP_POWER1x.  Power12 uses it, so no new exception model
>      constant is added.
>    - The merge also covers POWER11 in ppc_cpu_dump_state(), where it was
>      missing (BALATON Zoltan).
>    - Rebased on current master.
> 
> v1: https://lore.kernel.org/qemu-devel/20261223061629.35016-1-amachhiw@linux.ibm.com/
> 

Everything looks good.
Reviewed-by: Utkarsh Verma <uverma@linux.ibm.com>


> Amit Machhiwal (3):
>    target/ppc: Merge POWER10 and POWER11 exception models into POWER1x
>    ppc/pseries: Add Power12 cpu type
>    docs/system/ppc: Add Power12 to the pseries supported processors
> 
> Frederic Barrat (2):
>    target/ppc: Add Power12 compat mode
>    target/ppc: Add Power12 DD1.0 model
> 
>   docs/system/ppc/pseries.rst  |  2 ++
>   hw/ppc/spapr_cpu_core.c      |  1 +
>   target/ppc/compat.c          | 29 ++++++++++------
>   target/ppc/cpu-models.c      |  3 ++
>   target/ppc/cpu-models.h      |  3 ++
>   target/ppc/cpu.h             | 11 +++---
>   target/ppc/cpu_init.c        | 66 ++++++++++++++++++++++++++++++++++--
>   target/ppc/cpu_init.h        | 10 ++++++
>   target/ppc/excp_helper.c     |  9 ++---
>   target/ppc/tcg-excp_helper.c |  3 +-
>   10 files changed, 111 insertions(+), 26 deletions(-)
> 
> 
> base-commit: a8576ec53c3204c6335270e7b71270da272bf56a


