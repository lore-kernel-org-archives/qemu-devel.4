Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97529606A31F
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 08:47:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=jbNge+E/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xi6NH-0002gI-EE; Mon, 28 Dec 2026 03:46:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xi6NF-0002fp-Rc; Mon, 28 Dec 2026 03:46:33 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xi6ND-00079N-UC; Mon, 28 Dec 2026 03:46:33 -0500
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BS80mbh373380; Mon, 28 Dec 2026 08:46:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=zbN5KTuRZCPSVe0hT
 dF7LkRJqBnPHUj+lcSg/GggLrA=; b=jbNge+E/smVw0n1a9z7vZSbUWNG7z9rXD
 eVrU/CKglip2QjWNl3IEX0Ykj8zZABUt+Yds5mrl5JsxUDONHCBfALq6uTp588A1
 7b5LKYyGUSvawDJaWUGcCWIEURpNXeDERy53CiEBuWs9cp2Py2GPAINyaiZPeyR2
 X3uhY+ji8a6/JACEb3y3XkiM9ZBCxwDOJFc6YfQXVm10jI4OrsY+IJx/0EkCexH7
 zSfHZO7+/I354PU8RseoSakYARWoWwuj23wy0mjWPOeEAFlLOrtquUqqq1W+KsY/
 hA7wwGCp/sDG25U4cMQlTpPBYydpKNJVCtsKy2YLckKxJHQy+syIA==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt30hp5ww-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 28 Dec 2026 08:46:29 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BS7nZDI991377; Mon, 28 Dec 2026 08:46:29 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jtqwpv0qj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 28 Dec 2026 08:46:29 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BS8kR0b59507042
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 28 Dec 2026 08:46:27 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3C2175805C;
 Mon, 28 Dec 2026 08:46:27 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 95C845805A;
 Mon, 28 Dec 2026 08:46:23 +0000 (GMT)
Received: from li-bd0dea4c-2912-11b2-a85c-e84940f94d2e.bl1-in.ibm.com (unknown
 [9.123.12.1]) by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 28 Dec 2026 08:46:23 +0000 (GMT)
From: Utkarsh Verma <uverma@linux.ibm.com>
To: qemu-devel@nongnu.org, qemu-ppc@nongnu.org
Cc: Amit Machhiwal <amachhiw@linux.ibm.com>,
 Chinmay Rath <rathc@linux.ibm.com>, Gautam Menghani <gautam@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-stable@nongnu.org,
 Utkarsh Verma <uverma@linux.ibm.com>
Subject: [PATCH v3 2/3] spapr: nested: Fix the return codes for H_GUEST_{GET,
 SET}_STATE and H_GUEST_RUN_VCPU
Date: Mon, 28 Dec 2026 14:15:47 +0530
Message-ID: <20261228084548.191523-3-uverma@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261228084548.191523-1-uverma@linux.ibm.com>
References: <20261228084548.191523-1-uverma@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzMiBTYWx0ZWRfXxbp2WRc77Der
 KVEejIXJ+H5Qp8gslbf1UW+YuYJDuiuRRZvxns+gN0Q6/v6aLAFGbKKdUMHrnhKQ5E36wHwDQRY
 AnWz6vP2zigYgEfMGz6BxGbdoVy8gHI=
X-Proofpoint-GUID: hgWsBYZ_7wrntdBD0kT7e3bpIJGOLJqr
X-Proofpoint-ORIG-GUID: DAxG-IUsN9FMmy3UWM7J3KRdUpCjiy6h
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzMiBTYWx0ZWRfX1nb0KUAjJ6KS
 ZFM5FKfDMMNntjRuwzG0+4DGO18yJm7B/J6Wr4pDZoHrlm+nTMC72lHa/F4kMgCbe8xYhUm3GO3
 KPcWDvln7zb6UHQ2DGldvA+A+iFFzvGhlhDged//R6eQ9/lfZv3Yj4xIoTWcFfcZNGUE/l8OAQW
 I9KmCViUyDO+BChKOFkif+vakPk//jsYtwkEPJSGkVCOgjx+9TSKPICkVhlFfauO1NsT4AD6t8D
 9N1SRl6dPrMnU2UuyOKyOsoC6typtnGhoEgQrWQ2ydlaBYdneRVaPzEGwyY2bKPeG3nV7xpqqb6
 jY4PVh7bAImvx3zp3lQILbDCu+dI4uC0+7EH1Mk6juRNNnvZOR3t5ywQ/Gl9eidn+TQjc2kWWxS
 fGR/riq/Cxexo7zUIJ3cqaOu+bKv4/vAYoRCYL4asfeibjU7UKXxJf03+zfFCy2UrtiiQ7Cj/fR
 wBxhBbvUTCYue3jekaw==
X-Authority-Analysis: v=2.4 cv=ScFi5fRu c=1 sm=1 tr=0 ts=6b3221e6 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=69wJf7TsAAAA:8 a=VnNF1IyMAAAA:8
 a=9Oy9oypOIq1JCmMCLB8A:9 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Instead of returning H_P3 for any kind of error in
H_GUEST_{GET,SET}_STATE and H_GUEST_RUN_VCPU hcalls, return proper error
code.
Additionally add the missing return code values: H_INVALID_ELEMENT_ID,
H_INVALID_ELEMENT_SIZE, H_INPUT_BUFFER_NOT_DEFINED, and
H_INPUT_BUFFER_TOO_SMALL (values taken from Table 180 in PAPR v10.60)

Fixes: 64c43909b297 ("spapr: nested: Introduce H_GUEST_[GET|SET]_STATE hcalls.")
Cc: qemu-stable@nongnu.org
Signed-off-by: Utkarsh Verma <uverma@linux.ibm.com>
---
 hw/ppc/spapr_nested.c         | 45 +++++++++++++++++++++++------------
 include/hw/ppc/spapr.h        |  4 ++++
 include/hw/ppc/spapr_nested.h |  1 +
 3 files changed, 35 insertions(+), 15 deletions(-)

diff --git a/hw/ppc/spapr_nested.c b/hw/ppc/spapr_nested.c
index b1e744eff8..3ce2271ad6 100644
--- a/hw/ppc/spapr_nested.c
+++ b/hw/ppc/spapr_nested.c
@@ -1112,7 +1112,12 @@ static void log_element(struct guest_state_element *element,
                   be64_to_cpu(*(uint64_t *)element->value));
 }
 
-static bool guest_state_request_check(struct guest_state_request *gsr)
+static target_ulong gsr_buf_too_small(struct guest_state_request *gsr)
+{
+    return gsr->hcall == H_GUEST_RUN_VCPU ? H_INPUT_BUFFER_TOO_SMALL : H_P5;
+}
+
+static target_ulong guest_state_request_check(struct guest_state_request *gsr)
 {
     int64_t num_elements, len = gsr->len;
     struct guest_state_buffer *gsb = gsr->gsb;
@@ -1122,7 +1127,7 @@ static bool guest_state_request_check(struct guest_state_request *gsr)
 
     /* gsb->num_elements = 0 == 32 bits long */
     if (len < (int64_t)sizeof(gsb->num_elements)) {
-        return false;
+        return gsr_buf_too_small(gsr);
     }
 
     num_elements = be32_to_cpu(gsb->num_elements);
@@ -1133,7 +1138,7 @@ static bool guest_state_request_check(struct guest_state_request *gsr)
     while (num_elements) {
 
         if (len < (int64_t)offsetof(struct guest_state_element, value)) {
-            return false;
+            return gsr_buf_too_small(gsr);
         }
         id = be16_to_cpu(element->id);
         size = be16_to_cpu(element->size);
@@ -1144,14 +1149,14 @@ static bool guest_state_request_check(struct guest_state_request *gsr)
         /* buffer size too small */
         if (len < (int64_t)(offsetof(struct guest_state_element, value) +
                             size)) {
-            return false;
+            return gsr_buf_too_small(gsr);
         }
 
         type = guest_state_element_type_find(id);
         if (!type) {
             qemu_log_mask(LOG_GUEST_ERROR, "Element ID %04x unknown\n", id);
             log_element(element, gsr);
-            return false;
+            return H_INVALID_ELEMENT_ID;
         }
 
         if (id == GSB_HV_VCPU_IGNORED_ID) {
@@ -1162,14 +1167,14 @@ static bool guest_state_request_check(struct guest_state_request *gsr)
             qemu_log_mask(LOG_GUEST_ERROR, "Size mismatch. Element ID:%04x."
                           "Size Exp:%i Got:%i\n", id, type->size, size);
             log_element(element, gsr);
-            return false;
+            return H_INVALID_ELEMENT_SIZE;
         }
 
         if ((type->flags & GUEST_STATE_ELEMENT_TYPE_FLAG_READ_ONLY) &&
             (gsr->flags & GUEST_STATE_REQUEST_SET)) {
             qemu_log_mask(LOG_GUEST_ERROR, "Trying to set a read-only Element "
                           "ID:%04x.\n", id);
-            return false;
+            return H_INVALID_ELEMENT_ID;
         }
 
         if (type->flags & GUEST_STATE_ELEMENT_TYPE_FLAG_HOST_WIDE) {
@@ -1177,14 +1182,14 @@ static bool guest_state_request_check(struct guest_state_request *gsr)
             if (!(gsr->flags & GUEST_STATE_REQUEST_HOST_WIDE)) {
                 qemu_log_mask(LOG_GUEST_ERROR, "trying to get/set a host wide "
                               "Element ID:%04x.\n", id);
-                return false;
+                return H_INVALID_ELEMENT_ID;
             }
         } else  if (type->flags & GUEST_STATE_ELEMENT_TYPE_FLAG_GUEST_WIDE) {
             /* guest wide element type */
             if (!(gsr->flags & GUEST_STATE_REQUEST_GUEST_WIDE)) {
                 qemu_log_mask(LOG_GUEST_ERROR, "trying to get/set a guest wide "
                               "Element ID:%04x.\n", id);
-                return false;
+                return H_INVALID_ELEMENT_ID;
             }
         } else {
             /* thread wide element type */
@@ -1192,14 +1197,14 @@ static bool guest_state_request_check(struct guest_state_request *gsr)
                               GUEST_STATE_REQUEST_HOST_WIDE)) {
                 qemu_log_mask(LOG_GUEST_ERROR, "trying to get/set a thread wide"
                             " Element ID:%04x.\n", id);
-                return false;
+                return H_INVALID_ELEMENT_ID;
             }
         }
 next_element:
         element = guest_state_element_next(element, &len, &num_elements);
 
     }
-    return true;
+    return H_SUCCESS;
 }
 
 static bool is_gsr_invalid(struct guest_state_request *gsr,
@@ -1470,11 +1475,13 @@ static target_ulong getset_state(SpaprMachineState *spapr,
     struct guest_state_element *element;
     struct guest_state_element_type *type;
     int64_t lenleft, num_elements;
+    target_ulong rc;
 
     lenleft = gsr->len;
 
-    if (!guest_state_request_check(gsr)) {
-        return H_P3;
+    rc = guest_state_request_check(gsr);
+    if (rc != H_SUCCESS) {
+        return rc;
     }
 
     num_elements = be32_to_cpu(gsr->gsb->num_elements);
@@ -1526,12 +1533,16 @@ static target_ulong map_and_getset_state(PowerPCCPU *cpu,
     gsr->gsb = address_space_map(CPU(cpu)->as, gsr->buf, (uint64_t *)&len,
                                  is_write, MEMTXATTRS_UNSPECIFIED);
     if (!gsr->gsb) {
-        rc = H_P3;
+        if (gsr->hcall == H_GUEST_RUN_VCPU) {
+            rc = H_INPUT_BUFFER_NOT_DEFINED;
+        } else {
+            rc = H_P4;
+        }
         goto out1;
     }
 
     if (len != gsr->len) {
-        rc = H_P3;
+        rc = gsr_buf_too_small(gsr);
         goto out1;
     }
 
@@ -1569,11 +1580,13 @@ static target_ulong h_guest_getset_state(PowerPCCPU *cpu,
     }
 
     if (set) {
+        gsr.hcall = H_GUEST_SET_STATE;
         if (flags & ~H_GUEST_SET_STATE_FLAGS_MASK) {
             return H_PARAMETER;
         }
         gsr.flags |= GUEST_STATE_REQUEST_SET;
     } else {
+        gsr.hcall = H_GUEST_GET_STATE;
         /*
          * No reserved fields to be set in flags nor both
          * GUEST/HOST wide bits
@@ -1744,6 +1757,7 @@ static void exit_process_output_buffer(SpaprMachineState *spapr,
     gsr.gsb = gsb;
     gsr.len = VCPU_OUT_BUF_MIN_SZ;
     gsr.flags = 0; /* get + never guest wide */
+    gsr.hcall = H_GUEST_RUN_VCPU;
     getset_state(spapr, guest, vcpuid, &gsr);
 
     address_space_unmap(CPU(cpu)->as, gsb, len, true, len);
@@ -1884,6 +1898,7 @@ static target_ulong h_guest_run_vcpu(PowerPCCPU *cpu,
     gsr.buf = vcpu->runbufin.addr;
     gsr.len = vcpu->runbufin.size;
     gsr.flags = GUEST_STATE_REQUEST_SET; /* Thread wide + writing */
+    gsr.hcall = H_GUEST_RUN_VCPU;
     rc = map_and_getset_state(cpu, spapr,  guest, vcpuid, &gsr);
     if (rc == H_SUCCESS) {
         nested_papr_run_vcpu(cpu, lpid, vcpu);
diff --git a/include/hw/ppc/spapr.h b/include/hw/ppc/spapr.h
index 98a9099b8a..f35716311a 100644
--- a/include/hw/ppc/spapr.h
+++ b/include/hw/ppc/spapr.h
@@ -359,7 +359,11 @@ struct SpaprMachineState {
 #define H_OVERLAP         -68
 #define H_STATE           -75
 #define H_IN_USE          -77
+#define H_INVALID_ELEMENT_ID               -79
+#define H_INVALID_ELEMENT_SIZE             -80
 #define H_INVALID_ELEMENT_VALUE            -81
+#define H_INPUT_BUFFER_NOT_DEFINED         -82
+#define H_INPUT_BUFFER_TOO_SMALL           -83
 #define H_UNSUPPORTED_FLAG -256
 #define H_MULTI_THREADS_ACTIVE -9005
 
diff --git a/include/hw/ppc/spapr_nested.h b/include/hw/ppc/spapr_nested.h
index f7be0d5a95..91edaf5c92 100644
--- a/include/hw/ppc/spapr_nested.h
+++ b/include/hw/ppc/spapr_nested.h
@@ -400,6 +400,7 @@ struct guest_state_request {
     int64_t buf;
     int64_t len;
     uint16_t flags;
+    uint64_t hcall;
 };
 
 /*
-- 
2.55.0


