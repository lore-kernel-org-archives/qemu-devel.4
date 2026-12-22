Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F176F606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 15:11:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=gh5+M1L/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg1WL-0005I8-Jh; Tue, 22 Dec 2026 10:11:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gautam@linux.ibm.com>)
 id 1xg1WB-0005Gs-DU; Tue, 22 Dec 2026 10:11:13 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gautam@linux.ibm.com>)
 id 1xg1W9-0001Yw-QV; Tue, 22 Dec 2026 10:11:11 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BMEUDdc845043; Tue, 22 Dec 2026 15:11:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=pp1; bh=o83q9O4swZNSvX7f6OHlvRbQsrlicj
 kbuPOpDUJYDJc=; b=gh5+M1L/qDV5d8JQ+i+LUvHpXWDrgRsOUjVLLwCe7i+yyY
 +rygfNKiCeKDW3Xco8xd6RCBErjCqrSXVpMeuvLiTw4MESjBh7DjkrsNbOt4ref/
 ONPKt2qzY1MeWUceICUZDnE3mS80DrQxLr+DyKP5gjr5WjtcTxTSjd4uuveN0H2c
 lB5AlObzvGCIZOkskSxNTybVYcNfwYECgH5VtFpCb36OCIq6VouY6II60qurnk+Y
 M0uvSogPBlulRuph52oOZUTlBd4wkg5x6KL07c5cSam6Ov5m0bLnXFV+LUQPclhL
 xoLT7KgqAaLp+whe5TLnCviJFyWV15CcvGolrcmQ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp56hmr-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 15:11:05 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BMEMT0p3955789; Tue, 22 Dec 2026 15:11:05 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6fg0yvh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 15:11:05 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com
 [10.39.53.228])
 by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BMFB4hu22675992
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 22 Dec 2026 15:11:04 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D837658059;
 Tue, 22 Dec 2026 15:11:03 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E607558066;
 Tue, 22 Dec 2026 15:11:00 +0000 (GMT)
Received: from li-fbf77acc-29ba-11b2-a85c-e8e934f50a46.ibm.com (unknown
 [9.124.213.21])
 by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
 Tue, 22 Dec 2026 15:11:00 +0000 (GMT)
Date: Tue, 22 Dec 2026 20:40:57 +0530
From: Gautam Menghani <gautam@linux.ibm.com>
To: Thomas Huth <thuth@redhat.com>
Cc: Harsh Prateek Bora <harshpb@linux.ibm.com>, qemu-ppc@nongnu.org,
 Nicholas Piggin <npiggin@gmail.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>, qemu-devel@nongnu.org
Subject: Re: [PATCH 0/3] hw/ppc/spapr: Remove obsolete code for the
 pseries-5.x machines
Message-ID: <ayqS0s8QlleL5Qu2@li-fbf77acc-29ba-11b2-a85c-e8e934f50a46.ibm.com>
References: <20261201075536.40736-1-thuth@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201075536.40736-1-thuth@redhat.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0MyBTYWx0ZWRfX+tz2HvloujBn
 QGdBIcFdxrmYW0+XfLUxoLbSds2oYh24gRVez6UOQKqgNPqbI7q1fRhHf0Hzc/D1LHiYN+j9Gv3
 lu+4pzU2iRkc82y9lcrfmvf0i5TTGgw=
X-Proofpoint-GUID: nfNJhtgVUdtMOePcnv6Qhc4nAa_fcMrn
X-Proofpoint-ORIG-GUID: nj-Aax5fMfsUqu4hgF31P6xmN1j4ci7s
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b2a930a cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8
 a=MiwmlSHMyUS-YMljA04A:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0MyBTYWx0ZWRfX0DSozgbqsUfw
 FC0j3Rma5NgELVZ8M040s1G1f7DO0kA5dXPp77/KFdrNjLK87VSrQOMpbcmcFhP1tuXWX9GLS/S
 j19jkhBTDA0ke+CfnsziS8WUShYVJwwkHovSvOP429nbw7MFjKZATFF7G1pvlTdb0vIl/bvHGkZ
 hBaW8Bs4GOupgCMUqS8Xj3BHKo0a/SbQKb3tYJHK3rkXE8dPoeQa67oSuiBrAqbl2aNtXBtf5Lj
 /ZpdD8d8B2vHV4N7m6APQKgMw6dbd5LDN18+aoYl9iM/5pcThb/QFsVZKuWMrNphZBA9BAUwmWv
 2fYrPkc57CleBH/KciZ3kENggGvJQC3RASTyfWRn6Xr1y8mPyEFgfg4/qsrni4HpeNzomDe+adR
 t7SQ3QpYNeFtCHX3cTJdM0FJZCKGzINVosI/m4fyMTKyCtp7BpFTzjupUYCvPmtVmZWBlykg0b9
 XNNSfM38zd5gnuQkZTw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1011 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220043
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

On Tue, Dec 01, 2026 at 08:55:33AM +0100, Thomas Huth wrote:
> The pseries-5.x machines have already been disabled automatically
> since they are older than 6 years. We can remove the related code now.
> 
> Thomas Huth (3):
>   hw/ppc/spapr: Remove obsolete code for the pseries-5.0 machine
>   hw/ppc/spapr: Remove obsolete code for the pseries-5.1 machine
>   hw/ppc/spapr: Remove obsolete code for the pseries-5.2 machine
> 
>  include/hw/pci-host/spapr.h |  3 ---
>  include/hw/ppc/spapr.h      |  2 --
>  hw/ppc/spapr.c              | 44 -------------------------------------
>  hw/ppc/spapr_numa.c         | 42 +++--------------------------------
>  hw/ppc/spapr_pci.c          |  2 --
>  5 files changed, 3 insertions(+), 90 deletions(-)
> 
> -- 
> 2.56.1
> 
> 


LGTM, thanks for the cleanup

Reviewed-by: Gautam Menghani <gautam@linux.ibm.com>


