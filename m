Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF7B606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 19:06:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UhXJzxpy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjhvr-0001UE-Lf; Fri, 01 Jan 2027 14:04:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xjhvZ-00019A-6A; Fri, 01 Jan 2027 14:04:39 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xjhvW-000264-Vh; Fri, 01 Jan 2027 14:04:36 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 701J0EUP536734; Fri, 1 Jan 2027 19:04:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=dNKwRhN38087va4aj
 //Js45yxyyi0spYof8pQr367SY=; b=UhXJzxpyQeJhuXBVsSKJ4nRv0hWqrD9u4
 SFdUTW3mkH/Ahzmf7S+0pmYZnAwAB58Phxn2XI0Jeij7s5JbHjGvhYsek8qnopUS
 KvpPLusLjt3Y8/BD+dvmXGhqXFfTQzsJkgJpOj/aF01uhy6FSf/bUzMGh6E4mZeG
 GVU7QOhdWbGJNeHYv29m6Kr3Gy5jRSGwpHyXbIQHfoXRIFPeKC2Yph7MeSAkMJjJ
 P2jM/U1C1lWp3W39oG/aQt2huXLsIlROW4X+4lBg0Ax5BMAqfvi+IW+bU5h+ewKx
 cggYi2LJxGE/BmupbXnSBo/ltwFMGSYMf4P78Nw6E8HSNkpLnN36Q==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt53461j6-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 19:04:33 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 701InGN83680028; Fri, 1 Jan 2027 19:04:32 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jx7g9sn57-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 19:04:32 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 701J4UEv31064746
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 1 Jan 2027 19:04:31 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3611358063;
 Fri,  1 Jan 2027 19:04:30 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id ED5D75803F;
 Fri,  1 Jan 2027 19:04:25 +0000 (GMT)
Received: from Mac.com (unknown [9.43.59.224])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri,  1 Jan 2027 19:04:25 +0000 (GMT)
From: Harsh Prateek Bora <harshpb@linux.ibm.com>
To: qemu-devel@nongnu.org
Cc: Utkarsh Verma <uverma@linux.ibm.com>, qemu-stable@nongnu.org,
 Chinmay Rath <rathc@linux.ibm.com>, Amit Machhiwal <amachhiw@linux.ibm.com>
Subject: [PULL 12/18] spapr: nested: Fix the return codes for H_GUEST_{GET,
 SET}_STATE and H_GUEST_RUN_VCPU
Date: Sat,  2 Jan 2027 00:33:34 +0530
Message-ID: <20270101190322.26493-32-harshpb@linux.ibm.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20270101190322.26493-20-harshpb@linux.ibm.com>
References: <20270101190322.26493-20-harshpb@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA3NSBTYWx0ZWRfX7EKCZqgwke0L
 /m0qoWuF9FNTS0pCF3NYDSlVa3mgs4PHjxirDO02eN8R+3U4ZmL1fvz07gUQKIxR8RD1m9tk8PY
 e59pyu942sLhoMEib4t6DxHeZBzK9uJZXCmwU5Vj5KwWn9y7zj8Jg987mMxq9MckFbbGR5JXzNd
 CUi61R3OYcg0bl/N8IBmYkTeDcH4dlIYaDUMfqhXi2lALy23CtkMBOdjDJDmO1fcrfGUeHGSsaa
 UtMZeOqeN8KEeFLsTfqANj7UlPU//rGDtian2ojF8OOj0Pg1P6x77w0uaPhOg+ouHMKXhcXNzAy
 j0ooxfYQBelC3QQ80x1TelD+BkcMa13Y66tbl5LmuCjVvKe1nRgJ25P+Z39Ck5jaAzODPfXKxck
 RRdeJWDKtc6kvjfrhgg4taH5FHDClZS/daLK222AcdymFO8+wIlBKlSTfPwnH2/o1Dm+4QFGGZ1
 OE7qUOtJo8urFkRyY5A==
X-Authority-Analysis: v=2.4 cv=cLF1IVeN c=1 sm=1 tr=0 ts=6b37f8c1 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=YY_-XKmoFe4A:10 a=f7IdgyKtn90A:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22
 a=VnNF1IyMAAAA:8 a=69wJf7TsAAAA:8 a=9Oy9oypOIq1JCmMCLB8A:9
 a=Fg1AiH1G6rFz08G2ETeA:22 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-GUID: bBXTcjO_645Te7TfFYvO3b2nB2bpjQBz
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA3NSBTYWx0ZWRfX8ab/KctYFQEv
 Exu4UhMovqaQu9u9WLqXbr3HjYEaJEed5UXsv6068hsEA1QTUHH55hrNSjtLgCZ4EseOOiLpTmv
 W4vt02bcHWZcMDshQD7ojiLBpp7qnYQ=
X-Proofpoint-ORIG-GUID: bBXTcjO_645Te7TfFYvO3b2nB2bpjQBz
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

From: Utkarsh Verma <uverma@linux.ibm.com>

Instead of returning H_P3 for any kind of error in
H_GUEST_{GET,SET}_STATE and H_GUEST_RUN_VCPU hcalls, return proper error
code.
Additionally add the missing return code values: H_INVALID_ELEMENT_ID,
H_INVALID_ELEMENT_SIZE, H_INPUT_BUFFER_NOT_DEFINED, and
H_INPUT_BUFFER_TOO_SMALL (values taken from Table 180 in PAPR v10.60)

Fixes: 64c43909b297 ("spapr: nested: Introduce H_GUEST_[GET|SET]_STATE hcalls.")
Cc: qemu-stable@nongnu.org
Signed-off-by: Utkarsh Verma <uverma@linux.ibm.com>
Reviewed-by: Chinmay Rath <rathc@linux.ibm.com>
Reviewed-by: Amit Machhiwal <amachhiw@linux.ibm.com>
Message-ID: <20261228084548.191523-3-uverma@linux.ibm.com>
Signed-off-by: Harsh Prateek Bora <harshpb@linux.ibm.com>
---
 include/hw/ppc/spapr.h        |  4 ++++
 include/hw/ppc/spapr_nested.h |  1 +
 hw/ppc/spapr_nested.c         | 45 +++++++++++++++++++++++------------
 3 files changed, 35 insertions(+), 15 deletions(-)

diff --git a/include/hw/ppc/spapr.h b/include/hw/ppc/spapr.h
index 175aa8320c..1af0ee42d8 100644
--- a/include/hw/ppc/spapr.h
+++ b/include/hw/ppc/spapr.h
@@ -357,7 +357,11 @@ struct SpaprMachineState {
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
diff --git a/hw/ppc/spapr_nested.c b/hw/ppc/spapr_nested.c
index feecb7d477..3f25021ee1 100644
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
-- 
2.52.0


