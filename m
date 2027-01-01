Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4DFC606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 17:19:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=oKfTBDXK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjgHs-0005Ac-Ah; Fri, 01 Jan 2027 12:19:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xjgHi-00050u-CO; Fri, 01 Jan 2027 12:19:22 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xjgHg-0006eZ-J1; Fri, 01 Jan 2027 12:19:22 -0500
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 701F0Hiq4170435; Fri, 1 Jan 2027 17:19:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=sv/gyh
 2/7yYsdHT3TbmtQfNrdQU+RSkV6+lV5yNaMCE=; b=oKfTBDXKPQ6PGHJ8KHGs9H
 fSD4wUtjxeFDRD1OQ7Ge8T9eC+lNt2QF7FyPBCRGL8ARrgXo90nZZNlMnjtW1w0c
 tK64IF6QUcR6ADpb9ayaiHl7T3NCVPl5HFGVQ6kgWrc8HSfvU2EE5/LUS/njTP6h
 x7Sj941lFrIX9Oe2DubYdDooVOx4p+8SvGf3tBNoHQTuEcRVAvah0CT9dKR5zjDM
 T7zOzeogDl0qbuxwJQSIkQfdjYtMliWR9Mi24zFZh3DdHcNJ8N17TsWuMGxkuNDs
 rpthtH/8mvd8s+9I/hj/kQ5Um0mgFDKhNYvpse2eoEgdXgcc2+eiDS2Ag2Q7JeLQ
 ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt30j5r8u-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 17:19:15 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 701EnQGX397905; Fri, 1 Jan 2027 17:19:15 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jwqabm33y-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 17:19:15 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com
 [10.39.53.231])
 by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 701HJDSE21758546
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 1 Jan 2027 17:19:14 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8CF0B58050;
 Fri,  1 Jan 2027 17:19:13 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id CF0AF58045;
 Fri,  1 Jan 2027 17:19:08 +0000 (GMT)
Received: from [9.43.66.178] (unknown [9.43.66.178])
 by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Fri,  1 Jan 2027 17:19:08 +0000 (GMT)
Message-ID: <be5dfc06-1ae1-4643-be24-b5dfac304730@linux.ibm.com>
Date: Fri, 1 Jan 2027 22:49:07 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/5] ppc/pseries: Add Power12 support for TCG pseries
 guests
To: Amit Machhiwal <amachhiw@linux.ibm.com>,
 Chinmay Rath <rathc@linux.ibm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Cc: Frederic Barrat <fbarrat@linux.ibm.com>,
 Aditya Gupta <adityag@linux.ibm.com>, Glenn Miles <milesg@linux.ibm.com>,
 Gautam Menghani <gautam@linux.ibm.com>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Nikhil Kumar Singh <nikhilks@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, BALATON Zoltan <balaton@eik.bme.hu>,
 Utkarsh Verma <uverma@linux.ibm.com>, qemu-ppc@nongnu.org,
 qemu-devel@nongnu.org
References: <20270101130144.32963-1-amachhiw@linux.ibm.com>
Content-Language: en-GB
From: Harsh Prateek Bora <harshpb@linux.ibm.com>
In-Reply-To: <20270101130144.32963-1-amachhiw@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA2NyBTYWx0ZWRfX7lk67t3+BA01
 x+KrT4U6V6Qowij3LGCJiPg44m2cIL/HQvejx7O51vYOPEDUgf5Ky6/EJxtAe0ACaQg5zibrUb0
 IbUCvis0RzXFKz2xYgTVMsOWqiNoJDU=
X-Proofpoint-GUID: uSSXXWzGzbuju3oJy7bZhq8dgdciZYaq
X-Proofpoint-ORIG-GUID: rBA6KkxkylZTUw5lcKTGEioPApDlJ9T4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA2NyBTYWx0ZWRfX3HJtzkthVutH
 bkrtkVVAChP2zFfuEl6UheRk4FdXhIING9Pe/OflSVKUgQqvuOPNyd42QwCya5NwIa3xiEB4PAc
 EyrDDqf0Kgz7OHNmOdnl3+6gCISYx/v4dhEg8WLU/n9sqbqJQwegm5MDr8Gmj4hjx70L6GBvmUi
 eJzLPdjZfOtEAwrWZt6uHcawsWpKl82yh6CZJqEWUhTn33Pt03DCsXL6YxR4QXawoOLyF1szlAM
 jJo/X39DUP0cMbF4LnHv2fZO7PCtBziI6JJ7pIjAD//6mIVTL13Mk+RYzS7sbuxdYVOjIrf6bU8
 N2RkvtkuP3sesCfKYAS6joUN2M/XFYSWhPxc0J0bVxEjMJb5PdkPdRjTO5U6U3v7gXRyRREO/9J
 K8XAtfQZFAjiYdxqLo0+iv62gAPc4682vKXmZPhjaBbBkt1QFW/93fMVVjplovJxoZXCEgKHtrv
 asJqFR87FUEW38UUpLA==
X-Authority-Analysis: v=2.4 cv=ScFi5fRu c=1 sm=1 tr=0 ts=6b37e014 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=f7IdgyKtn90A:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22
 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=QWWW4ULuOsft3SYhq1UA:9 a=QEXdDO2ut3YA:10
 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701010067
Received-SPF: pass client-ip=148.163.158.5; envelope-from=harshpb@linux.ibm.com;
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 01/01/27 6:31 pm, Amit Machhiwal wrote:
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

Queued, thanks!


