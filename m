Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69112606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 19:04:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=eMS8BODE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjhvM-0000ou-Ne; Fri, 01 Jan 2027 14:04:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xjhv3-0000h7-7r
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 14:04:13 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xjhv1-000633-Dp
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 14:04:04 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 701J0N8o3297893
 for <qemu-devel@nongnu.org>; Fri, 1 Jan 2027 19:04:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=mGPBvjMeSIl1HWh+8
 /E9a5GS8pe9cRIl3EBVfS6vaS8=; b=eMS8BODEXxJS39dDNN80/J9EpS1tHXUC0
 I3KCtRE/bbt1dfT2hxugIvBbSvvBFedwCpIR1Whcn1quPGUChaERHIHiOF5ZtHI/
 zpTPxdhEvp8wlFLcdb3FGznN8vG2IYnEN/JKkKMHt3WVziTT73PGENYDn+rRaSoE
 um4EdXVap8ipEya1B8EozL4WBOWw6tW3asCdWbSPjXPo4/wt2luP1avhHA0TOsxh
 WZdFT99u2VlYdHx6tYVC0zgNNM+nEOsGGpr+86sj8RRoqD/SP0gNQzDxsz/PsMjK
 jDGomPHlHl/onYG53g2tMT5uqSqrQOF3eygatWSenVDm70CR9GMwg==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt40edpny-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 19:04:02 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 701InTTg649484; Fri, 1 Jan 2027 19:04:01 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jwqabma31-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 19:04:01 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 701J408R16253558
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 1 Jan 2027 19:04:00 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id EBC2F5803F;
 Fri,  1 Jan 2027 19:03:59 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 86C7F58056;
 Fri,  1 Jan 2027 19:03:56 +0000 (GMT)
Received: from Mac.com (unknown [9.43.59.224])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri,  1 Jan 2027 19:03:56 +0000 (GMT)
From: Harsh Prateek Bora <harshpb@linux.ibm.com>
To: qemu-devel@nongnu.org
Cc: Narayana Murty N <nnmlinux@linux.ibm.com>,
 Karl Mehltretter <kmehltretter@gmail.com>,
 Gautam Menghani <gautam@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>
Subject: [PULL 04/18] hw/intc/spapr_xive: Reject TIMA accesses without a vCPU
Date: Sat,  2 Jan 2027 00:33:26 +0530
Message-ID: <20270101190322.26493-24-harshpb@linux.ibm.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20270101190322.26493-20-harshpb@linux.ibm.com>
References: <20270101190322.26493-20-harshpb@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA3NSBTYWx0ZWRfXxYyss+wRafSw
 lYdRwS5htC/N3wvnXcZBHGdjdOfK5r7AcdXpt5cGNr0DwM+0dSGPfKhO+CYV2PH5WbI+KmtZl6S
 01SpT5MIvWdmwO6gN9YLRs3fJv3YG78=
X-Proofpoint-ORIG-GUID: 42gxRsQ9xB28E7b5yLj8VUp-B0GHei8Q
X-Proofpoint-GUID: W5wGhTOk9rPJMrJYK8beRweqJIAYxIpy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA3NSBTYWx0ZWRfX9mldtxJWYjxl
 uOTFwCeiKPMkUJDMHkHsLgOcAFUWHbT8Vqd1naPyi3iCDGZplNAItTxoSaXLyiP8f1Spzsd61a9
 qO/xD/Lzwjha7JHQDQ6veCAeYg2fw8rDimv0Nu3+5llV9wDSGO+uSej8/BHZiVFqcgnFpcKXf08
 zcwsUQTirUH6hNwdKQd5sfK+KelybK/PwLGiXqqVm0BQAyoAhvINB5inOq9+M08uE7cxCUrtBta
 IyIeEeEnZwIGP/4Lb2JKFS4jvWm0C7A77+7rKEKry2qoGnG4NbWIfLpEY82ZfHbsbXJYD5VsnXe
 tal/Miqq7Kfgk+hVIhGmSg7uBaY7OQw5GoVpkBEdBzJZIhYsUs5454ysLzEIHaad/YzgUxrTbh7
 WfaAmIsqPMccem3AjKVR74Rn3lnuBvqLCfuz82+YJFaID+Ahpg3M6E6fZFBSCdOmbK0dSgqj6Pl
 B5c9j4h57Lxuz2mpd9Q==
X-Authority-Analysis: v=2.4 cv=bufZl0ai c=1 sm=1 tr=0 ts=6b37f8a2 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=YY_-XKmoFe4A:10 a=f7IdgyKtn90A:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22
 a=p0WdMEafAAAA:8 a=VnNF1IyMAAAA:8 a=pGLkceISAAAA:8 a=ZLBCZkLcIrVXsURKB8AA:9
 a=NWVoK91CQySWRX1oVYDe:22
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Narayana Murty N <nnmlinux@linux.ibm.com>

The XIVE TIMA is banked per CPU thread. Its MMIO read and write
handlers use current_cpu to obtain the corresponding thread context.

When accessed outside a CPU context, such as through qtest,
current_cpu is NULL, causing a NULL pointer dereference in
spapr_cpu_state() and crashing QEMU.

Add a MemoryRegionOps.valid.accepts callback to reject accesses
without a CPU before reaching the TIMA handlers, while leaving
normal CPU accesses unchanged.

Verified with a UBSan-enabled build using a qtest TIMA read:

  Before: NULL pointer dereference in spapr_cpu_state(), abort (134).
  After:  Read completes without UBSan errors; QEMU remains running
          until terminated by timeout (124).

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5021
Reported-by: Karl Mehltretter <kmehltretter@gmail.com>
Reviewed-by: Gautam Menghani <gautam@linux.ibm.com>
Reviewed-by: Amit Machhiwal <amachhiw@linux.ibm.com>
Tested-by: Amit Machhiwal <amachhiw@linux.ibm.com>
Tested-by: Karl Mehltretter <kmehltretter@gmail.com>
Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
Message-ID: <20261221132249.65662-2-nnmlinux@linux.ibm.com>
Signed-off-by: Harsh Prateek Bora <harshpb@linux.ibm.com>
---
 hw/intc/spapr_xive.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/hw/intc/spapr_xive.c b/hw/intc/spapr_xive.c
index c30dace4e2..2aabff2a17 100644
--- a/hw/intc/spapr_xive.c
+++ b/hw/intc/spapr_xive.c
@@ -227,6 +227,13 @@ static uint64_t spapr_xive_tm_read(void *opaque, hwaddr offset, unsigned size)
     return xive_tctx_tm_read(XIVE_PRESENTER(opaque), tctx, offset, size);
 }
 
+static bool spapr_xive_tm_accepts(void *opaque, hwaddr addr, unsigned size,
+                                  bool is_write, MemTxAttrs attrs)
+{
+    /* The TIMA is banked per thread: it requires a CPU */
+    return current_cpu != NULL;
+}
+
 const MemoryRegionOps spapr_xive_tm_ops = {
     .read = spapr_xive_tm_read,
     .write = spapr_xive_tm_write,
@@ -234,6 +241,7 @@ const MemoryRegionOps spapr_xive_tm_ops = {
     .valid = {
         .min_access_size = 1,
         .max_access_size = 8,
+        .accepts = spapr_xive_tm_accepts,
     },
     .impl = {
         .min_access_size = 1,
-- 
2.52.0


