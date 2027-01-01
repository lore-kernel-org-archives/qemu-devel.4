Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D058606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 19:05:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=HVCD2Czv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjhwU-0001ta-Rp; Fri, 01 Jan 2027 14:05:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xjhvh-0001Rs-FE
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 14:04:46 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xjhvf-0003JJ-AT
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 14:04:45 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 701J0EUQ536734
 for <qemu-devel@nongnu.org>; Fri, 1 Jan 2027 19:04:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=7Urp0F1uzK0l2Cfsx
 8063Yan+Llii01RL633lZxleYs=; b=HVCD2CzvsbIWZBG5zJhx7Tkt0tn70BwxC
 4KOXD8D4iNWyJN+vEAZ271dH92YAWSM+1K/X0wDLVhMATUiU4IggtWw+mcFQhPqL
 6/Bd+lZJ+NgJ9rOOiki3q+e6h7US1HEWR95CFcLIJcCM1wcYCDrw6FJDbFG8Xstc
 IwCAjoKB2Dyp9FwjjZtvCNVZIObPkuo+tX5TfQ25PLfaTsPOxpG0x2PL5/dM9JsA
 8EI4CVKdFx+BPhZh5dVUsbUwjwdaqf35bMN1ghUFJLQB79SPMzKGR/AOKzzXyd7b
 Ok0o9WOejKaGgVFCB9txD99uA9Ym6MwxykVjoVt10BeGZ0AmyYJjg==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt53461jc-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 01 Jan 2027 19:04:41 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 701InQBg649472
 for <qemu-devel@nongnu.org>; Fri, 1 Jan 2027 19:04:40 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jwqabma5a-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 01 Jan 2027 19:04:40 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 701J4dxO15008388
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 1 Jan 2027 19:04:39 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 359875803F;
 Fri,  1 Jan 2027 19:04:39 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D18CF58056;
 Fri,  1 Jan 2027 19:04:35 +0000 (GMT)
Received: from Mac.com (unknown [9.43.59.224])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri,  1 Jan 2027 19:04:35 +0000 (GMT)
From: Harsh Prateek Bora <harshpb@linux.ibm.com>
To: qemu-devel@nongnu.org
Cc: Amit Machhiwal <amachhiw@linux.ibm.com>,
 Gautam Menghani <gautam@linux.ibm.com>, Chinmay Rath <rathc@linux.ibm.com>,
 Utkarsh Verma <uverma@linux.ibm.com>
Subject: [PULL 14/18] target/ppc: Merge POWER10 and POWER11 exception models
 into POWER1x
Date: Sat,  2 Jan 2027 00:33:36 +0530
Message-ID: <20270101190322.26493-34-harshpb@linux.ibm.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20270101190322.26493-20-harshpb@linux.ibm.com>
References: <20270101190322.26493-20-harshpb@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA3NSBTYWx0ZWRfX0ZIRCagbDvhD
 BEMXUvCSixndGj4tzADQ9idLHUA2QS+EWgXpxmGQlAcQCcQVJ2Y3TCQnG9a6hWoJmXytj4Ye3l+
 kMBofWgmKCMppjvL4GedzB4o0N28Tzk+aVN7mrDCDqpwXPqcOrmhDPX1oUAeBvOhDkGObw1brGF
 X3y3rqsmdmcifUCinMS30HzQ6+gQ7OejrpYNoedpTIDu+4D2jr8RTWXzbDTdaYQUsQk37qPKc24
 edfNII9I4V/SnwIGLBpobaGI4lSBDbocnOGBWchurChm0xd0rlNb9jvP994iXaWdsQ1gQ60wQG6
 lsF/W5mMXKCr5ou+fv+dvjEd4/LBtl1FuDTdkP/rh9++srRKpZa7pYmc/wRkQOEMNnTC1yMCR10
 oJTlFnY6vKf8SwDZBitHaTE6AcTY8kYIvjYw9GDp38Y0xTCXdijjz5PpiMFDNS0Umn+Nnw9AQ/J
 OQb0g+8d9rbmIyCHLwA==
X-Authority-Analysis: v=2.4 cv=cLF1IVeN c=1 sm=1 tr=0 ts=6b37f8c9 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=YY_-XKmoFe4A:10 a=f7IdgyKtn90A:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22
 a=VnNF1IyMAAAA:8 a=HSDvGER13Ta5oP6DTJAA:9 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-GUID: faIjLCKER4u__TycRyLCgC7nBlKg2zlm
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA3NSBTYWx0ZWRfX51ZJT+qE3rZ7
 1ZRpOE97LfcmUUNeiYm5rV8/MzsE9VEzzfyOo7yrW4ca3krLJ7JsyuJ5HN5oMpNeRiEy0ubWVgi
 WFBqKZyvSSswVPprAcE47sD0AvA4VJ4=
X-Proofpoint-ORIG-GUID: faIjLCKER4u__TycRyLCgC7nBlKg2zlm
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

From: Amit Machhiwal <amachhiw@linux.ibm.com>

POWERPC_EXCP_POWER10 and POWERPC_EXCP_POWER11 are handled identically
everywhere: they are listed together in every excp_model switch, and the
POWER10-specific behaviour (LPCR[HAIL], reserved AIL=2) is keyed off the
LPCR mask rather than the exception model.

Merge them into a single POWERPC_EXCP_POWER1x, which also covers POWER11
in ppc_cpu_dump_state(), where it was missing.  No functional change
otherwise.

Tested-by: Gautam Menghani <gautam@linux.ibm.com>
Reviewed-by: Chinmay Rath <rathc@linux.ibm.com>
Signed-off-by: Amit Machhiwal <amachhiw@linux.ibm.com>
Reviewed-by: Utkarsh Verma <uverma@linux.ibm.com>
Message-ID: <20270101130144.32963-2-amachhiw@linux.ibm.com>
Signed-off-by: Harsh Prateek Bora <harshpb@linux.ibm.com>
---
 target/ppc/cpu.h             | 6 ++----
 target/ppc/cpu_init.c        | 6 +++---
 target/ppc/excp_helper.c     | 9 +++------
 target/ppc/tcg-excp_helper.c | 3 +--
 4 files changed, 9 insertions(+), 15 deletions(-)

diff --git a/target/ppc/cpu.h b/target/ppc/cpu.h
index 29c94de8e0..9a018274d5 100644
--- a/target/ppc/cpu.h
+++ b/target/ppc/cpu.h
@@ -218,10 +218,8 @@ typedef enum powerpc_excp_t {
     POWERPC_EXCP_POWER8,
     /* POWER9 exception model           */
     POWERPC_EXCP_POWER9,
-    /* POWER10 exception model           */
-    POWERPC_EXCP_POWER10,
-    /* POWER11 exception model           */
-    POWERPC_EXCP_POWER11,
+    /* POWER10 and later exception model */
+    POWERPC_EXCP_POWER1x,
     /* PPE42 exception model            */
     POWERPC_EXCP_PPE42,
 } powerpc_excp_t;
diff --git a/target/ppc/cpu_init.c b/target/ppc/cpu_init.c
index 3d7ef91e3f..e789d46205 100644
--- a/target/ppc/cpu_init.c
+++ b/target/ppc/cpu_init.c
@@ -6641,7 +6641,7 @@ POWERPC_FAMILY(POWER10)(ObjectClass *oc, const void *data)
     pcc->radix_page_info = &POWER10_radix_page_info;
     pcc->lrg_decr_bits = 56;
 #endif
-    pcc->excp_model = POWERPC_EXCP_POWER10;
+    pcc->excp_model = POWERPC_EXCP_POWER1x;
     pcc->bus_model = PPC_FLAGS_INPUT_POWER9;
     pcc->bfd_mach = bfd_mach_ppc64;
     pcc->flags = POWERPC_FLAGS_POWER10;
@@ -6701,7 +6701,7 @@ POWERPC_FAMILY(POWER11)(ObjectClass *oc, const void *data)
     pcc->radix_page_info = &POWER10_radix_page_info;
     pcc->lrg_decr_bits = 56;
 #endif
-    pcc->excp_model = POWERPC_EXCP_POWER11;
+    pcc->excp_model = POWERPC_EXCP_POWER1x;
     pcc->bus_model = PPC_FLAGS_INPUT_POWER9;
     pcc->bfd_mach = bfd_mach_ppc64;
     pcc->flags = POWERPC_FLAGS_POWER11;
@@ -7673,7 +7673,7 @@ void ppc_cpu_dump_state(CPUState *cs, FILE *f, int flags)
     case POWERPC_EXCP_POWER7:
     case POWERPC_EXCP_POWER8:
     case POWERPC_EXCP_POWER9:
-    case POWERPC_EXCP_POWER10:
+    case POWERPC_EXCP_POWER1x:
         qemu_fprintf(f, "HSRR0 " TARGET_FMT_lx " HSRR1 " TARGET_FMT_lx "\n",
                      env->spr[SPR_HSRR0], env->spr[SPR_HSRR1]);
         break;
diff --git a/target/ppc/excp_helper.c b/target/ppc/excp_helper.c
index 76ac41e964..0b1c50b056 100644
--- a/target/ppc/excp_helper.c
+++ b/target/ppc/excp_helper.c
@@ -1749,8 +1749,7 @@ void powerpc_excp(PowerPCCPU *cpu, int excp)
     case POWERPC_EXCP_POWER7:
     case POWERPC_EXCP_POWER8:
     case POWERPC_EXCP_POWER9:
-    case POWERPC_EXCP_POWER10:
-    case POWERPC_EXCP_POWER11:
+    case POWERPC_EXCP_POWER1x:
         powerpc_excp_books(cpu, excp);
         break;
     case POWERPC_EXCP_PPE42:
@@ -2166,8 +2165,7 @@ static int ppc_next_unmasked_interrupt(CPUPPCState *env)
     case POWERPC_EXCP_POWER8:
         return p8_next_unmasked_interrupt(env, pending_interrupts, lpcr);
     case POWERPC_EXCP_POWER9:
-    case POWERPC_EXCP_POWER10:
-    case POWERPC_EXCP_POWER11:
+    case POWERPC_EXCP_POWER1x:
         return p9_next_unmasked_interrupt(env, pending_interrupts, lpcr);
     default:
         break;
@@ -2530,8 +2528,7 @@ static void ppc_deliver_interrupt(CPUPPCState *env, int interrupt)
     case POWERPC_EXCP_POWER8:
         return p8_deliver_interrupt(env, interrupt);
     case POWERPC_EXCP_POWER9:
-    case POWERPC_EXCP_POWER10:
-    case POWERPC_EXCP_POWER11:
+    case POWERPC_EXCP_POWER1x:
         return p9_deliver_interrupt(env, interrupt);
     default:
         break;
diff --git a/target/ppc/tcg-excp_helper.c b/target/ppc/tcg-excp_helper.c
index 6ff24e8b71..fdf4302d33 100644
--- a/target/ppc/tcg-excp_helper.c
+++ b/target/ppc/tcg-excp_helper.c
@@ -268,8 +268,7 @@ void ppc_cpu_do_transaction_failed(CPUState *cs, hwaddr physaddr,
 #if defined(TARGET_PPC64)
     case POWERPC_EXCP_POWER8:
     case POWERPC_EXCP_POWER9:
-    case POWERPC_EXCP_POWER10:
-    case POWERPC_EXCP_POWER11:
+    case POWERPC_EXCP_POWER1x:
         /*
          * Machine check codes can be found in processor User Manual or
          * Linux or skiboot source.
-- 
2.52.0


