Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40A1F606A31F
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 08:47:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=F1ZaRP20
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xi6ND-0002ec-1M; Mon, 28 Dec 2026 03:46:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xi6NB-0002eI-1c; Mon, 28 Dec 2026 03:46:29 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xi6N9-0006MZ-7H; Mon, 28 Dec 2026 03:46:28 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BS80GRt3249180; Mon, 28 Dec 2026 08:46:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=J89sIAgPQSj41aGQp
 +SR3KqLtFayDkZnkYJkIEcGDy4=; b=F1ZaRP20ZRY3v4740WWwUVBafJuGuhokT
 FMsMiE90de/1xeGMjvm2Rm+tEpyUpsuvIdOwYZceHgAARsxhCSfWloJGiyw/3kTR
 KsrIMqQlcz4cToxPOvyst0GfrgaOXoLV3rCXalePgIB3zbpueBLH5xrUeUDUVwiy
 e+KVOSEh0pfI38at6epSSyU+FESElU0FHy1KtBxgbCCbn1owEjT054sw0IoK9IiA
 FY733lqF79tu/p6FPhVh5NqmRD0Nogv34DW9ZfTCMEIbg5zxtC7YijlrldCrXykU
 RuTBk6NcUpPNrJ/rX6XcSIKI+8m/fwGZlEsaes5QZJQDCx2wVD28g==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt40dx0sy-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 28 Dec 2026 08:46:24 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BS7nf1m400333; Mon, 28 Dec 2026 08:46:24 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jtr9w3ya4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 28 Dec 2026 08:46:24 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BS8kNcF54067594
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 28 Dec 2026 08:46:23 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 002AC5805D;
 Mon, 28 Dec 2026 08:46:22 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0CF855805A;
 Mon, 28 Dec 2026 08:46:19 +0000 (GMT)
Received: from li-bd0dea4c-2912-11b2-a85c-e84940f94d2e.bl1-in.ibm.com (unknown
 [9.123.12.1]) by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 28 Dec 2026 08:46:18 +0000 (GMT)
From: Utkarsh Verma <uverma@linux.ibm.com>
To: qemu-devel@nongnu.org, qemu-ppc@nongnu.org
Cc: Amit Machhiwal <amachhiw@linux.ibm.com>,
 Chinmay Rath <rathc@linux.ibm.com>, Gautam Menghani <gautam@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-stable@nongnu.org,
 Utkarsh Verma <uverma@linux.ibm.com>
Subject: [PATCH v3 1/3] spapr: nested: Check guest state buffer len in
 H_GUEST_{GET, SET}_STATE
Date: Mon, 28 Dec 2026 14:15:46 +0530
Message-ID: <20261228084548.191523-2-uverma@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261228084548.191523-1-uverma@linux.ibm.com>
References: <20261228084548.191523-1-uverma@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzMiBTYWx0ZWRfX3qQnQbnKmvp6
 2SRR+Sm9GKo0bOToshbf6uig9Go3n09NAMHZRxBK1ZbjG0oulYm9pnf7/VABkpSMx6CM2O0pudw
 SiyNvu0X+16JOR6zlXypXtKC6iYat9g=
X-Proofpoint-ORIG-GUID: QjMHhGBpbMe-jIWzK_0-LJZzOaiCS6U5
X-Proofpoint-GUID: ES2wvcC_8d6PiX-4wSh_qjF3LaVB1dr-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzMiBTYWx0ZWRfX1I+5Jmf9zldq
 3cURXlIxqGaQSHvCCbDK1KKwwBKZaeUS4E/Rv5gCCru0eYNitRUqUsHKn1l3WNyY/0zdt8Hvdq0
 JK3ty0yxYVZJ/32ylGpboKKiFq4OOz9Sol/CsMok911kQn1kXSzWrlWv2FAbRojpY4ZwNoCPfoL
 zBJoLYVQdkqm3G8GeUNr48g4A55h+dyIfehe9UFZvqr35NhhaIF0MCcgZvq+fCdMqXlOXzrDKmL
 FNAT56HycHMr0xsghPIETB2GTrhYcL7dvjVvBqJuvhI2a5GzQ56+q6+7UK069If4ckln7bskXy+
 CvL5AzJ6roqNVUt1zqovGTYFnFMSYmRGsfiAwpG/MHY9jRqiq10AwIOF+0Hmq/CxxP8QyGSxnVo
 Mf97kW/BjXkWH44s4gsPphDiVZ3Blh4vQhyXQ8RQyrsgUK3/n4h2Rvfcn924l4xV8W9Cjl1Xq9p
 q3bTWDJOc8Qg9MqUcjw==
X-Authority-Analysis: v=2.4 cv=bufZl0ai c=1 sm=1 tr=0 ts=6b3221e1 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=p0WdMEafAAAA:8 a=69wJf7TsAAAA:8 a=VnNF1IyMAAAA:8
 a=lUXx86yJ8zXestf8w9oA:9 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 adultscore=0
 bulkscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280032
Received-SPF: pass client-ip=148.163.158.5; envelope-from=uverma@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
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
X-Spam-Status: No, score=-21.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add validations to check for guest state buffer length before accessing
the element header (id, size) and value fields to avoid out of bound
memory reads.

Replace the below assertions to avoid the abrupt qemu exit when the
guest passes buflen < 4 or buflen > 1 MiB (guest triggerable).
- assert(len >= 4) with a condition returning false
- assert(buflen <= GSB_MAX_BUF_SIZE) with a condition returning H_P5
  (parameter 5 buflen is invalid)

Add a similar validation in the log_element() function.

Fixes: 64c43909b297 ("spapr: nested: Introduce H_GUEST_[GET|SET]_STATE hcalls.")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4741
Cc: qemu-stable@nongnu.org
Reviewed-by: Amit Machhiwal <amachhiw@linux.ibm.com>
Signed-off-by: Utkarsh Verma <uverma@linux.ibm.com>
---
 hw/ppc/spapr_nested.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/hw/ppc/spapr_nested.c b/hw/ppc/spapr_nested.c
index 10cf634da1..b1e744eff8 100644
--- a/hw/ppc/spapr_nested.c
+++ b/hw/ppc/spapr_nested.c
@@ -1104,7 +1104,11 @@ static void log_element(struct guest_state_element *element,
     qemu_log_mask(LOG_GUEST_ERROR, "h_guest_%s_state id:0x%04x size:0x%04x",
                   gsr->flags & GUEST_STATE_REQUEST_SET ? "set" : "get",
                   be16_to_cpu(element->id), be16_to_cpu(element->size));
-    qemu_log_mask(LOG_GUEST_ERROR, "buf:0x%016"PRIx64" ...\n",
+    if (be16_to_cpu(element->size) < 8) {
+        qemu_log_mask(LOG_GUEST_ERROR, "\n");
+        return;
+    }
+    qemu_log_mask(LOG_GUEST_ERROR, " buf:0x%016"PRIx64" ...\n",
                   be64_to_cpu(*(uint64_t *)element->value));
 }
 
@@ -1117,7 +1121,9 @@ static bool guest_state_request_check(struct guest_state_request *gsr)
     uint16_t id, size;
 
     /* gsb->num_elements = 0 == 32 bits long */
-    assert(len >= 4);
+    if (len < (int64_t)sizeof(gsb->num_elements)) {
+        return false;
+    }
 
     num_elements = be32_to_cpu(gsb->num_elements);
     element = gsb->elements;
@@ -1126,6 +1132,9 @@ static bool guest_state_request_check(struct guest_state_request *gsr)
     /* Walk the buffer to validate the length */
     while (num_elements) {
 
+        if (len < (int64_t)offsetof(struct guest_state_element, value)) {
+            return false;
+        }
         id = be16_to_cpu(element->id);
         size = be16_to_cpu(element->size);
 
@@ -1133,7 +1142,8 @@ static bool guest_state_request_check(struct guest_state_request *gsr)
             log_element(element, gsr);
         }
         /* buffer size too small */
-        if (len < 0) {
+        if (len < (int64_t)(offsetof(struct guest_state_element, value) +
+                            size)) {
             return false;
         }
 
@@ -1546,7 +1556,9 @@ static target_ulong h_guest_getset_state(PowerPCCPU *cpu,
     SpaprMachineStateNestedGuest *guest = NULL;
 
     gsr.buf = buf;
-    assert(buflen <= GSB_MAX_BUF_SIZE);
+    if (buflen > GSB_MAX_BUF_SIZE) {
+        return H_P5;
+    }
     gsr.len = buflen;
     gsr.flags = 0;
 
-- 
2.55.0


