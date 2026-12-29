Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 554AB606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:37:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GTPITrNX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiVVd-0004Zx-Vf; Tue, 29 Dec 2026 06:36:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xiVVc-0004Zc-PC; Tue, 29 Dec 2026 06:36:52 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xiVVa-0003Wq-OZ; Tue, 29 Dec 2026 06:36:52 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BT80DB01548601; Tue, 29 Dec 2026 11:36:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=SEihGz
 j15IbQ1W101zYJxWp7Uooaw2FJAijL+qizIHs=; b=GTPITrNX+E2zJC22wcFpUI
 CDANTHCgMEHDaPuMvnirD7Q4HbKjGEpYcysmvaflfkAnA6sMXHjGmNmBfpU9ARiA
 6BsnSI3zusDKFlVuAoVVZVMMXztBMP68kEk4r3DzeXpy1+D2orrIgQ61f+RKEApP
 igkfG1WvHX+NZIaDLpuNdZFazpjfXwEJqhved8vc1lOmFXOUbsy868NDSmRMlowP
 mIFPEeF58GcXwA2Qa5tvBfHzXLP+RLJRCJdPRocChwwOEQxdFjzCBB/js2Vr10uP
 23nv7yC0Md62Pb8gFdOCL+Tk5OY7aVfuWUIl1pC0fpFKcWHe7IUE3rVcKjFiGfYA
 ==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt58r225j-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 29 Dec 2026 11:36:37 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BT7nRNx2498961; Tue, 29 Dec 2026 11:36:36 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jtqwpyxg5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 29 Dec 2026 11:36:36 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (smtpav05.wdc07v.mail.ibm.com
 [10.39.53.232])
 by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BTBaZhm23528070
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 29 Dec 2026 11:36:36 GMT
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9360A58061;
 Tue, 29 Dec 2026 11:36:35 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D9DD958043;
 Tue, 29 Dec 2026 11:36:30 +0000 (GMT)
Received: from [9.111.59.174] (unknown [9.111.59.174])
 by smtpav05.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 29 Dec 2026 11:36:30 +0000 (GMT)
Message-ID: <961a180e-5517-478b-a6f0-dad3bbd5a1e2@linux.ibm.com>
Date: Tue, 29 Dec 2026 17:06:29 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/5] ppc/pseries: Add Power12 support for TCG pseries
 guests
To: Amit Machhiwal <amachhiw@linux.ibm.com>,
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
References: <20261228072803.5171-1-amachhiw@linux.ibm.com>
Content-Language: en-US
From: Chinmay Rath <rathc@linux.ibm.com>
In-Reply-To: <20261228072803.5171-1-amachhiw@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0NSBTYWx0ZWRfX8vWTwxbRuI+1
 hHo5ExCNlfz/4CfLmdJFCs8ZvhANuyTpePdd+l5CNhrNhR7pr1o2zaetvdCSl7l7ji+7aZX4ev+
 JTYl1y4C8TwJypS3qmKsY7qi4L7ADG6Q2I9KdTUabT/eXk4/be+88i+TXsYkhBNoiMOUN3O+N14
 3dQl/X7R/9ZCwWYB//U1IiWpD98moVXhM7inrEA3HgU9I3vCfRXKMOWdnz6rGuCWXXFkHs8RyXg
 Efqpp5BW6BY+muXUfZhKwzh8Ga55n/9J3RZqSx29vZje3XYXHVGS84X5lUfGsUB80ONq15LXC1O
 bW5LwCxedu3fWUGWKCu9MzOsHY78hw1m40oApcBJbKkG979aBve/GnpoWG1UgSbG6pE4wrgaWxj
 TO+/OUVJaiW+13Ibh0iMUx8crt6ot7KdBBO8W6LYjJQ5A99xSUX6dpZ1xW7MjiB4cvtG3rOb/va
 jF8GHC1LrX/NhaTL3qQ==
X-Authority-Analysis: v=2.4 cv=IuSL47/g c=1 sm=1 tr=0 ts=6b339b46 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=QWWW4ULuOsft3SYhq1UA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: q-jyp26xYPx67-OQil39cit9gDO33bty
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0NSBTYWx0ZWRfXzbvJKTH6BcsQ
 YkZKdEKmU5puM5rHiCybGN5RIJLsnP778N0zcqnWruvXsUS5yrLRu1QWydzmidCc1ny821r3bIZ
 AqJS0vWTCpoVd+BVgznUS5I4+C5nnlo=
X-Proofpoint-ORIG-GUID: 7kYLgiTcxaxmpSd7BUDDcXBJmczRN4Vx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0
 spamscore=0 impostorscore=0 bulkscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290045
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


On 12/28/26 12:57, Amit Machhiwal wrote:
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
>     -cpu POWER12                             "Power12 (architected) 0x830100 0xf000008"
>     -cpu POWER12 + max-cpu-compat=power11    "Power11 (architected) 0x830100 0xf000007"
>     -cpu POWER12 + max-cpu-compat=power10    "POWER10 (architected) 0x830100 0xf000006"
>     -cpu POWER11                             "Power11 (architected) 0x821200 0xf000007"
>     -cpu POWER11 + max-cpu-compat=power10    "POWER10 (architected) 0x821200 0xf000006"
>     -cpu POWER11 + max-cpu-compat=power9     "POWER9 (architected) 0x821200 0xf000005"
>     -cpu POWER10                             "POWER10 (architected) 0x801200 0xf000006"
>     -cpu POWER10 + max-cpu-compat=power9     "POWER9 (architected) 0x801200 0xf000005"
>
>     For -cpu POWER12, lscpu/cpuinfo show the PVR as 1.0 (pvr 0083 0100).
>
> 2. '-cpu help' lists power12_v1.0 and the power12 alias.
>
> 3. 'make check-qtest-ppc64' passes (34/34).
>
> Changelog:
> ==========
> v2:
>    - Dropped "target/ppc: Add Power12 exception model" and, as suggested
>      by BALATON Zoltan and Harsh, added a prep patch merging
>      POWERPC_EXCP_POWER10 and POWERPC_EXCP_POWER11 into
>      POWERPC_EXCP_POWER1x.  Power12 uses it, so no new exception model
>      constant is added.
>    - The merge also covers POWER11 in ppc_cpu_dump_state(), where it was
>      missing (BALATON Zoltan).
>    - Rebased on current master.
LGTM.
Reviewed-by: Chinmay Rath <rathc@linux.ibm.com>

Couple follow-up nits :
1. This was already discussed in the v1. But FWIW, I too am of the 
opinion that it would make sense to merge the Power9 exception model 
into it the new merged exception model. Else it might give the wrong 
impression that it is functionally distinct. Of course that would 
require the check in ppc64_v3_get_pate and the pnv thread-state read to 
rely on some other parameter to identify Power9 and the new excp model 
could not longer be named EXCP_POWER1x.

2. We may wanna check if any of the other duplicates are worth merging 
as a followup. For instance, the ppc_pvr_match_power{10,11,12} are 
essentially the same functionally, apart from one variable.

Thanks,
Chinmay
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
> base-commit: 90f510207ed9b3dbef2ac81bd89fcbe0e8b07093

