Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EB19606A31F
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 07:31:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=DN0Oe+Wm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xi5Cf-0000sF-DD; Mon, 28 Dec 2026 02:31:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xi5Ag-0008Cu-9q; Mon, 28 Dec 2026 02:29:35 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xi5Ac-0001md-1F; Mon, 28 Dec 2026 02:29:29 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BS40fJL2781857; Mon, 28 Dec 2026 07:28:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=OHAv6gjL0yvtvnJDV
 hvkULWnNJrC2lzfQgP84q+rfMc=; b=DN0Oe+WmWaYynJxyRq3W/YfTHTlvrJQUg
 xWZ9Vov8EUveXh5QB30I5uuEbG4uGQvffrq0QYxV2RNU1sm6RUHYwz2hnp9JWECF
 iJEVl+qm2Sz395UVdz4zVpP4FC39qTqtnv3tqacFwUzBT9XuvFHDfJrYOnwavFiW
 r6vWEkxWSGUW++ZisqQ1kmlgFIYALSDpgu0yDpAG6Kx53B8lDHJCofC3x3CEdthw
 RKmDj9K2VOcV83c8My0U5k6hFybPStJMWF9SiFNeezB/hYTUW7mwjzJ0xWjzy9h6
 3V0vI3xvPjO7/ewk3pYyvIgfgWiR6IWzx5WiQ61SP16rDxstY2SCA==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt40dwtcv-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 28 Dec 2026 07:28:50 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BS3nTWd1976263; Mon, 28 Dec 2026 07:28:50 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jtsdgkmew-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 28 Dec 2026 07:28:50 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BS7Smlf60227842
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 28 Dec 2026 07:28:48 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5698058057;
 Mon, 28 Dec 2026 07:28:48 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3AB7058059;
 Mon, 28 Dec 2026 07:28:43 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.124.214.75])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 28 Dec 2026 07:28:42 +0000 (GMT)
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
Subject: [PATCH v2 4/5] ppc/pseries: Add Power12 cpu type
Date: Mon, 28 Dec 2026 12:58:02 +0530
Message-ID: <20261228072803.5171-5-amachhiw@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261228072803.5171-1-amachhiw@linux.ibm.com>
References: <20261228072803.5171-1-amachhiw@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyNiBTYWx0ZWRfX21BsUKpYkCi+
 CWZuKCMPOswiHPvnDezfnNZHbqWWKLHxARxi/41ZF0IsbuQT3Id1W883Qcl9NqpZhYpzxE8I/ZI
 6cHIuSvPmXeK3+Qu4Vh45L9XtfMUhLo=
X-Proofpoint-ORIG-GUID: N8OT5qL75tSic9c6EYISGuRixj9LFRzJ
X-Proofpoint-GUID: xdbRG50CW9jbSD68IuGC1e83yMKUGtjn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyNiBTYWx0ZWRfX8DD1PRR3UrXF
 bA+KXaamKStWUxehDyIW0HPcbHr/VTwVaqK6K5Pha7+ju6iNackpujRL4qrxqaGfrWuuA9CrnOh
 jP+TLTBYxpe6x8OMSrKPKiaMsbGFqisC6eHU05OfweTC86jwIHM3PCmxfSjCWFLyard8QZ4/kui
 jbh2u89xL87h8Z4gGfFddkKmyFHo+oETPjCUl87+EWHVbJAasw12Lrd8YuXWbe88Z/om6DupJq7
 5P25loWPE8a1fqgwXbLS+cVzSlhwdLTV+5sbMykrP6kxmPGFS1t7hiByGGUTGFBj/RmHVHxDEeT
 yma26FHM1xcVdZuxGQjNFiIEXv3CqzjQ4GTFvpeWx48i5helfQTgBnd2c3KoCIYt8j8HG/aC6C8
 Ma2lIVCQr2RapR3PCblYwZWLyaPTUqvgbS0wrVq0Rh9urC9m5Gu+7tq49kLma+KFMqmna+cnqMU
 Up8QsXoeaNezbzwEJkQ==
X-Authority-Analysis: v=2.4 cv=bufZl0ai c=1 sm=1 tr=0 ts=6b320fb2 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=JjSFia_gR5KCX50WauoA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 adultscore=0
 bulkscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280026
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=amachhiw@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=-1, RCVD_IN_MSPIKE_WL=-0.01, SPF_HELO_NONE=0.001,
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


