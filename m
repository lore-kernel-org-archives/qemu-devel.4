Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39ABA606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 13:03:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=lh7XkuSv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjcI5-0006tR-CC; Fri, 01 Jan 2027 08:03:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xjcHI-0006EK-1c; Fri, 01 Jan 2027 08:02:47 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xjcH7-0005at-3i; Fri, 01 Jan 2027 08:02:30 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 701B0MTh2080731; Fri, 1 Jan 2027 13:02:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=+F45ni7bSCkeTW22+
 kfANB4jcJWnaEeuqAx2dmpU/E0=; b=lh7XkuSvWaYV/Jf370eBgzs57P3T3JYj+
 7qABefOZzI56ogndsMz2BBUYYvkbL/cZmM2Fk15xBseZc/xueuaM0AV6GH445xq4
 csVvoNsRNRm+f7whr5DB5vW/81UYkCJOEvpXVlKp4/MsscBJ2G+UYwms/Po+O+8M
 dYTxIf1p/he4aB5b3do5jcpp32S5rcGKjfs/lIDNWsq87p2nO5o9qTNdNBKIZAXA
 HQiIoE8+DCEEZLWrPgVI1hss7LmaFThHNJVOBJPkjSZWCasH+YZ8qFM9tGyEKrWH
 ZwPiyU+DHFfPT0d1cAqANOpmv2vpF91n6dzBU+f/DQggPpBZT267w==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt58rd580-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 13:02:24 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 701AwBU92492010; Fri, 1 Jan 2027 13:02:24 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jw595eu1b-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 13:02:24 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com
 [10.241.53.103])
 by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 701D2MrH25494266
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 1 Jan 2027 13:02:22 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 616C058085;
 Fri,  1 Jan 2027 13:02:22 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1B74C58082;
 Fri,  1 Jan 2027 13:02:17 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.27.150])
 by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri,  1 Jan 2027 13:02:16 +0000 (GMT)
From: Amit Machhiwal <amachhiw@linux.ibm.com>
To: Chinmay Rath <rathc@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Cc: Amit Machhiwal <amachhiw@linux.ibm.com>,
 Frederic Barrat <fbarrat@linux.ibm.com>,
 Aditya Gupta <adityag@linux.ibm.com>, Glenn Miles <milesg@linux.ibm.com>,
 Gautam Menghani <gautam@linux.ibm.com>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Nikhil Kumar Singh <nikhilks@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, BALATON Zoltan <balaton@eik.bme.hu>,
 Utkarsh Verma <uverma@linux.ibm.com>, qemu-ppc@nongnu.org,
 qemu-devel@nongnu.org
Subject: [PATCH v3 4/5] ppc/pseries: Add Power12 cpu type
Date: Fri,  1 Jan 2027 18:31:43 +0530
Message-ID: <20270101130144.32963-5-amachhiw@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20270101130144.32963-1-amachhiw@linux.ibm.com>
References: <20270101130144.32963-1-amachhiw@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA1MSBTYWx0ZWRfX3QHKTTcxEISd
 Wsy2Vf8zVkvEdqdbswXfdh2v9frA6qeHP/9v2PzOLB1HODlzeMW4szRBAyLrHxVVpZxwqi3gUT0
 DobYs2j/VzHdCVtKJVpZhU8lFyh8mrGx03wCT6EV1NdismgXftw5VSXSgQINC1zoNZ/mYoInYT+
 vm4urBhCgGlVIQHlEhwbIZc5BG6HRLsyYImAyE3rYMmCa54tG12onXbcf3RyPJZLmMGTOsa3grR
 nXvnYUKZF/z04uNbFmZ6ZTQrLj2vmyX+kxox/AJ87Vo7s7t1YTG8ImJzofT/jqqTEVpLsJ+Smmy
 tdSrYs0K5NL5DPWZmYid2oFlVi98LpwtXSXSSBgjEl9SR3ZDpQV3g9F7ZY3Gn1zM74JbjmyR/fw
 +XXcibcm073fxjPoj99nWqntZkcWm673SRTfJfdfoZEUNfFzJnb/f4nPtnwvZ2Mda/ZQDj7GR+m
 KcUH94Uhqy6aNZ6S7MA==
X-Authority-Analysis: v=2.4 cv=IuSL47/g c=1 sm=1 tr=0 ts=6b37a3e1 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=YY_-XKmoFe4A:10 a=6gVrcd9FczAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8
 a=0Teg4GKpEZ-D_76WYc4A:9 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-GUID: UPP2AjmSG-E7hpdk4SNH8eb97Nozls4S
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA1MSBTYWx0ZWRfXzUd3X/Zl7Gle
 +IttG6K1nlvjYukLhoPOzzrgxmExFltbxEgHCLSpHMjgRfmVyn8GOeYy9RxQ29fKwGLm4IJGwju
 p3PrZEqlrurjfbjW6WagogPoMW/MZ/Q=
X-Proofpoint-ORIG-GUID: D7Gcl94k6hhtiCkD6-lYVOOd9fXeyhcJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0
 spamscore=0 impostorscore=0 bulkscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701010051
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=amachhiw@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add sPAPR CPU core definition for Power12.

Tested-by: Gautam Menghani <gautam@linux.ibm.com>
Reviewed-by: Chinmay Rath <rathc@linux.ibm.com>
Signed-off-by: Amit Machhiwal <amachhiw@linux.ibm.com>
---
 hw/ppc/spapr_cpu_core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/hw/ppc/spapr_cpu_core.c b/hw/ppc/spapr_cpu_core.c
index 9a9351991c95..ad00857aa4cb 100644
--- a/hw/ppc/spapr_cpu_core.c
+++ b/hw/ppc/spapr_cpu_core.c
@@ -412,6 +412,7 @@ static const TypeInfo spapr_cpu_core_type_infos[] = {
     DEFINE_SPAPR_CPU_CORE_TYPE("power9_v2.2"),
     DEFINE_SPAPR_CPU_CORE_TYPE("power10_v2.0"),
     DEFINE_SPAPR_CPU_CORE_TYPE("power11_v2.0"),
+    DEFINE_SPAPR_CPU_CORE_TYPE("power12_v1.0"),
 #ifdef CONFIG_KVM
     DEFINE_SPAPR_CPU_CORE_TYPE("host"),
 #endif
-- 
2.54.0 (Apple Git-157)


