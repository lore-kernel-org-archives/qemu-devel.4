Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37AD1606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 06:17:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GN945R+4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgFfL-0003Wv-7g; Wed, 23 Dec 2026 01:17:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xgFfJ-0003Vp-Nl; Wed, 23 Dec 2026 01:17:33 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xgFfH-0007Z9-7c; Wed, 23 Dec 2026 01:17:33 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN41dJV2394193; Wed, 23 Dec 2026 06:17:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=2DVB2beNFmpX/43LQ
 DI7s7i9HIQx15LIgOMfNICvUxk=; b=GN945R+4cEF2n27CWZtBQ+eDNlMyE2hIe
 FSRT7a0xSeeWcxc98RPS9/EYkAltO/hXMnKOkuZlPA4I5L/WC3UZLkxhSd5/T5Mi
 Pb0erjKSE9JrlTf/46/t4CWa0lBKoG3T1zcs+VNHM3UVd+KRYeGH+gRDLgPJw2UG
 jGugU3aEaZ0cQILSbmOi/ynnhyLj7Rf6Q35Ed//9KKoXP6vng1bsYsbxMDZ0rLb4
 UexU7SjyiD5RjJMoWOjFiRIKFu4RkvKelWbjsNIGPqBSE4VWiSq8XmkYu1+LsVkl
 SB0qZFXqtjooAN9kfi5lQHe8Q2jiawrFYu61LjCgYhjLKlzy8dRKQ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmkgqjj-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 23 Dec 2026 06:17:29 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN44Fxc1745223; Wed, 23 Dec 2026 06:17:28 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jqw5g20f5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 23 Dec 2026 06:17:28 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BN6HRMN28443254
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 23 Dec 2026 06:17:27 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8539458058;
 Wed, 23 Dec 2026 06:17:27 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7FC3D58057;
 Wed, 23 Dec 2026 06:17:22 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.124.213.52])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 23 Dec 2026 06:17:22 +0000 (GMT)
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
Subject: [PATCH 2/5] target/ppc: Add Power12 exception model
Date: Wed, 23 Dec 2026 11:46:26 +0530
Message-ID: <20261223061629.35016-3-amachhiw@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223061629.35016-1-amachhiw@linux.ibm.com>
References: <20261223061629.35016-1-amachhiw@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: S48EWn0V5EBJsLj85VVK_sKHNHP1QsuD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMSBTYWx0ZWRfX6sv/e1kNFRon
 Q4g8S6raqbL73isq63foneCciKp7aO1S5VbG+zszRoeTAmPrk7XDQS0O8N7ki7LbOw+2IRDMi0C
 6stWcVfjTwMV2vFeZZwufPxILz36598=
X-Proofpoint-ORIG-GUID: zT714YymtFGT2gA9OzQyLlAIoji3pfVD
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b2b6779 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=pJJ8l2ps7t7XghZm5c4A:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMSBTYWx0ZWRfX7lSOpTcv2tF5
 je3pMIK6lqn6/CJTCa6lU05LInU3XeokgNHm1T4SWVxT1rik5GZT8VZAluWlsUb6uZ/tdz6etvR
 r5vKOsdtfM1u970pe7vw2xugqg7fcUOEisz+30g4P5p46aFOoPgEylLOlzMQX1oTKGFERMItIo/
 EiRUaIceuys46TmqXFxWyIjXtrp4NIvrVlg2aYVU2B60arquF9RjIJxxzWKL/SkC5begU0V9zwW
 pzd5X6qxGQp+NoTx9l0EA4AA6WhQ8PoIeoQDQycapsOpJ9eGu5fbcQFm31b1UeTmqC8U6LuhNxs
 iOx/8br/UAc2Wz4m7J0355NaKYNFTgPkpJKNnV4iNDToec1yzSxUfOMvKuI8XCep9bD+QyzpWZI
 AR339lHM2uI9VkmL/xq8HeI3TMTbv+/ts4B/YM8YH+pc2l0nS2xHWQ2+1zO2fBqt5MyNK292iZO
 +zaa8EwnKhqdq853uNw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230021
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

Add the POWERPC_EXCP_POWER12 exception model, same as Power10/Power11,
and handle it wherever the Power11 exception model is handled.

Signed-off-by: Frederic Barrat <fbarrat@linux.ibm.com>
Signed-off-by: Aditya Gupta <adityag@linux.ibm.com>
Signed-off-by: Amit Machhiwal <amachhiw@linux.ibm.com>
---
 target/ppc/cpu.h             | 2 ++
 target/ppc/cpu_init.c        | 1 +
 target/ppc/excp_helper.c     | 3 +++
 target/ppc/tcg-excp_helper.c | 1 +
 4 files changed, 7 insertions(+)

diff --git a/target/ppc/cpu.h b/target/ppc/cpu.h
index 8200a9b83230..8b98db5d3277 100644
--- a/target/ppc/cpu.h
+++ b/target/ppc/cpu.h
@@ -222,6 +222,8 @@ typedef enum powerpc_excp_t {
     POWERPC_EXCP_POWER10,
     /* POWER11 exception model           */
     POWERPC_EXCP_POWER11,
+    /* POWER12 exception model           */
+    POWERPC_EXCP_POWER12,
     /* PPE42 exception model            */
     POWERPC_EXCP_PPE42,
 } powerpc_excp_t;
diff --git a/target/ppc/cpu_init.c b/target/ppc/cpu_init.c
index 7f3036d903ea..b1a2a25c8486 100644
--- a/target/ppc/cpu_init.c
+++ b/target/ppc/cpu_init.c
@@ -7684,6 +7684,7 @@ void ppc_cpu_dump_state(CPUState *cs, FILE *f, int flags)
     case POWERPC_EXCP_POWER8:
     case POWERPC_EXCP_POWER9:
     case POWERPC_EXCP_POWER10:
+    case POWERPC_EXCP_POWER12:
         qemu_fprintf(f, "HSRR0 " TARGET_FMT_lx " HSRR1 " TARGET_FMT_lx "\n",
                      env->spr[SPR_HSRR0], env->spr[SPR_HSRR1]);
         break;
diff --git a/target/ppc/excp_helper.c b/target/ppc/excp_helper.c
index 76ac41e964d3..80172116eaa4 100644
--- a/target/ppc/excp_helper.c
+++ b/target/ppc/excp_helper.c
@@ -1751,6 +1751,7 @@ void powerpc_excp(PowerPCCPU *cpu, int excp)
     case POWERPC_EXCP_POWER9:
     case POWERPC_EXCP_POWER10:
     case POWERPC_EXCP_POWER11:
+    case POWERPC_EXCP_POWER12:
         powerpc_excp_books(cpu, excp);
         break;
     case POWERPC_EXCP_PPE42:
@@ -2168,6 +2169,7 @@ static int ppc_next_unmasked_interrupt(CPUPPCState *env)
     case POWERPC_EXCP_POWER9:
     case POWERPC_EXCP_POWER10:
     case POWERPC_EXCP_POWER11:
+    case POWERPC_EXCP_POWER12:
         return p9_next_unmasked_interrupt(env, pending_interrupts, lpcr);
     default:
         break;
@@ -2532,6 +2534,7 @@ static void ppc_deliver_interrupt(CPUPPCState *env, int interrupt)
     case POWERPC_EXCP_POWER9:
     case POWERPC_EXCP_POWER10:
     case POWERPC_EXCP_POWER11:
+    case POWERPC_EXCP_POWER12:
         return p9_deliver_interrupt(env, interrupt);
     default:
         break;
diff --git a/target/ppc/tcg-excp_helper.c b/target/ppc/tcg-excp_helper.c
index 6ff24e8b7197..e99255a25b14 100644
--- a/target/ppc/tcg-excp_helper.c
+++ b/target/ppc/tcg-excp_helper.c
@@ -270,6 +270,7 @@ void ppc_cpu_do_transaction_failed(CPUState *cs, hwaddr physaddr,
     case POWERPC_EXCP_POWER9:
     case POWERPC_EXCP_POWER10:
     case POWERPC_EXCP_POWER11:
+    case POWERPC_EXCP_POWER12:
         /*
          * Machine check codes can be found in processor User Manual or
          * Linux or skiboot source.
-- 
2.54.0 (Apple Git-157)


