Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F599606A682
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 07:31:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=DprTso74
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xi5Bu-0000IV-U2; Mon, 28 Dec 2026 02:30:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xi5Aj-0008D8-DY; Mon, 28 Dec 2026 02:29:35 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xi5Ac-0002W7-0h; Mon, 28 Dec 2026 02:29:30 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BS40Gw94037770; Mon, 28 Dec 2026 07:28:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=0yjk+F7Bs7NIxkKTl
 cq5SHC8R3FlazdbGwLEgMBFugI=; b=DprTso74buzHYPpT9eXnX6xCYdCc7kdgE
 3zhI94Q4MBv52rjrL93Fbii0oxaLYH708+zQ+PszXv0i1xKwqqgveoX+GRW72S/g
 C0UbIFh0gk448IGf+E3TsFJ5La7YLnzi6tpAMlR5TXuxzGvPBTURgrs3Yy8RZEGO
 4fGZhKgxJ/vRnVOPLwAH0CU0IqpPX67esaktj6bZrYI0jhTPWiMK7IoOBBq2wUex
 8JyoHnNjrydLRKTihVvI7iagFIz2IpbGRUKYG8dtMrH+aNwjLQEQc7CHhDdWwpWb
 tMeEuciAshc2/WXdwOBtPSG1L3iTSt1rFBEYJhYpQGW1jEy4ayjRQ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt5a45sng-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 28 Dec 2026 07:28:57 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BS3nSnC1976257; Mon, 28 Dec 2026 07:28:56 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jtsdgkmf6-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 28 Dec 2026 07:28:56 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BS7StZ762915030
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 28 Dec 2026 07:28:55 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 2089C58058;
 Mon, 28 Dec 2026 07:28:55 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 17A2058059;
 Mon, 28 Dec 2026 07:28:50 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.124.214.75])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 28 Dec 2026 07:28:49 +0000 (GMT)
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
 Nicholas Piggin <npiggin@gmail.com>,
 BALATON Zoltan <balaton@eik.bme.hu>, qemu-ppc@nongnu.org,
 qemu-devel@nongnu.org
Subject: [PATCH v2 5/5] docs/system/ppc: Add Power12 to the pseries supported
 processors
Date: Mon, 28 Dec 2026 12:58:03 +0530
Message-ID: <20261228072803.5171-6-amachhiw@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261228072803.5171-1-amachhiw@linux.ibm.com>
References: <20261228072803.5171-1-amachhiw@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyNiBTYWx0ZWRfX5Eb5A06Qt2U5
 dxYGJy7r4zrsF9F1nS57DJKwEwcBdz/FqY0fjbR7ewKWYWG3anYoWsES6bXG5TotqROXTGaiqkk
 o+ZRLKQ7b1qnV9+3TCoWftf45DmpjlDjX7L4cFJGtYNGddU/dzLYyYnXtOyJAXFgiGcYIBwihuc
 qeOJ5On7n2DrBsrEXn3n396t+SjfSwmcvDAtikuBUtp1JNeuiIcBDDwKjyUbTxkBw59cK6WncmQ
 Vx54/PzkMdaNoLiL2TwhdwUzT5xol5ClLGN9Q4yCcTSxCNUCH7GBhMc2Cl1Qc16QIKAI8nZs2Ij
 XcLLH8ULTFzuRjoqbz+3MMYRYb6eVUFGXiYDOOTknO10gF21ARvKv/8HmMHCvAvc+8PL98SrnNT
 2CWG+DRDxGGz41U7fS+zXl8DyZlomGyrr/4eLA/td2NP6wrmI9WVmYgwzPfyW53GH4NzBCE+NHR
 QAWjmp8AtTG7B2J4Eyg==
X-Proofpoint-GUID: iyBTdnWAiPjXIDUJoKVJ6tvPx4A_BDj8
X-Authority-Analysis: v=2.4 cv=epNKXYpX c=1 sm=1 tr=0 ts=6b320fba cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=XcvrRFoPmXXz9YGeyHYA:9
X-Proofpoint-ORIG-GUID: _fO2YqBvyQuklCsqWdNocYXmpdEXt7Et
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyNiBTYWx0ZWRfX58Iju0Zm3rTU
 i8r68H0W2GdOGQj3fTlxjFtSYeRAiUbXaEhjv/lzjSkr9SG9GzLC45wilk51sKToQOkeyjzGABQ
 lJ3uVwaEdGgGD3lTE5l11KfdQH/DeXI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 phishscore=0 suspectscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280026
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=amachhiw@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=-0.01, RCVD_IN_MSPIKE_WL=-0.01, SPF_HELO_NONE=0.001,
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

List Power12 among the processors supported by the pseries machine, and
among the ones supporting XIVE.

Signed-off-by: Amit Machhiwal <amachhiw@linux.ibm.com>
---
 docs/system/ppc/pseries.rst | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/docs/system/ppc/pseries.rst b/docs/system/ppc/pseries.rst
index 8bd8eae617d2..c73cd046b39f 100644
--- a/docs/system/ppc/pseries.rst
+++ b/docs/system/ppc/pseries.rst
@@ -20,6 +20,7 @@ Supported devices
    - POWER9
    - Power10
    - Power11
+   - Power12
    - Support for POWER5+ also exists, works with correct kernel/userspace
  * Interrupt Controller
     - XICS (POWER8)
@@ -27,6 +28,7 @@ Supported devices
         - POWER9
         - Power10
         - Power11
+        - Power12
  * vPHB PCIe Host bridge.
  * vscsi and vnet devices, compatible with the same devices available on a
    PowerVM hypervisor with VIOS managing LPARs.
-- 
2.54.0 (Apple Git-157)


