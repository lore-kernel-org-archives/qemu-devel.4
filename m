Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51634606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 13:03:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=TwCFSE4W
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjcHx-0006mt-Fy; Fri, 01 Jan 2027 08:03:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xjcGs-0005sq-UV; Fri, 01 Jan 2027 08:02:20 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xjcGq-0004d5-HE; Fri, 01 Jan 2027 08:02:14 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 701B0HIi3806607; Fri, 1 Jan 2027 13:02:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=ekI8We1SUanluJI3l
 5D1PN9ffLhnNyJigbI1EF/5Nl8=; b=TwCFSE4WFWhfHxgN7lpygejM7BhwgjI58
 rphXOYdKm0dkfdbuds2fIIunOgC4hdLuB4j2EkfeEL/fiW5QMSW1p+ocr70Rhuil
 GHHpzaBSgAbXVCSx4PwAwqDQqC/S5+XOJ4mBzt0K0qHoPo2KPBN6WgoDvkz97JPu
 hF+9PBxwzADeEW+vi7poiKs0q8DAU9GCF/qUevYBFl7zxFSoRtIS3Zh5HQxY98gw
 7O/YX60wiQTPwWeqQl/zj8zu3UJ4Ty21YQzznVF//Jwp5ZFSaK3nEWbWvO2QS88L
 v6RC9rpEA235wlumCCbp8D1J+d5pdp7yD0vq2MN/hMT7EGjDIRi6w==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt534593x-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 13:02:07 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 701AnKEi2116176; Fri, 1 Jan 2027 13:02:07 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jvpqus6px-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 13:02:07 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com
 [10.241.53.103])
 by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 701D19bC20120240
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 1 Jan 2027 13:01:09 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 19CE758084;
 Fri,  1 Jan 2027 13:02:05 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id CD97A58082;
 Fri,  1 Jan 2027 13:01:59 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.27.150])
 by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri,  1 Jan 2027 13:01:59 +0000 (GMT)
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
Subject: [PATCH v3 1/5] target/ppc: Merge POWER10 and POWER11 exception models
 into POWER1x
Date: Fri,  1 Jan 2027 18:31:40 +0530
Message-ID: <20270101130144.32963-2-amachhiw@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20270101130144.32963-1-amachhiw@linux.ibm.com>
References: <20270101130144.32963-1-amachhiw@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA1MSBTYWx0ZWRfX9e88qq4O/cV1
 iziT5SW+6URZR9G450XjFEcyWbMC2euGhT0R0rZaKWgfEvhs9RTMFstyQAT6WVEfdgkJWE5jZIA
 15rKYzDYhql+mPSrq+mqhU4KQ8Kbf0wt4eMBBYQPh0rbJXfgJ8CNdinxVotNeYs/QPw7Q49Tme5
 hWme2v7WtRuTl2f0NHCOAKtcTgzxt+21MVD3Q5WzuDbCeMu4yukxF5Ua030AnviBgRO86Bb4WGM
 zfLKRTcTFEP2BkDmnCN/7ZWZitBfk7kjVVdzyppkDcENilZhELu90EujSilqJpw+NW1cR6mdW2R
 GBkMOUmEgpR+s4qFBI88/+L8h9+RmLQbwzpgkW31vLzkTwI/z38JpiGnz07UeEXAjJsqJ3zkZHr
 mHgAaRYXqbtMmzl0FeXLkpeMWZkfZGG9IWe78Gdo9bnwjPTp8arPWdp28nhuEF5EF4tvGVBQD3x
 325I/+4wSTQzVxnGjVA==
X-Authority-Analysis: v=2.4 cv=cLF1IVeN c=1 sm=1 tr=0 ts=6b37a3d0 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=YY_-XKmoFe4A:10 a=6gVrcd9FczAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8
 a=HSDvGER13Ta5oP6DTJAA:9 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-GUID: xBufNLEFJk9Oo7kegvRN990u3uuD8OGg
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA1MSBTYWx0ZWRfX6H23nzrKzj8a
 JsOe6ZgzPNhn8Ex/tnV5I/6NPBOqe66b3fiys/jYwI3wYowLbi+DhDv2oxxjVZEopntcvkbAsD1
 Nm+QWxB7y25z/PQg8JscdZQfUuBkdKI=
X-Proofpoint-ORIG-GUID: yQFwEmlJ5GhrNkljS9GA6GbKi2E-Xpn-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 malwarescore=0
 phishscore=0 clxscore=1015 priorityscore=1501 spamscore=0 lowpriorityscore=0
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
---
 target/ppc/cpu.h             | 6 ++----
 target/ppc/cpu_init.c        | 6 +++---
 target/ppc/excp_helper.c     | 9 +++------
 target/ppc/tcg-excp_helper.c | 3 +--
 4 files changed, 9 insertions(+), 15 deletions(-)

diff --git a/target/ppc/cpu.h b/target/ppc/cpu.h
index 29c94de8e005..9a018274d5e7 100644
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
index fcf39e2edec2..d82c320922b2 100644
--- a/target/ppc/cpu_init.c
+++ b/target/ppc/cpu_init.c
@@ -6651,7 +6651,7 @@ POWERPC_FAMILY(POWER10)(ObjectClass *oc, const void *data)
     pcc->radix_page_info = &POWER10_radix_page_info;
     pcc->lrg_decr_bits = 56;
 #endif
-    pcc->excp_model = POWERPC_EXCP_POWER10;
+    pcc->excp_model = POWERPC_EXCP_POWER1x;
     pcc->bus_model = PPC_FLAGS_INPUT_POWER9;
     pcc->bfd_mach = bfd_mach_ppc64;
     pcc->flags = POWERPC_FLAGS_POWER10;
@@ -6711,7 +6711,7 @@ POWERPC_FAMILY(POWER11)(ObjectClass *oc, const void *data)
     pcc->radix_page_info = &POWER10_radix_page_info;
     pcc->lrg_decr_bits = 56;
 #endif
-    pcc->excp_model = POWERPC_EXCP_POWER11;
+    pcc->excp_model = POWERPC_EXCP_POWER1x;
     pcc->bus_model = PPC_FLAGS_INPUT_POWER9;
     pcc->bfd_mach = bfd_mach_ppc64;
     pcc->flags = POWERPC_FLAGS_POWER11;
@@ -7683,7 +7683,7 @@ void ppc_cpu_dump_state(CPUState *cs, FILE *f, int flags)
     case POWERPC_EXCP_POWER7:
     case POWERPC_EXCP_POWER8:
     case POWERPC_EXCP_POWER9:
-    case POWERPC_EXCP_POWER10:
+    case POWERPC_EXCP_POWER1x:
         qemu_fprintf(f, "HSRR0 " TARGET_FMT_lx " HSRR1 " TARGET_FMT_lx "\n",
                      env->spr[SPR_HSRR0], env->spr[SPR_HSRR1]);
         break;
diff --git a/target/ppc/excp_helper.c b/target/ppc/excp_helper.c
index 76ac41e964d3..0b1c50b0565b 100644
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
index 6ff24e8b7197..fdf4302d33f6 100644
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
2.54.0 (Apple Git-157)


