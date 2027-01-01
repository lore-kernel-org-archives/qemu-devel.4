Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 078FD606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 19:05:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=fmxU3QgV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjhvL-0000nT-MS; Fri, 01 Jan 2027 14:04:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xjhuv-0000dp-IV
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 14:03:58 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xjhut-0004rD-S3
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 14:03:57 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 701J1CI33299522; Fri, 1 Jan 2027 19:03:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=YXAi/3lF1RLTySpu9
 a2sKHuqf/olPkqjwf4pNNL8V6E=; b=fmxU3QgVtXO+wAF8T7uX30LAxIB25XrnJ
 kXtOnnUiY1lSpx/E/aPL2Lsi3/7EM3Kne7OJ/L6jG7PLE3dT9cJ471WNTxeApSXT
 V+8sB2sKY3aAUjkzQ/Y6wG3D9pOqolBlQumxS+06W9sRih394Go367snEiENv3yo
 0Gym6scgtQ5lEkpEqA5+0uSF36eW2TJ8EWIneHEgLgXlQ8C0+3xSev2WM6qrZcX2
 Frq1ZDMA63aYyOOeKAjKyt6r2yw7eG4TQN43P7ZZrheo1CwS0WzG0Iax44hGaZaT
 2c6DYqQTFV0C9rPT24UqR4CsjNjzu8HqGg9W5+R/zKcCmDMTMxLQA==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt40edpnr-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 19:03:54 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 701InMUH3680050; Fri, 1 Jan 2027 19:03:53 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jx7g9sn3g-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 19:03:53 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 701J3qSv23921194
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 1 Jan 2027 19:03:52 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id BFB8F58063;
 Fri,  1 Jan 2027 19:03:51 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 570695803F;
 Fri,  1 Jan 2027 19:03:49 +0000 (GMT)
Received: from Mac.com (unknown [9.43.59.224])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri,  1 Jan 2027 19:03:48 +0000 (GMT)
From: Harsh Prateek Bora <harshpb@linux.ibm.com>
To: qemu-devel@nongnu.org
Cc: Showta Ishizaki <zakinko@snowrabbit.org>,
 Amit Machhiwal <amachhiw@linux.ibm.com>
Subject: [PULL 02/18] hw/ppc/spapr: Match the CAS PVR list terminator as PAPR
 requires
Date: Sat,  2 Jan 2027 00:33:24 +0530
Message-ID: <20270101190322.26493-22-harshpb@linux.ibm.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20270101190322.26493-20-harshpb@linux.ibm.com>
References: <20270101190322.26493-20-harshpb@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA3NSBTYWx0ZWRfX+t8pTNwEXKEp
 lG+dT6FHoNCRrnfHXvDOnkloxIqDbZkaE6Z0k5DFbR3VN4lNKumW1B2g4peXUBpxg8PZJzyqRyD
 2FdXv5cuWOJjo8TV1qHs74empBfvwBE=
X-Proofpoint-ORIG-GUID: 0FkwCpjUscReSzMMzIvm9e3h-wp-K30a
X-Proofpoint-GUID: 0FkwCpjUscReSzMMzIvm9e3h-wp-K30a
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA3NSBTYWx0ZWRfXw1eisIdmuNvq
 IZtIJuaoJgEjVTWw8mRNpLKGhJkGXu4x495i3kQUgin177pcIo2UQwikWca7dapcITc5zZTw6dU
 tlXvrTn1GlqV4vN/JUt3gCZpv6ZfPHmwKxJAICfzf7fV+bZJStL6MjenX4vVxAaQmqZRljzyxhU
 nqsJqR4C0Uht6UgHpzyaaP/dnkw6V9YN94ScD6U2d/ow5+1a+w6dnKcLs+Aj/oMyITiKW+inqtT
 1GkXYqLoG917HdHo5F7HIC+3MnolQLmM97vpgyyKn7GDsWBVqbzA2hg9Jv0kdSToNUgyKQg98mQ
 d7w/CS+HxYMQmfG4U3TC3hBth2DgCsWAAlvazsn9/M1/3dPtmgwakgu4bNr2Ehek0NrDssQZuLJ
 p++n5c5mBV7EbH9k8Jznz/7yb5i7BCeARk4qhoX33ziAiW30BbEzbvLp7g27XfSQxF13mmYe9sO
 CnB2xjK0HcGvxCv2EYg==
X-Authority-Analysis: v=2.4 cv=bufZl0ai c=1 sm=1 tr=0 ts=6b37f89a cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=YY_-XKmoFe4A:10 a=f7IdgyKtn90A:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22
 a=L9C5IM_eAAAA:8 a=VnNF1IyMAAAA:8 a=PhlsSjMKLhHeoXF9Hm8A:9
 a=d8_PwHeUR2dB5DzxAQPm:22 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_05,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 adultscore=0
 bulkscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701010075
Received-SPF: pass client-ip=148.163.158.5; envelope-from=harshpb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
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

From: Showta Ishizaki <zakinko@snowrabbit.org>

cas_check_pvr() stops at the first entry whose value has bits outside
its mask, before comparing that entry with the processor's PVR.  PAPR
has the PVR list processed "until either a List-entry allows the
process to continue, or the Terminator-list-entry has been processed",
and both of its "List-entry values of special interest", 0x00000000
0xFFFFFFFF ("matches any PVR value") and 0xFF000000 0x0FFFFFFF, are
terminators (B.6.2.3 in PAPR v10.60; the same text is in B.5.2.3 of
LoPAR 2.9 and B.6.2.3 of LoPAPR 1.1).  The terminator takes part in
the match like any other entry.

The check came after the comparison until commit 152ef803ceb1
("pseries: Rewrite CAS PVR compatibility logic") moved it in front.
That commit describes a change in how the compatibility mode is
chosen, not this one.

A client whose only entry for the processor is the terminator gets
"Couldn't negotiate a suitable PVR during CAS" today, and CAS returns
H_HARDWARE before the option vectors are parsed.  The ofwboot of an
out-of-tree NetBSD pseries port ends its list with 0xffff0000
0x0080ffff to cover Power10.  On -cpu power10 its request for XIVE in
vector 5 is ignored this way, and the guest stays on XICS.

Compare the entry first, and only then stop at a terminator.

Linux ends its list with a logical PVR that doubles as the terminator:
0xfffffffe 0x0f000001 (2.04 and earlier) in v6.1, and 0xfffffffd
0x0f000002 (2.05) now.  That entry now counts towards best_compat too.
Linux lists higher levels before it, so unless max-cpu-compat rules
those out the result does not change: with a Debian 6.1 kernel,
explicit_match and best_compat came out the same before and after
on POWER8, POWER9 and Power10.

Fixes: 152ef803ceb1 ("pseries: Rewrite CAS PVR compatibility logic")
Reviewed-by: Amit Machhiwal <amachhiw@linux.ibm.com>
Tested-by: Amit Machhiwal <amachhiw@linux.ibm.com>
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
Message-ID: <1796835446.2.cas-v2@snowrabbit.org>
Signed-off-by: Harsh Prateek Bora <harshpb@linux.ibm.com>
---
 hw/ppc/spapr_hcall.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/hw/ppc/spapr_hcall.c b/hw/ppc/spapr_hcall.c
index 708902934c..22a8ec9f58 100644
--- a/hw/ppc/spapr_hcall.c
+++ b/hw/ppc/spapr_hcall.c
@@ -1151,10 +1151,6 @@ static uint32_t cas_check_pvr(PowerPCCPU *cpu, uint32_t max_compat,
         pvr = ldl_be_phys(&address_space_memory, *addr + 4);
         *addr += 8;
 
-        if (~pvr_mask & pvr) {
-            break; /* Terminator record */
-        }
-
         if ((cpu->env.spr[SPR_PVR] & pvr_mask) == (pvr & pvr_mask)) {
             explicit_match = true;
         } else {
@@ -1162,6 +1158,14 @@ static uint32_t cas_check_pvr(PowerPCCPU *cpu, uint32_t max_compat,
                 best_compat = pvr;
             }
         }
+
+        if (~pvr_mask & pvr) {
+            /*
+             * Terminator record: matched above like any other entry and
+             * acts as the end of the PVR list marker.
+             */
+            break;
+        }
     }
 
     if (explicit_match && kvm_enabled()) {
-- 
2.52.0


