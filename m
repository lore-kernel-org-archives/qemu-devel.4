Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E6E8606A334
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 06:18:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=TYwCNeaL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgFfH-0003VB-7U; Wed, 23 Dec 2026 01:17:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xgFf8-0003U5-Qi; Wed, 23 Dec 2026 01:17:24 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xgFf5-0007YR-QB; Wed, 23 Dec 2026 01:17:22 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN41teV1116114; Wed, 23 Dec 2026 06:17:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=xSBZSC00Lsf9gJ0PS
 TOrpGmed/eYNlZ1r7n2K1Cyz7k=; b=TYwCNeaLZ+U0yAIhLP8dF9fbJ0M1BMf/b
 ksljGnr8ycWDWmFA4S1CRqsec/za+HNhsHh47rPbIesIjWQaxlTqYq3iE7DX5CaY
 YJauLhh5Vd3netJ9PFDni9o0yS3cuzbIoCnwMGrQeaHLQPUniPbEU0EDuNFCRMra
 hnle9KA0ECMDc2qaBrd6Y5uPLz7Oc9tzsCOvWO5qywon+Mg/6V44WQEou0rUviIX
 lqWLuxR+reUkHel5ilqMH3wv/raKhX6xqInYyzGd/NmgY3IhWCYTX6iCXtTvk/e4
 Zp8DYDwY/rWBu5/WR31CPTzNN/ogYkAAuSI4xt0g3HgtLYMXKTWfQ==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sfx1ck-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 23 Dec 2026 06:17:17 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN44LTT3258214; Wed, 23 Dec 2026 06:17:17 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jqs19jtn3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 23 Dec 2026 06:17:17 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BN6HFUd64422330
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 23 Dec 2026 06:17:15 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8544858058;
 Wed, 23 Dec 2026 06:17:15 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 610DB58059;
 Wed, 23 Dec 2026 06:17:10 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.124.213.52])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 23 Dec 2026 06:17:10 +0000 (GMT)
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
 Nicholas Piggin <npiggin@gmail.com>, qemu-ppc@nongnu.org,
 qemu-devel@nongnu.org
Subject: [PATCH 1/5] target/ppc: Add Power12 compat mode
Date: Wed, 23 Dec 2026 11:46:25 +0530
Message-ID: <20261223061629.35016-2-amachhiw@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223061629.35016-1-amachhiw@linux.ibm.com>
References: <20261223061629.35016-1-amachhiw@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: CHb8KR0-RAWuWg6THjZmx3xOa3_OPBZs
X-Proofpoint-GUID: tYADp_DNDYU7pMssywmkiy61tj-vzHCp
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b2b676d cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=uG-A6fRo6aVrXn6DnYgA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMSBTYWx0ZWRfXxlANEfZXXeW/
 F8aH6Ls3tk/psnEaQH1l8tUEDlecKJia8yLjpAjas5isef/2SVEYkO+gmfo5ObuoTm3EKyb6mD8
 64t6X3tJLHVpsguqW/UkLCOUl86cUHM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMSBTYWx0ZWRfXzvyBkTX0/Yw3
 hsJ16uPmXPDjLcEeoZ2oe1UXsEnw7OoCyErXw5bELyVHONbuwNm717mxUCiJNvB1qTbqkmt1Zs0
 p4D/hulem9R8JPpeUWO5kD2u0O7SLoX4a+uxkG3w82pKXyw4+b1t4W6qlpuLf8uvv/X8VGeWXXw
 jkQWJMD6p7SHNvme4STtRHuUuBAa9Ss/ibl7xEeZ6M+tlh4EJ1TtgRcYCo7dyJ1zRR2fgB14G8n
 prTcQo8aHQECQ6dcXI/DhXgFrYeUNsyitpVaa4Cj/EXsBfS/MviFamODmVlfkdHqiJGzX+n/Qjk
 ejryozHxT8fueDExnwrhvWxkKNZTGyq3gQxdOTerT8RYfm8bmi5tE3bH64lmawTz64wApVn/0Lw
 XtdXBk/YF84V5rnkGeYVnXciOhiER6jSIQOtYJneKaj85ru33gjIggZx7iu0Ya7IJIjDRt23x4C
 GUib0uEtaRExV5Ka11A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230021
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=amachhiw@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Frederic Barrat <fbarrat@linux.ibm.com>

Add PCR_COMPAT_3_20, the logical PVR for ISA 3.2 and a "power12" entry
in the compat table.  Add PCR_COMPAT_3_20 to the PCR value of the older
compat modes, including Power11, like it is done for the other levels.
PCR_COMPAT_3_20 is not in Power12's PCR mask, so this has no effect on
Power12 itself, only on a future CPU that lists it in its PCR mask.

Signed-off-by: Frederic Barrat <fbarrat@linux.ibm.com>
Signed-off-by: Aditya Gupta <adityag@linux.ibm.com>
Signed-off-by: Amit Machhiwal <amachhiw@linux.ibm.com>
---
 target/ppc/compat.c     | 29 +++++++++++++++++++----------
 target/ppc/cpu-models.h |  1 +
 target/ppc/cpu.h        |  1 +
 3 files changed, 21 insertions(+), 10 deletions(-)

diff --git a/target/ppc/compat.c b/target/ppc/compat.c
index 8740c8727b9e..d60fb3c924e7 100644
--- a/target/ppc/compat.c
+++ b/target/ppc/compat.c
@@ -52,38 +52,40 @@ static const CompatInfo compat_table[] = {
     { /* POWER6, ISA2.05 */
         .name = "power6",
         .pvr = CPU_POWERPC_LOGICAL_2_05,
-        .pcr = PCR_COMPAT_3_10 | PCR_COMPAT_3_00 | PCR_COMPAT_2_07 |
-               PCR_COMPAT_2_06 | PCR_COMPAT_2_05 | PCR_TM_DIS | PCR_VSX_DIS,
+        .pcr = PCR_COMPAT_3_20 | PCR_COMPAT_3_10 | PCR_COMPAT_3_00 |
+               PCR_COMPAT_2_07 | PCR_COMPAT_2_06 | PCR_COMPAT_2_05 |
+               PCR_TM_DIS | PCR_VSX_DIS,
         .pcr_level = PCR_COMPAT_2_05,
         .max_vthreads = 2,
     },
     { /* POWER7, ISA2.06 */
         .name = "power7",
         .pvr = CPU_POWERPC_LOGICAL_2_06,
-        .pcr = PCR_COMPAT_3_10 | PCR_COMPAT_3_00 | PCR_COMPAT_2_07 |
-               PCR_COMPAT_2_06 | PCR_TM_DIS,
+        .pcr = PCR_COMPAT_3_20 | PCR_COMPAT_3_10 | PCR_COMPAT_3_00 |
+               PCR_COMPAT_2_07 | PCR_COMPAT_2_06 | PCR_TM_DIS,
         .pcr_level = PCR_COMPAT_2_06,
         .max_vthreads = 4,
     },
     {
         .name = "power7+",
         .pvr = CPU_POWERPC_LOGICAL_2_06_PLUS,
-        .pcr = PCR_COMPAT_3_10 | PCR_COMPAT_3_00 | PCR_COMPAT_2_07 |
-               PCR_COMPAT_2_06 | PCR_TM_DIS,
+        .pcr = PCR_COMPAT_3_20 | PCR_COMPAT_3_10 | PCR_COMPAT_3_00 |
+               PCR_COMPAT_2_07 | PCR_COMPAT_2_06 | PCR_TM_DIS,
         .pcr_level = PCR_COMPAT_2_06,
         .max_vthreads = 4,
     },
     { /* POWER8, ISA2.07 */
         .name = "power8",
         .pvr = CPU_POWERPC_LOGICAL_2_07,
-        .pcr = PCR_COMPAT_3_10 | PCR_COMPAT_3_00 | PCR_COMPAT_2_07,
+        .pcr = PCR_COMPAT_3_20 | PCR_COMPAT_3_10 | PCR_COMPAT_3_00 |
+               PCR_COMPAT_2_07,
         .pcr_level = PCR_COMPAT_2_07,
         .max_vthreads = 8,
     },
     { /* POWER9, ISA3.00 */
         .name = "power9",
         .pvr = CPU_POWERPC_LOGICAL_3_00,
-        .pcr = PCR_COMPAT_3_10 | PCR_COMPAT_3_00,
+        .pcr = PCR_COMPAT_3_20 | PCR_COMPAT_3_10 | PCR_COMPAT_3_00,
         .pcr_level = PCR_COMPAT_3_00,
         /*
          * POWER9 hardware only supports 4 threads / core, but this
@@ -97,17 +99,24 @@ static const CompatInfo compat_table[] = {
     { /* POWER10, ISA3.10 */
         .name = "power10",
         .pvr = CPU_POWERPC_LOGICAL_3_10,
-        .pcr = PCR_COMPAT_3_10,
+        .pcr = PCR_COMPAT_3_20 | PCR_COMPAT_3_10,
         .pcr_level = PCR_COMPAT_3_10,
         .max_vthreads = 8,
     },
     { /* POWER11, ISA3.10 */
         .name = "power11",
         .pvr = CPU_POWERPC_LOGICAL_3_10_P11,
-        .pcr = PCR_COMPAT_3_10,
+        .pcr = PCR_COMPAT_3_20 | PCR_COMPAT_3_10,
         .pcr_level = PCR_COMPAT_3_10,
         .max_vthreads = 8,
     },
+    { /* POWER12, ISA3.20 */
+        .name = "power12",
+        .pvr = CPU_POWERPC_LOGICAL_3_20,
+        .pcr = PCR_COMPAT_3_20,
+        .pcr_level = PCR_COMPAT_3_20,
+        .max_vthreads = 8,
+    },
 };
 
 static const CompatInfo *compat_by_pvr(uint32_t pvr)
diff --git a/target/ppc/cpu-models.h b/target/ppc/cpu-models.h
index ef019cdb1f3c..fcd34649dbe7 100644
--- a/target/ppc/cpu-models.h
+++ b/target/ppc/cpu-models.h
@@ -390,6 +390,7 @@ enum {
     CPU_POWERPC_LOGICAL_3_00       = 0x0F000005,
     CPU_POWERPC_LOGICAL_3_10       = 0x0F000006,
     CPU_POWERPC_LOGICAL_3_10_P11   = 0x0F000007,
+    CPU_POWERPC_LOGICAL_3_20       = 0x0F000008,
 };
 
 /* System version register (used on MPC 8xxx)                                */
diff --git a/target/ppc/cpu.h b/target/ppc/cpu.h
index 0f44096bad77..8200a9b83230 100644
--- a/target/ppc/cpu.h
+++ b/target/ppc/cpu.h
@@ -2758,6 +2758,7 @@ enum {
     PCR_COMPAT_2_07     = PPC_BIT(60),
     PCR_COMPAT_3_00     = PPC_BIT(59),
     PCR_COMPAT_3_10     = PPC_BIT(58),
+    PCR_COMPAT_3_20     = PPC_BIT(57),
     PCR_VEC_DIS         = PPC_BIT(0), /* Vec. disable (bit NA since POWER8) */
     PCR_VSX_DIS         = PPC_BIT(1), /* VSX disable (bit NA since POWER8) */
     PCR_TM_DIS          = PPC_BIT(2), /* Trans. memory disable (POWER8) */
-- 
2.54.0 (Apple Git-157)


