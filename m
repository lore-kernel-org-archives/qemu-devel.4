Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1622606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 19:05:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=kHaYiFpE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjhwC-0001mv-26; Fri, 01 Jan 2027 14:05:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xjhvn-0001ZO-8D
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 14:04:55 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xjhvl-0004B4-CO
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 14:04:50 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 701J0G4j536932
 for <qemu-devel@nongnu.org>; Fri, 1 Jan 2027 19:04:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=wsoCF2W7vxpWzIggS
 RYgtXxKqkX8EWPRtMEBlCugJuY=; b=kHaYiFpEojp/yMsbHDTF/ht7VFmGdO6d4
 Aji3DHhwcwmmeR74jx2Sfkj5NeT4iNvYFTdg0UNwjyjXiVHgm2IeAyLRE4nosd7r
 L2UyxWbuUQj2SJCQFnhki+5FfgnG+qPlFn8Y3SPn4ICw18Z2HrbkVfrkDVFhsVxX
 aMlMblYfniQxcJQDBttJ2ZMEHpSPbGenJV1FMozHsHlvPABP42jv4GNIBuXSsgdE
 YUZs++35Kktz/6acrRtZDLsQXNLxWlBjcREDYiIP1HKUcuV8FP4UwBpQDq9hkpf+
 sMQeyHXs3u3JvMt9yEb/UY4icQSYEMvYWmIJPFddhFzAyROitJFmQ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt53461jf-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 01 Jan 2027 19:04:47 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 701InRe42986313
 for <qemu-devel@nongnu.org>; Fri, 1 Jan 2027 19:04:46 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jw595fp7r-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 01 Jan 2027 19:04:46 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 701J4jrg17564330
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 1 Jan 2027 19:04:45 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1DEE658061;
 Fri,  1 Jan 2027 19:04:45 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 428995805A;
 Fri,  1 Jan 2027 19:04:40 +0000 (GMT)
Received: from Mac.com (unknown [9.43.59.224])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri,  1 Jan 2027 19:04:39 +0000 (GMT)
From: Harsh Prateek Bora <harshpb@linux.ibm.com>
To: qemu-devel@nongnu.org
Cc: Frederic Barrat <fbarrat@linux.ibm.com>,
 Aditya Gupta <adityag@linux.ibm.com>,
 Gautam Menghani <gautam@linux.ibm.com>, Chinmay Rath <rathc@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>,
 Utkarsh Verma <uverma@linux.ibm.com>
Subject: [PULL 15/18] target/ppc: Add Power12 compat mode
Date: Sat,  2 Jan 2027 00:33:37 +0530
Message-ID: <20270101190322.26493-35-harshpb@linux.ibm.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20270101190322.26493-20-harshpb@linux.ibm.com>
References: <20270101190322.26493-20-harshpb@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA3NSBTYWx0ZWRfX0woiDCAzyOcr
 srjXSRU7F+IFe9fbNXtYfZex08pwF6H4d/ysxaOqXoJJDrElfCfRDCqWc7+WrGberfjHC8j9HQa
 TzbYPBe86Zp16rTKfL42t+n9u/suJTxEW+9MoZbx3RDmHWb5YxfoSp+4ERmgp7t2kyDtfzG0FlJ
 EW7L0B4JwVvpUMutc4kdO5kh2Rc9lpd3yjiYI0AZlIXzTxvZzVUAI4MUrjMbKOoqMcubVOEELBy
 s2xZ3BOTahdDv/qFgurly7OuWWFGAkojnYhZxq1usJKpnIaa5O1tUSG7UmFqG4kxXgPzOzRmY48
 CgjimcCWlAhU6FYD+e/sMQJY5fAFKvQxvE0ybGCu6611+SelZqFyk+tcSaumkO2oyESIXAIY+T7
 No7pxP3EWyWNsm++I7mx4NtVzy2i0WtUk/RarcHSmrT91NhLn8TKd91owyxs9MAkVaygjsiDd6d
 2Yr0zn/9YlPm1zLyjpw==
X-Authority-Analysis: v=2.4 cv=cLF1IVeN c=1 sm=1 tr=0 ts=6b37f8cf cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=YY_-XKmoFe4A:10 a=f7IdgyKtn90A:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22
 a=VnNF1IyMAAAA:8 a=V5jVHq-A_xdsakasrxsA:9 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-GUID: qQKFbqJ55zvKKJPSvx4yfNriUp8yQ7TN
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA3NSBTYWx0ZWRfXzFIesewefgcn
 KR/9nBdluOV/DaOmpp2xsZn2OgmCE+ipKoTC646Kv33DDMv+H4RtlpGF+Vypz+JQJbBhBmz/U6g
 m0xsd5t7vlCEzUOJU9uhggJw/IRDx8A=
X-Proofpoint-ORIG-GUID: qQKFbqJ55zvKKJPSvx4yfNriUp8yQ7TN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_05,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 malwarescore=0
 phishscore=0 clxscore=1015 priorityscore=1501 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701010075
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
Reviewed-by: Utkarsh Verma <uverma@linux.ibm.com>
Message-ID: <20270101130144.32963-3-amachhiw@linux.ibm.com>
Signed-off-by: Harsh Prateek Bora <harshpb@linux.ibm.com>
---
 target/ppc/cpu-models.h |  1 +
 target/ppc/cpu.h        |  1 +
 target/ppc/compat.c     | 29 +++++++++++++++++++----------
 3 files changed, 21 insertions(+), 10 deletions(-)

diff --git a/target/ppc/cpu-models.h b/target/ppc/cpu-models.h
index ef019cdb1f..fcd34649db 100644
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
index 9a018274d5..37b2698e45 100644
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
diff --git a/target/ppc/compat.c b/target/ppc/compat.c
index 8740c8727b..d60fb3c924 100644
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
-- 
2.52.0


