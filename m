Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4F30606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 19:05:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=SOqz+Emr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjhve-0001Ma-5x; Fri, 01 Jan 2027 14:04:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xjhvT-00012H-23; Fri, 01 Jan 2027 14:04:35 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xjhvQ-0001A3-Fa; Fri, 01 Jan 2027 14:04:30 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 701J0VC7537140; Fri, 1 Jan 2027 19:04:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=z4xK8P4Ssui6+CcI6
 RpkZkAv7I3a/WGnE/lYouux4LE=; b=SOqz+EmrJtkhFmkHLRgzb4aXWJK8bs6WG
 IQdIP0NQt9SpqNy6QSDISGtfCB7p9tBYJ9p+eBBbv9CaE0TfgevnRiSBv4jNewWw
 GiWpzOtgFoGrFGkqi+I4cZPqG+DqensVxvJoq/NMlPJpv+dX/O8RBTFA9xsrk/aF
 gsAqfcZyk0EflmGgzgAIu53nj0ZRNhtjlY2C4Was0qlyVYNtSYvaNGDVn52x76jV
 Z5yEtbfM4E0F7VQj20FTqeEMGzrUYV50bus3JeCo0FB2KUfBVCxh90liF8gHeXjx
 ragFLuzw6LO3eKtzOvlFZLijwsf8eXR2CkwB/tqqjXvkYdDTODMPg==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt53461j1-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 19:04:26 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 701InRtL2625833; Fri, 1 Jan 2027 19:04:25 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jvpqut234-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 19:04:25 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 701J4OKj22217382
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 1 Jan 2027 19:04:25 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E0B8B5805A;
 Fri,  1 Jan 2027 19:04:24 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 12CBD5803F;
 Fri,  1 Jan 2027 19:04:22 +0000 (GMT)
Received: from Mac.com (unknown [9.43.59.224])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri,  1 Jan 2027 19:04:21 +0000 (GMT)
From: Harsh Prateek Bora <harshpb@linux.ibm.com>
To: qemu-devel@nongnu.org
Cc: Utkarsh Verma <uverma@linux.ibm.com>, qemu-stable@nongnu.org,
 Amit Machhiwal <amachhiw@linux.ibm.com>
Subject: [PULL 11/18] spapr: nested: Check guest state buffer len in
 H_GUEST_{GET, SET}_STATE
Date: Sat,  2 Jan 2027 00:33:33 +0530
Message-ID: <20270101190322.26493-31-harshpb@linux.ibm.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20270101190322.26493-20-harshpb@linux.ibm.com>
References: <20270101190322.26493-20-harshpb@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA3NSBTYWx0ZWRfXyFZCaMwZD8Xk
 cPCulPmKLIgfkmrwsmund97FA6BlqR8wtOD/flwgEsemJT8j3MS70Djzax7blbo/33cXkNAdHIZ
 puyH83+RzGQ86jW76tUdMXXjMe6eyP9xXPeIZNQ2FpInjv5xgGPmD9kxuhm5n/ypE4KZQkVPtIa
 qZCuVCixGxAEJe77rEnEf0OfBwSqKdZmWceviPNvhn/ZG7mZa7wvKyH/Mb34pKcMoJxM0a4F4zh
 uRUXrhr+aWBKzmdvjqyQlOTUcK6tuHhAFalvezLazNFEUw6fArKWOC4W3+hprFH9Re9kUgue+UQ
 PCmPl807e6dBBFkP9ZNvxr3Tdub+6gsnfVed3LJ0hQDxv/D6cvs0S5Mn+zQIloAh8lKHjYEQ3Tj
 HtJlUzPZ6Fj+L3+TiP1HRm/TQRDE92yG6TQk24CT+BCHL9UkOIVadveDitDBzzxTb+ATWS1/30C
 QF6BGPGhXDvCKubGV3A==
X-Authority-Analysis: v=2.4 cv=cLF1IVeN c=1 sm=1 tr=0 ts=6b37f8ba cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=YY_-XKmoFe4A:10 a=f7IdgyKtn90A:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22
 a=p0WdMEafAAAA:8 a=VnNF1IyMAAAA:8 a=69wJf7TsAAAA:8 a=lUXx86yJ8zXestf8w9oA:9
 a=Fg1AiH1G6rFz08G2ETeA:22 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-GUID: InyO2ZS1D5CNvpRiOn7tQfNd4z6y7rJ4
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA3NSBTYWx0ZWRfX8TjPqaUaa3n1
 k+3VF+YCM2ovvfH9D/WxqmO+v6AZvKxOpV/4AE1vTe5f1o/KDSMxS6An7fqRGKPClr/in0WS5bo
 OOqs4SCkKYxj614EONsP0iRjCbFQM98=
X-Proofpoint-ORIG-GUID: InyO2ZS1D5CNvpRiOn7tQfNd4z6y7rJ4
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Utkarsh Verma <uverma@linux.ibm.com>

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
Message-ID: <20261228084548.191523-2-uverma@linux.ibm.com>
Signed-off-by: Harsh Prateek Bora <harshpb@linux.ibm.com>
---
 hw/ppc/spapr_nested.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/hw/ppc/spapr_nested.c b/hw/ppc/spapr_nested.c
index 60688d703d..feecb7d477 100644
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
2.52.0


