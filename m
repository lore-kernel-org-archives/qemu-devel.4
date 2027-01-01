Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8760606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 19:05:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=kOliO3DN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjhvM-0000pV-T5; Fri, 01 Jan 2027 14:04:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xjhv8-0000iD-E1
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 14:04:14 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xjhv6-0006e5-Lx
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 14:04:10 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 701J0GLQ380213
 for <qemu-devel@nongnu.org>; Fri, 1 Jan 2027 19:04:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=Y80kM9eI3jDXhRsLh
 Oa7wX+X7b+4qfy9eWxaBYQp1HA=; b=kOliO3DNwi/W+pT+yqBMIywHKhZIY4nYM
 PKRUvTN1v7zImIthcHoLedUfYyFdlLmitU51RH50YpI4SMFHAhHaWtigvIXyPfLP
 xk2Ou8fER9KwzMyHLLVuMxq4Kw2fvLxOrkt9q0lXGK+765WERYLzZrIm4r5OszEs
 YI9x+BXxzlQJ0AbYrmuxtel7LJSEfBcy3c3BkAgwjfDXG39o7hZgLPfhxaXyADFa
 WUloVXqdw0a85K93c7eykcqWWLYkAUpZbA1mXE4O2eHMsKrjPQYAqa7EJLU51vIV
 u7sEeuhBe2b2hBnhd616ZkWopAThnQlf4MXWGr457zJOFp3QYeIQg==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt5a4p1bv-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 01 Jan 2027 19:04:06 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 701InRtF2625833
 for <qemu-devel@nongnu.org>; Fri, 1 Jan 2027 19:04:06 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jvpqut223-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 01 Jan 2027 19:04:06 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 701J44lJ30278290
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 1 Jan 2027 19:04:05 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 35AF45803F;
 Fri,  1 Jan 2027 19:04:04 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id F09ED5805A;
 Fri,  1 Jan 2027 19:04:00 +0000 (GMT)
Received: from Mac.com (unknown [9.43.59.224])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri,  1 Jan 2027 19:04:00 +0000 (GMT)
From: Harsh Prateek Bora <harshpb@linux.ibm.com>
To: qemu-devel@nongnu.org
Cc: Amit Machhiwal <amachhiw@linux.ibm.com>,
 Narayana Murty N <nnmlinux@linux.ibm.com>,
 Gautam Menghani <gautam@linux.ibm.com>
Subject: [PULL 05/18] hw/intc/pnv_xive: Reject TIMA accesses without a vCPU
Date: Sat,  2 Jan 2027 00:33:27 +0530
Message-ID: <20270101190322.26493-25-harshpb@linux.ibm.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20270101190322.26493-20-harshpb@linux.ibm.com>
References: <20270101190322.26493-20-harshpb@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA3NSBTYWx0ZWRfX+4Y6UTw9TzWo
 BEYaDMou0quKuc3zavFh9HIQLw08rS13MmnOu9biaZnZ/OexubYnwUEN53OIGC8FvTF/GdpIuJu
 l6NW0XZv4VsM64A5/1B1qJxrt2ev0Y4PeQ1hZyWHTN6KZgGokYRtV9PoDDbZSFHHVpDedSdrUKC
 TipfV/8MH2c5zrSeelBSmHyIPKxeKlpWZZyNy28/xMTJ+ELmjjLDaiz9E+MXpz4hYzLRM5fG3je
 XASSeLnxktrixa0xT/QrQS3mmOw2lLiY4M7prt4V41mHKwkXuASCWKaXhJ7BhAVtGRWqYs2QQ+P
 bDhMpts6GVuWUXA4o05lqGRZo/h50i2XXiqjPDXfogyMSTRmTjlfSZEoQjFLmvFAI/D772EKUYD
 xs66HCI+DO941N9vhzwtwm7fNKnoNv8H7LRpClBP26M3LOR6H9uMTpg7FD22hzBNTAwEae2/ByR
 LHHaU2BiAtbMRJlZlog==
X-Proofpoint-GUID: 6aPMN9NgrddyQlD_BY3wiPa9OwgG0wPe
X-Authority-Analysis: v=2.4 cv=epNKXYpX c=1 sm=1 tr=0 ts=6b37f8a7 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=YY_-XKmoFe4A:10 a=f7IdgyKtn90A:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22
 a=VnNF1IyMAAAA:8 a=akfR-8E74F9ajcu3ntsA:9 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-ORIG-GUID: 6aPMN9NgrddyQlD_BY3wiPa9OwgG0wPe
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA3NSBTYWx0ZWRfX8tJZUvILJ19g
 9NSeaT9yy9tQQaOT9mqL2DT9WJ61eEL2lAOT7E3ATQqT15xbrpYKrUR9RNtLoAN5TrYP4X1/sN1
 iD7rIYEPq9PHmnn43yf3uUwP159n9mI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_05,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 phishscore=0 suspectscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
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

The PowerNV XIVE and XIVE2 TIMA MMIO handlers use current_cpu to find
the thread context, as the spapr XIVE TIMA does. Once CQ_TM_BAR is
programmed through XSCOM, the TIMA is mapped into system memory and a
TIMA access made outside a vCPU context, such as through qtest, hits a
NULL current_cpu in ppc_cpu_pir() and crashes QEMU.

Add a MemoryRegionOps.valid.accepts callback to pnv_xive_tm_ops and
pnv_xive2_tm_ops to reject accesses without a vCPU before they reach the
TIMA handlers, while leaving normal vCPU accesses unchanged.

Reproducer:

  writeq 0x000603fc10084048 0xc006030203180000
  read 0x0006030203180000 0x4

run with "-machine powernv -accel tcg -nodefaults -display none -qtest
stdio".

  Before: ../hw/ppc/ppc.c:1538:18: runtime error: member access within
          null pointer of type 'struct PowerPCCPU', core dumped.
  After:  The read is rejected and QEMU exits cleanly.

Signed-off-by: Amit Machhiwal <amachhiw@linux.ibm.com>
Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
Reviewed-by: Gautam Menghani <gautam@linux.ibm.com>
Message-ID: <20261221132249.65662-3-nnmlinux@linux.ibm.com>
Signed-off-by: Harsh Prateek Bora <harshpb@linux.ibm.com>
---
 hw/intc/pnv_xive.c  | 7 +++++++
 hw/intc/pnv_xive2.c | 7 +++++++
 2 files changed, 14 insertions(+)

diff --git a/hw/intc/pnv_xive.c b/hw/intc/pnv_xive.c
index 13ac2c6ccb..ba1375c323 100644
--- a/hw/intc/pnv_xive.c
+++ b/hw/intc/pnv_xive.c
@@ -1646,6 +1646,12 @@ static uint64_t pnv_xive_tm_read(void *opaque, hwaddr offset, unsigned size)
     return xive_tctx_tm_read(XIVE_PRESENTER(xive), tctx, offset, size);
 }
 
+static bool pnv_xive_tm_accepts(void *opaque, hwaddr addr, unsigned size,
+                                bool is_write, MemTxAttrs attrs)
+{
+    return current_cpu != NULL;
+}
+
 const MemoryRegionOps pnv_xive_tm_ops = {
     .read = pnv_xive_tm_read,
     .write = pnv_xive_tm_write,
@@ -1653,6 +1659,7 @@ const MemoryRegionOps pnv_xive_tm_ops = {
     .valid = {
         .min_access_size = 1,
         .max_access_size = 8,
+        .accepts = pnv_xive_tm_accepts,
     },
     .impl = {
         .min_access_size = 1,
diff --git a/hw/intc/pnv_xive2.c b/hw/intc/pnv_xive2.c
index ae424d01c4..62e561850f 100644
--- a/hw/intc/pnv_xive2.c
+++ b/hw/intc/pnv_xive2.c
@@ -2256,6 +2256,12 @@ static uint64_t pnv_xive2_tm_read(void *opaque, hwaddr offset, unsigned size)
     return xive_tctx_tm_read(xptr, tctx, offset, size);
 }
 
+static bool pnv_xive2_tm_accepts(void *opaque, hwaddr addr, unsigned size,
+                                 bool is_write, MemTxAttrs attrs)
+{
+    return current_cpu != NULL;
+}
+
 static const MemoryRegionOps pnv_xive2_tm_ops = {
     .read = pnv_xive2_tm_read,
     .write = pnv_xive2_tm_write,
@@ -2263,6 +2269,7 @@ static const MemoryRegionOps pnv_xive2_tm_ops = {
     .valid = {
         .min_access_size = 1,
         .max_access_size = 8,
+        .accepts = pnv_xive2_tm_accepts,
     },
     .impl = {
         .min_access_size = 1,
-- 
2.52.0


