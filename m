Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE17606A333
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 07:00:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=tOpyHC2m
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xftr6-0005VV-KG; Tue, 22 Dec 2026 02:00:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xftr1-0005Uw-21; Tue, 22 Dec 2026 02:00:14 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xftqz-0002rQ-0V; Tue, 22 Dec 2026 02:00:10 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BM5UVxp2455860; Tue, 22 Dec 2026 07:00:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=r6Vw1r
 IUbDLW3bsjp/YFJjHsT/oIxUDLK0YYpfF4v2I=; b=tOpyHC2m+I1oHX4YDYdu8b
 cKQpDu4tGzOn+OpFq3883HdgFCjLUIBifeKp8QbZBVYxQ/uKxGK3zEHt+NrriUjd
 hq2lq0A4jrSYwYiCaTCvROmLuEUpv3DPpXt74f5iAnLkR3whT71Mw9hF/FFMV9T9
 oocW8KZt7VfZT03BMxEpe7ZHPQwDztbrVysmw+F59LVETVa8pCpalRyxsaIpIjIN
 awPnNGz1Q8tp4VAfd6wFy3gWq1Ow3VQOcNG751UThLXSmDIF1k4v5pgv2lGXhDKj
 TJHL1KtpJflocsy5MJe6A+H6w1pYKxwtDpxW51X/MexEynhqtx+kLF7npr5PPnUA
 ==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sfsx6g-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 07:00:03 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BM5YKrq198860; Tue, 22 Dec 2026 07:00:03 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp48pyw13-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 07:00:03 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com
 [10.241.53.101])
 by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BM702CL12124694
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 22 Dec 2026 07:00:02 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 316A258071;
 Tue, 22 Dec 2026 07:00:02 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E24A65805C;
 Tue, 22 Dec 2026 06:59:59 +0000 (GMT)
Received: from [9.43.69.198] (unknown [9.43.69.198])
 by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 22 Dec 2026 06:59:59 +0000 (GMT)
Message-ID: <c70127a2-1829-4cfb-9e84-128aa0d13f25@linux.ibm.com>
Date: Tue, 22 Dec 2026 12:29:58 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/2] hw/intc: Reject XIVE TIMA accesses without a CPU
To: Narayana Murty N <nnmlinux@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, Glenn Miles <milesg@linux.ibm.com>,
 Gautam Menghani <gautam@linux.ibm.com>
Cc: Amit Machhiwal <amachhiw@linux.ibm.com>, qemu-ppc@nongnu.org,
 qemu-devel@nongnu.org
References: <20261221132249.65662-1-nnmlinux@linux.ibm.com>
Content-Language: en-GB
From: Harsh Prateek Bora <harshpb@linux.ibm.com>
In-Reply-To: <20261221132249.65662-1-nnmlinux@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: jgATnlNZvZTUNbiN3H5uWysFIsKdNRRS
X-Proofpoint-GUID: i3dm9CDFv3FJlH5AoW7aqAm5Tp-BaXSj
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b2a1ff4 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=f7IdgyKtn90A:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22
 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=7UWQ5TF_RQ6QoPicD1UA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX1fIYVuPysMLk
 ZwhrDeiMw9pD4Aic2jq0qes8FzZK1NXE3cFGXN9PdTHMOb7TuFCQP946JODNBKXrtXYpwbyKU6g
 pqvkN+jnoMOg6Y4PIQ12+oknmvCQHGU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX1aaYej4dlPbs
 u0cmjw58eollOuAGKLVQMJf89TXtOVCuj6PFBmwDmdX6JcVwXvkMR5hRMkQ1/cLDpObUITzvFje
 DB/sfzn8DRFtUxptOM7JuBB14wTKUVU2fMbdqek30GxJiE9haGS2lTMhQZWMfjb+U6EZhw0GoQC
 R3RDke7y58KZtyjePevIkABH6fGCuMx/WmlnF+PLGVAlIEytGLj4NKgBH/BK2NoEHspjjqnZgpO
 ytsTtJslPyPsWILnjZyCxFwNSV95XhKBOU8mCOgVJw/TxqWGLcvb/Hl1xQydZzQxH1zFcFF96SP
 Om08+sEeXcIafBMMPfnSjt8sWak13SSuYC7D4QUufchZihLEYml4bI56HDZN2ZP6E6FYrCuOtCr
 jB3YcB1CyT0Wk12wkm5rggHe8AD3kLa3AraqLDdUWqiaHNwBU2sh4cDdZ23LDSfQmroa83VQW9K
 UkrefxsBms2jGpRQuJg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220017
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



On 21/12/26 6:52 pm, Narayana Murty N wrote:
> This series fixes NULL pointer dereferences caused by XIVE TIMA
> accesses originating outside a CPU context.
> 
> Patch 1 fixes the issue in the pSeries XIVE implementation,
> where TIMA is mapped into system memory at realize time.
> 
> Patch 2 extends the fix to PowerNV XIVE and XIVE2, where the
> same issue can be triggered after configuring CQ_TM_BAR through
> XSCOM.
> 
> Both fixes use MemoryRegionOps.valid.accepts to reject accesses
> without a CPU context before invoking the TIMA handlers.
> 
> Change log:
> v1 -> v2:
>    - Replace "vCPU" with "CPU" in the pSeries commit message and
>      code comment, as suggested by Gautam Menghani.
>    - Add a separate PowerNV XIVE/XIVE2 fix based on Amit Machhiwal's
>      review and reproducer.
>    - Retain the Reported-by,Reviewed-by and Tested-by tags received
>      for patch 1.
>    https://lore.kernel.org/qemu-devel/20261221045422.2688-1-nnmlinux@linux.ibm.com/
> 
> Amit Machhiwal (1):
>    hw/intc/pnv_xive: Reject TIMA accesses without a vCPU
> 
> Narayana Murty N (1):
>    hw/intc/spapr_xive: Reject TIMA accesses without a vCPU
> 
>   hw/intc/pnv_xive.c   | 7 +++++++
>   hw/intc/pnv_xive2.c  | 7 +++++++
>   hw/intc/spapr_xive.c | 8 ++++++++
>   3 files changed, 22 insertions(+)
> 

Queued, thanks.


