Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18990606A31F
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 07:30:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XcxumUy0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xi5Au-0008Et-H5; Mon, 28 Dec 2026 02:29:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xi59w-0008AN-RN; Mon, 28 Dec 2026 02:29:15 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xi59u-0000el-Sc; Mon, 28 Dec 2026 02:28:44 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BS40Kbg000910; Mon, 28 Dec 2026 07:28:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=gPN7NeJLqFUnUcpzx
 pJjTVhjurf8Bi3lLNjeykHjImk=; b=XcxumUy0Dc9cU96PhBRB9pX6Um6itgOJe
 1aBGgCWV5lowO7142udMgiIoCoKJBqMeE18yfpJHJlzIfnpJC/noz0NH9w+kSSbW
 1Ng3aiUHGyHJSVzc3DUuoSpNVNYZcUo6mM75oRZxSVoUTbg4bSR2FBdv1wL7T6bc
 BD9MczBIudGnSnGuktHfJiX87lvO4an9JDd9Egn0ImCd6uq1+Scn2d1JlErY+EdS
 42SIw+s5tcfVOuLxmcXxq5lQILxEvIndsEMtAUiekDgC0Gsl9MnT55G3THXat3Rr
 mOwXPyJzJjtXwdtrfWD2uzvBG+5AsESJfsuGHRE4/gvWUdLmVhHGg==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt533ntgx-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 28 Dec 2026 07:28:37 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BS3njiw148296; Mon, 28 Dec 2026 07:28:36 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jtr9w3shu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 28 Dec 2026 07:28:36 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BS7RddS24904376
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 28 Dec 2026 07:27:39 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A2DF858059;
 Mon, 28 Dec 2026 07:28:34 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 960FD58057;
 Mon, 28 Dec 2026 07:28:29 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.124.214.75])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 28 Dec 2026 07:28:29 +0000 (GMT)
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
Subject: [PATCH v2 2/5] target/ppc: Add Power12 compat mode
Date: Mon, 28 Dec 2026 12:58:00 +0530
Message-ID: <20261228072803.5171-3-amachhiw@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261228072803.5171-1-amachhiw@linux.ibm.com>
References: <20261228072803.5171-1-amachhiw@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyNiBTYWx0ZWRfX/luI7RVKt4HF
 0UxuiwfSnKbAgcnU5B3f0VW8+5lwE/9DPWjd6Au2KfTPs0bEcCMMH7Bnj7eMG48mll2IhKDN3nD
 m5FwXPo3BNe9a2JxqOr1ULYHZmOgqkqZH80oep6pnb7pkkh92WhUXlon6N3FcI77QpmVAaNW+W+
 5ocUNU1m8lCmu6FFF8sNZxgx+4xbduLJpN4Kotl1hT96eoTyx3NQnJ+swjCg3CpYas+kUwgKQEm
 omnQ7lyTM79nxZx4RJ70vGsHEMP7hDAsPUbHzLaoNI1i3UC8MlwsLihWpIgFC7zH3FFZzoiRsst
 9dbBHFz3brje4NBCR/sM3qWlzSLt2lSY8GrX5ZX3U/s58c1iT5LnllqVTLIPLY+PVz5xDVcZvGI
 3JscItVCyIeQJCnVVYOjtJdH5Zu4pqNqg50IPTft9O0pzacloxaUt3fZOwWKPSJPRe7dT/sWqjK
 EcK59lynx06jGWYp8xA==
X-Authority-Analysis: v=2.4 cv=cLF1IVeN c=1 sm=1 tr=0 ts=6b320fa5 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=uG-A6fRo6aVrXn6DnYgA:9
X-Proofpoint-GUID: 6yjuxHjLSkKjVv6n-FKQkBbWVBWMrBZs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyNiBTYWx0ZWRfX9WqRw9pIfNeC
 oq4MXQS0Oy2P/gQYOT1wvjqzAen1ouZf3cOxC6gei+xfGQF5i/HK0j2HK30OYwmD0MqnkWhivgF
 LVoVb0cuFZmmG3ZqIv0qxmlk0LLs2ac=
X-Proofpoint-ORIG-GUID: KBfkEA5uA--hBrENiYy0dh8WKyqmQZRs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 malwarescore=0
 phishscore=0 clxscore=1015 priorityscore=1501 spamscore=0 lowpriorityscore=0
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
index 75284535b561..1d5b7d234940 100644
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


