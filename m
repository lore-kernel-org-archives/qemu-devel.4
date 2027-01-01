Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 215D4606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 17:18:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FfMhk0lc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjgGp-0004af-SP; Fri, 01 Jan 2027 12:18:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xjgGm-0004aA-Dn; Fri, 01 Jan 2027 12:18:25 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xjgGk-0005C7-R5; Fri, 01 Jan 2027 12:18:24 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 701F0JHH4113319; Fri, 1 Jan 2027 17:18:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=/itrd6
 NQ/YCSaSMk+eIFm9aemt+9icjkSY+gpcykkno=; b=FfMhk0lcxEnWVW3A3T2YuJ
 iQcjmkn7gyPSnVSh6ZhDp9F1NKj8MfvCff1DHL2yqe7RX+16sZrfxK9ONMU1d6Ps
 RPzmuETkcI2Utrd1+GHi16BsBtLUABCAPlP4pdZKxEA9DOewYxz2INZJhqf22Klo
 2qQMXfd1Cfni8Ictq3dKfIew8QhL91oEcynUcAQW5OVhGdsK6LHn7DXTd8molxoR
 AFvCcH4BW5R6uHRbO9nXYyn2m+YtOIkzlcUQq69ppYvydbKTSY6KiewJJond302L
 gHNrv9UNVWU9UZTrPS1nE7tnh8UpbAiqgTPXR2FGTs559sk+zaTSeG2xYXnZ3KCQ
 ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt5a4ntw3-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 17:18:18 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 701EnTAg2373188; Fri, 1 Jan 2027 17:18:17 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jvpqusu2j-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 17:18:17 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com
 [10.39.53.231])
 by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 701HIGeM19595964
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 1 Jan 2027 17:18:16 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3DCA558050;
 Fri,  1 Jan 2027 17:18:16 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 086FD58045;
 Fri,  1 Jan 2027 17:18:14 +0000 (GMT)
Received: from [9.43.66.178] (unknown [9.43.66.178])
 by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Fri,  1 Jan 2027 17:18:13 +0000 (GMT)
Message-ID: <6a4f4334-2d8c-400f-8354-4ebc3053683e@linux.ibm.com>
Date: Fri, 1 Jan 2027 22:48:12 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] hw/pci-host/pnv_phb5: avoid re-initializing mr_regs in
 realize
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 qemu-devel@nongnu.org
Cc: Nicholas Piggin <npiggin@gmail.com>, Aditya Gupta <adityag@linux.ibm.com>,
 Glenn Miles <milesg@linux.ibm.com>, qemu-ppc@nongnu.org
References: <20261225-pnv-phb5-mr-leak-v1-1-0d0c49a4c56d@gmail.com>
Content-Language: en-GB
From: Harsh Prateek Bora <harshpb@linux.ibm.com>
In-Reply-To: <20261225-pnv-phb5-mr-leak-v1-1-0d0c49a4c56d@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA2NyBTYWx0ZWRfX8DOhC3i7+eTT
 edJasMDI3KeZDanXaKCP7A45Vi73v7N8ELV0KafYdGnjLbg/bTEG2zJdY1MkJumQg83aSWBaTZg
 LFPuj8LL6KwkpwguovGU+njb6APmUgIMJ0T7DVT7V+ltLxI4RTs46EDol1yhW+6dfbgmL8vBY7c
 +UIqaUDHhg+Sd4wzpb7L1ZuGyvymxqXpEZy4xD4zWWNVXfoB4RVsc6Za4VtjL21F9Eg2vrDz0Ef
 CrE4KQnNzfVWH+8es17e68fV9Em7E9TvNxilt8nInrW7oqExwlOeJUOGyF2UwKrFJzDzN/tWmZK
 yjSUNvyxLqpzbRN9AP9Gu3jlwmY4suK3L/I1Q/c/K7Gc5mAM7O5GgHtwcOEh3uaekj6qXHbKS7q
 FDqDdc94W6IZ6l+aH44L9mOMu5Qa1Y519qxyXa9hhQCyu7niuY/We6hcUutrpsv966ca1XokPir
 I5xAk7to+v5UNNvBifw==
X-Proofpoint-GUID: wLBerjWc6UoZRMTimZKeG6fwSx6K0HuB
X-Authority-Analysis: v=2.4 cv=epNKXYpX c=1 sm=1 tr=0 ts=6b37dfdb cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=f7IdgyKtn90A:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22
 a=pGLkceISAAAA:8 a=upggPOOEIWaTKBOTNwAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-ORIG-GUID: hFOkkOHVO2bYnJZoIMIL4Bb1TiSx0M0h
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA2NyBTYWx0ZWRfX9YwGWhxhJzsR
 6pcjtE0M5kPySGF5dlDZy4IA9wszNJTRBNHJRxetgbvI30iJHx0xpoNIPH4L03DBpxgI+1DyWi5
 sHkvwlD+oUCYeW15T7cmaljRFK0EUBc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 phishscore=0 suspectscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701010067
Received-SPF: pass client-ip=148.163.156.1; envelope-from=harshpb@linux.ibm.com;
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 25/12/26 4:11 pm, Oscar Alejandro Sánchez Lucero wrote:
> pnv_phb5_realize() calls pnv_phb4_realize(), which already initializes
> phb->mr_regs via memory_region_init_io() with pnv_phb4_reg_ops and
> registers it as a QOM child of the PHB. Re-initializing &phb->mr_regs
> immediately afterward with pnv_phb5_reg_ops overwrites the MemoryRegion
> struct without finalizing the first instance, leaking its QOM property
> hash table and name string (852 bytes across 6 PHB instances on
> powernv10) and leaving a dangling QOM child property.
> 
> Store the register MemoryRegionOps and PHB version in PnvPHB4Class so
> pnv_phb4_realize() initializes phb->mr_regs once with the proper ops
> and name for both PHB4 and PHB5, and drop the redundant
> pnv_phb5_realize().
> 
> Fixes: ea87cc5e3cec ("hw/pci-host: Split PowerNV PHB5 code from PHB4 files")
> AI-used-for: code
> Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
> ---
Queued, thanks.

