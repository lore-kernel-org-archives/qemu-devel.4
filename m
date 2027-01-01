Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9059606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 13:03:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=s4vevC4E
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjcHo-0006Zw-N9; Fri, 01 Jan 2027 08:03:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xjcH3-0005xy-9k; Fri, 01 Jan 2027 08:02:41 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xjcGy-0004qj-EO; Fri, 01 Jan 2027 08:02:24 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 701B0EkE3652167; Fri, 1 Jan 2027 13:02:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=0rSGQD2HfUH6zy4UC
 mU+KxOOwe/fyJeJjaDW4By++Zw=; b=s4vevC4EAD09hIlD+Gbwk0o/MQA/9PTv7
 HOpTWN9iLB+ovuCc9HuS4Kx5xGr04o0u/yv7BIop10XflXSdEI230itFcCzNe821
 7kdaRqVd6e/b371t9b5hSuwgnTfd1IFDssRH0hqfwp4kg1UItkniG0tNSkj4U8OQ
 jJAgaQIdoWlBnK0JuYsalMFqsDstsPXnO0rvY3kM5e+yqUQt/7y7ZEpw4mFUEV9d
 1w98cZHADoojJu/60aJCnIxYq5ktX487wrWfvBjE6bLuVVWI57OoG+pQ4d9xXnU/
 eg/MMRopmoZ6w3FG1zfrWuy0eg41wG6dx8CXJXlgEPC8B/S3ww7dw==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt5a4n91x-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 13:02:13 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 701AnLQH543849; Fri, 1 Jan 2027 13:02:12 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jx4yr97ct-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 13:02:12 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com
 [10.241.53.103])
 by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 701D2A0R17826554
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 1 Jan 2027 13:02:11 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E3E3258083;
 Fri,  1 Jan 2027 13:02:10 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id AF6305807D;
 Fri,  1 Jan 2027 13:02:05 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.27.150])
 by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri,  1 Jan 2027 13:02:05 +0000 (GMT)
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
Subject: [PATCH v3 2/5] target/ppc: Add Power12 compat mode
Date: Fri,  1 Jan 2027 18:31:41 +0530
Message-ID: <20270101130144.32963-3-amachhiw@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20270101130144.32963-1-amachhiw@linux.ibm.com>
References: <20270101130144.32963-1-amachhiw@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA1MSBTYWx0ZWRfX/fKfGFmmPdpi
 N3bWa2gGN5hgrCANIriZkO30jAUWN7Z2p8/YZcWZdjy1KiM1aORem7uy2OKMOSvPSNgBio6UE58
 P6ZXSOzT0Zdg3g3QQopK543uR1orejveHqzkb3AlfjB8Ndiy6Hwr+fnNkeuV07K9aO05xIu2k/r
 AVYdbSRi9an6PSVymWthDTxfHNhus6A35CCd/Ja9F+mpxspoet28vftNfowlRUPuFN9TajOG3xg
 RcC3T1poT39ec6/VNjywF8EXB4/zfuZiDyPF7OgOOhNnACmih47RNpS7qNWZstaryIJck6C5H3M
 lVTHxI5CL+aM6mpda9Rg8vB070dt0M+l8iZLStDlOIfXZ4H49fPO6XF4lQ6aNx0ccmB5otIHrBv
 f0u5cjOF4QGorJ/0iLTxnhd/OC8L+sh/u71C/nIbi77UUEhpB0l2zfjISUih8ESHU08L+bZsY18
 Ff6i81FEcZAvgKE1NHQ==
X-Proofpoint-GUID: wgZOcYqAyDUmwn1t_bAYogmU-StBNtK5
X-Authority-Analysis: v=2.4 cv=epNKXYpX c=1 sm=1 tr=0 ts=6b37a3d5 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=YY_-XKmoFe4A:10 a=6gVrcd9FczAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=uG-A6fRo6aVrXn6DnYgA:9 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-ORIG-GUID: be-RD3sjMU2VFIJepMu9FpZbiXlsTR_Y
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA1MSBTYWx0ZWRfX7eiBYmj8Jp9Y
 lp8koAngP7xJspS8RDY7Q3sZxTO3xnrAiqhY2lNYU5MUIqSZoDEhIp8LlVFBtoSZiudCJRbrA9J
 Gq+WSdsV5VkG993a69i94avSpyQ9ieI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 phishscore=0 suspectscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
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

From: Frederic Barrat <fbarrat@linux.ibm.com>

Add PCR_COMPAT_3_20, the logical PVR for ISA 3.2 and a "power12" entry
in the compat table.  Add PCR_COMPAT_3_20 to the PCR value of the older
compat modes, including Power11, like it is done for the other levels.
PCR_COMPAT_3_20 is not in Power12's PCR mask, so this has no effect on
Power12 itself, only on a future CPU that lists it in its PCR mask.

Signed-off-by: Frederic Barrat <fbarrat@linux.ibm.com>
Signed-off-by: Aditya Gupta <adityag@linux.ibm.com>
Tested-by: Gautam Menghani <gautam@linux.ibm.com>
Reviewed-by: Chinmay Rath <rathc@linux.ibm.com>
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
index 9a018274d5e7..37b2698e4539 100644
--- a/target/ppc/cpu.h
+++ b/target/ppc/cpu.h
@@ -2756,6 +2756,7 @@ enum {
     PCR_COMPAT_2_07     = PPC_BIT(60),
     PCR_COMPAT_3_00     = PPC_BIT(59),
     PCR_COMPAT_3_10     = PPC_BIT(58),
+    PCR_COMPAT_3_20     = PPC_BIT(57),
     PCR_VEC_DIS         = PPC_BIT(0), /* Vec. disable (bit NA since POWER8) */
     PCR_VSX_DIS         = PPC_BIT(1), /* VSX disable (bit NA since POWER8) */
     PCR_TM_DIS          = PPC_BIT(2), /* Trans. memory disable (POWER8) */
-- 
2.54.0 (Apple Git-157)


