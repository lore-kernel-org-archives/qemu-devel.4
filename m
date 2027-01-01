Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54B6D606A683
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 17:19:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hwHFBZ/N
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjgHG-0004g5-M5; Fri, 01 Jan 2027 12:18:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xjgHA-0004dq-KO; Fri, 01 Jan 2027 12:18:50 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xjgH4-0005Ck-Cm; Fri, 01 Jan 2027 12:18:48 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 701F0GS42836997; Fri, 1 Jan 2027 17:18:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=KlyyXF
 jQXhtsV19ygOwudY2M8t5ch4yWDOvyRELE93A=; b=hwHFBZ/NctyvVrf419W0rG
 c+JdAgoxFlzdsR4V51JCF/O08Xuxe22w1vqkAFgWO+bcp/FBRpLh4XXhYsasMLvu
 HQNjnS985fgXof/MKnh5uS6e2tRi+x36K0VDR6uTFbCMcCLq7wfeIsF/VZm+NpHV
 dafME0peXIB2g5FAXBvj+zDQxGdXDgoJk9x6uUnBfdQNMJBzYligHOe/3EDx0oXo
 YiOhF4SpdNrdYe9sVDZHrQue1afwHlWzBdkf37OZXzxOufQJmWtd3NtxJxkypHHQ
 AhhtT3bQJgxWsTQSuj1+DbiaTBvp7muShNCps4U/rmkfcHn0M+C9ZoAVQiI6SZfA
 ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt40edgfx-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 17:18:40 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 701EnKaT2736796; Fri, 1 Jan 2027 17:18:39 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jw595ff4t-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 17:18:39 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com
 [10.39.53.231])
 by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 701HHggt22020822
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 1 Jan 2027 17:17:42 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 69C9358050;
 Fri,  1 Jan 2027 17:18:38 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9646C58045;
 Fri,  1 Jan 2027 17:18:35 +0000 (GMT)
Received: from [9.43.66.178] (unknown [9.43.66.178])
 by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Fri,  1 Jan 2027 17:18:35 +0000 (GMT)
Message-ID: <70914f72-e41d-4b37-920d-fe31169d2cb7@linux.ibm.com>
Date: Fri, 1 Jan 2027 22:48:34 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/3] spapr: nested: Fix OOB read and return codes in
 H_GUEST_{GET,SET}_STATE
To: Utkarsh Verma <uverma@linux.ibm.com>, qemu-devel@nongnu.org,
 qemu-ppc@nongnu.org
Cc: Amit Machhiwal <amachhiw@linux.ibm.com>,
 Chinmay Rath <rathc@linux.ibm.com>, Gautam Menghani <gautam@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-stable@nongnu.org
References: <20261228084548.191523-1-uverma@linux.ibm.com>
Content-Language: en-GB
From: Harsh Prateek Bora <harshpb@linux.ibm.com>
In-Reply-To: <20261228084548.191523-1-uverma@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA2NyBTYWx0ZWRfX0Kisyh4eQRRb
 ZXB7xpMXSrsfgCThWPN/yDxjkyyw9jV39yJYLiwhDU6EKZ4HabymK05y6ZbpcePxlOt2CCtO9uC
 rrawH0ozVuxF+CeUHZvPrX/Q9gsaRj8=
X-Proofpoint-ORIG-GUID: GQORMgjGZkvy4YJHK-eDXohp1Sl6uHJ7
X-Proofpoint-GUID: buLUc2DuEpatGCYA1Q8JiX-fo04inW3R
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA2NyBTYWx0ZWRfXxItuIgswsPgN
 VMcnpYxln8+1Rd2XiZhRyJ621oSHFiw5xQpTiQn1d72kWi5leT2zg2E6cQ7dOziZ144bTCdJCw9
 pn0jFqORu1XXP2uiEvKqe3qUgET96MjRc6Z/djkU6ERz29L0evAWSmhFLxdKXBCg2GFDjL3i3wm
 5Fmfiqz33pK3REhZ+3nFRi4AoePb9lO6UW7gzP613cMejmUTJ5Tv+C+RFHqnix7PxcxBk8bixpU
 jQadS6gKX9bQ/M4JPOcZeU/ilDGl/9vqz96PsQ+Z3qDWIqBrmTH/DwuAAPrh30pEICsG6gF6/HP
 YBO+RkWm2wLeVbi0NDN+0fWGPp0gzGm7sNPNijEYZWAioGiwKPLOJ+6+bvM2Yfjryo5oAiWtuPf
 w9cNzCX23iaG/VZf1Eng8v+5FteWpbMZLZIWvh+zVD+D9Wrk0X/LqNZG1aC07aSMUWuoU9wwzjj
 nDopNjkh8tN5gGLt79g==
X-Authority-Analysis: v=2.4 cv=bufZl0ai c=1 sm=1 tr=0 ts=6b37dff0 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=f7IdgyKtn90A:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22
 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=p0WdMEafAAAA:8 a=4U9494Ai-SUQ1xLd9vsA:9
 a=QEXdDO2ut3YA:10 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 adultscore=0
 bulkscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 28/12/26 2:15 pm, Utkarsh Verma wrote:
> This series fixes an out-of-bounds read of the guest state buffer in
> H_GUEST_{GET,SET}_STATE (and H_GUEST_RUN_VCPU, which shares the code),
> and makes these hcalls return the error codes PAPR specifies instead of
> asserting or returning H_P3 for everything.
> 
> Patch 1 adds length checks before the element header and payload are
> read, and fixes the over-read in log_element().
> Patch 2 makes guest_state_request_check() report why it failed, and
> returns PAPR-compliant codes per hcall.
> Patch 3 (from Amit) rejects buflen == 0, which crashed QEMU with a
> SIGSEGV in address_space_unmap().
> 
> Change in v3:
> - Bring the assert(buflen <= GSB_MAX_BUF_SIZE) change from patch 2 to
>    patch 1.
> - In the patch 1 commit message, mention the guest triggerable assert
>    replacement change.
> - In patch 2 commit message, add the fixes tag.
> - In patch 2, add the gsr_buf_too_small helper function.
> - In patch 3, add my SoB to Amit's patch, which I missed in v2.
> 
> Changes in v2:
> - Split the original patch into three.
> - Return codes now depend on the hcall, as PAPR specifies.
> - Added Amit's zero-length fix.
> 
> v1: https://lore.kernel.org/qemu-devel/20261120080829.195131-1-uverma@linux.ibm.com/
> v2: https://lore.kernel.org/qemu-devel/20261130104850.190510-1-uverma@linux.ibm.com/
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4741
> 
> Amit Machhiwal (1):
>    spapr: nested: Reject zero length buffer in H_GUEST_{GET,SET}_STATE
> 
> Utkarsh Verma (2):
>    spapr: nested: Check guest state buffer len in H_GUEST_{GET,SET}_STATE
>    spapr: nested: Fix the return codes for H_GUEST_{GET,SET}_STATE and
>      H_GUEST_RUN_VCPU
> 
>   hw/ppc/spapr_nested.c         | 63 +++++++++++++++++++++++++----------
>   include/hw/ppc/spapr.h        |  4 +++
>   include/hw/ppc/spapr_nested.h |  1 +
>   3 files changed, 50 insertions(+), 18 deletions(-)
> 

Queued, thanks!

