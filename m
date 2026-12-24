Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13098606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 08:40:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GaX8NkMW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgeMa-00041y-2t; Thu, 24 Dec 2026 03:39:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gautam@linux.ibm.com>)
 id 1xgeMY-00041g-Gf; Thu, 24 Dec 2026 03:39:50 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gautam@linux.ibm.com>)
 id 1xgeMW-0003eN-KW; Thu, 24 Dec 2026 03:39:50 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BO5UEUX1441522; Thu, 24 Dec 2026 08:39:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=pp1; bh=RqpiOUrqK0DIwE5bL10CxxQJrZTmuW
 cSo1vrN7b1SE0=; b=GaX8NkMWUYC38gaV8JF2ElCPU8CI/ixHQgY6lrmVSxwRHQ
 UTVqI75xrS5SOFVLyy2jucysT56qRVVO5SG/pG0pUEpQWoPD965tayWGoiWOkE0/
 FnwicfacYyYeWlFyUHKDuWoQJA8FxS+Ov/OX/O2No1ORDRetzqq8d/JL5A6FIcSm
 xpNMq6JktuX4l+4Me5XBb6LyI6H/I2D0BjB2LJhVO0wfqgxqrATui6Cq3UXhqHjq
 zELV0m8JN6rOzeq6jG4mEE2NIoO0z1voMSXePTops7ENX3/0VQsG3BMSGCdnyEkA
 NbZCQvRnH2A88WwCML4jVdll4lor5gH9esC9/Djw==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jqeeft0vu-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 24 Dec 2026 08:39:44 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BO5YORa3366441; Thu, 24 Dec 2026 08:39:43 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jqw5g6228-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 24 Dec 2026 08:39:43 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com
 [10.241.53.103])
 by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BO8dfZx4981362
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 24 Dec 2026 08:39:41 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 429DD58063;
 Thu, 24 Dec 2026 08:39:41 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id AEC795805E;
 Thu, 24 Dec 2026 08:39:37 +0000 (GMT)
Received: from li-fbf77acc-29ba-11b2-a85c-e8e934f50a46.ibm.com (unknown
 [9.124.211.170])
 by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTPS;
 Thu, 24 Dec 2026 08:39:37 +0000 (GMT)
Date: Thu, 24 Dec 2026 14:09:33 +0530
From: Gautam Menghani <gautam@linux.ibm.com>
To: Utkarsh Verma <uverma@linux.ibm.com>
Cc: qemu-devel@nongnu.org, qemu-ppc@nongnu.org,
 Chinmay Rath <rathc@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-stable@nongnu.org
Subject: Re: [PATCH v2 3/3] spapr: nested: Reject zero length buffer in
 H_GUEST_{GET, SET}_STATE
Message-ID: <ayzaMNsN_bfO9ty8@li-fbf77acc-29ba-11b2-a85c-e8e934f50a46.ibm.com>
References: <20261130104850.190510-1-uverma@linux.ibm.com>
 <20261130104850.190510-4-uverma@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130104850.190510-4-uverma@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=d9NgWhjE c=1 sm=1 tr=0 ts=6b2cda50 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=69wJf7TsAAAA:8 a=3sQKp07wCIk5eDviupsA:9 a=CjuIK1q_8ugA:10
 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-ORIG-GUID: viPj-bqAoN10mXGjoqrutkROe7MFraIX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzMyBTYWx0ZWRfXxbYUqT7+iYMs
 UxhLePmMlLJ7Epiz0qwYHvEXhFjhWPz6+Dyr1KAfa7wGJ4t0HAF0WByLBblTnhv19nNtsDRV2kg
 eqZ13kGFw+JnyZjQc9ruHuj3vW+i3qiF2/Wh2FAd5exq6CTqmc/UWhYzokONd1AHp+vyqgNjY5V
 zcrgtomP6rwOIwU5AZp81MUe2Td4gbiWQviT7CGJqewBYb4Ellk7J/JIXn4Skuyj8rWOtQG/3+3
 SOuhix7TjEaPD0TihoZqjvxlV3EXu+iDPYW5vwU2GLIn6UB0d3Tn3qrgRVqtxDBj9UcIE0cK6bi
 a5unfwZZ7C6lfY0F/RxYDvZyqpXEZsAE4w7wm1FE9Hpxwp8gqVFFhZpt+uJfF7qBwsaWvoLvL1S
 IrE2Jdw5DzdKyVZYl3zMTCr4R3eNCz00/pMeK+OKPTe2MlMZhB7KnSRLLimbMJeXNrXaVvf6oQ4
 bwj3ujf0VUBYZUF67Pg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzMyBTYWx0ZWRfX2NB6g3gqLWrl
 sXIdIBSEY85Pxcz+PmQGllwzjHTr1BwOrDzlfBJagzOleEMTctvtQGIf/JzNWzPFFgNAfQ/xO5F
 wJj2t/F57RpfS+moq4bfSatMg/OgH8Q=
X-Proofpoint-GUID: 9uj2Dc47TPWvzTKyJcXV3n78IDJJ5QOu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 suspectscore=0 priorityscore=1501 bulkscore=0 clxscore=1011 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240033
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 04:18:50PM +0530, Utkarsh Verma wrote:
> From: Amit Machhiwal <amachhiw@linux.ibm.com>
> 
> PAPR requires H_GUEST_GET_STATE and H_GUEST_SET_STATE to return H_P5
> when dataBufferSizeInBytes is 0.  QEMU does not check for it, and
> address_space_map() returns NULL for a zero length.
> map_and_getset_state() then jumps to out1 and calls
> address_space_unmap() on the NULL pointer, so an L1 guest that passes
> buflen = 0 crashes QEMU:
> 
>   Program received signal SIGSEGV, Segmentation fault.
>   #0 address_space_unmap (buffer=0x0, len=0, ...) at system/physmem.c:3847
>   #1 map_and_getset_state (...) at hw/ppc/spapr_nested.c:1536
>   #2 h_guest_getset_state (...) at hw/ppc/spapr_nested.c:1592
> 
> Return H_P5 for a zero length together with the existing upper bound
> check.  Also return directly when address_space_map() fails for any
> other reason, as there is nothing to unmap.
> 
> Fixes: 64c43909b297 ("spapr: nested: Introduce H_GUEST_[GET|SET]_STATE hcalls.")
> Cc: qemu-stable@nongnu.org
> Signed-off-by: Amit Machhiwal <amachhiw@linux.ibm.com>
> ---
>  hw/ppc/spapr_nested.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/hw/ppc/spapr_nested.c b/hw/ppc/spapr_nested.c
> index b636da8dd0..ee922bb133 100644
> --- a/hw/ppc/spapr_nested.c
> +++ b/hw/ppc/spapr_nested.c
> @@ -1549,7 +1549,7 @@ static target_ulong map_and_getset_state(PowerPCCPU *cpu,
>          } else {
>              rc = H_P4;
>          }
> -        goto out1;
> +        return rc;
>      }
>  
>      if (len != gsr->len) {
> @@ -1582,7 +1582,7 @@ static target_ulong h_guest_getset_state(PowerPCCPU *cpu,
>      SpaprMachineStateNestedGuest *guest = NULL;
>  
>      gsr.buf = buf;
> -    if (buflen > GSB_MAX_BUF_SIZE) {
> +    if (buflen == 0 || buflen > GSB_MAX_BUF_SIZE) {
>          return H_P5;
>      }
>      gsr.len = buflen;
> -- 
> 2.55.0

LGTM
Reviewed-by: Gautam Menghani <gautam@linux.ibm.com>


