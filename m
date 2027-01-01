Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 797B0606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 19:04:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Fw/CFO2X
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjhvd-0001Gy-90; Fri, 01 Jan 2027 14:04:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xjhvP-0000xJ-Dt
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 14:04:29 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xjhvN-0000lv-2C
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 14:04:27 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 701J0D463002216
 for <qemu-devel@nongnu.org>; Fri, 1 Jan 2027 19:04:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=sFd8gq
 hbY8DmyD/AYpf/WI1uR/8es2cKXZJlw7+zOQo=; b=Fw/CFO2Xg9Xi8f8tGjBRDo
 4g6V2PrLq/thSz5ZkfU+V+diyPgWZRUpmibj/G8KVd8M3mu2yaIJ0mutSZ8Nrn3v
 4J0oaYwx2ZYAFLCxe3Qbo6G5Jcy4Z5EyIATmwbDB71q1gYhsJ5X0WRCYgld479nZ
 Ihqbd59D2sCpWHYEeShgLNQuMXpVajrjnphhwNAMkLumdd4LUJLeENIABdDF8NRl
 lLLfkZQRywDh+0Zr/f0yTLvZJP95nfLXcWYrFhovZmVpCBu8nTe5wqXWgeyMbBzO
 eXoojR5aJ/OC5vWHdISVeOlJWdiU1NP8+NExnyCbYq/coO1gCGG0UQObmRByjNyg
 ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt58rdwhd-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 19:04:23 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 701InTNS2986320; Fri, 1 Jan 2027 19:04:22 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jw595fp6j-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 19:04:22 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 701J4Lo425756170
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 1 Jan 2027 19:04:21 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0D89B5803F;
 Fri,  1 Jan 2027 19:04:21 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B78CF58061;
 Fri,  1 Jan 2027 19:04:18 +0000 (GMT)
Received: from Mac.com (unknown [9.43.59.224])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri,  1 Jan 2027 19:04:18 +0000 (GMT)
From: Harsh Prateek Bora <harshpb@linux.ibm.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Oscar=20Alejandro=20S=C3=A1nchez=20Lucero?=
 <aleszlucero@gmail.com>, Aditya Gupta <adityag@linux.ibm.com>
Subject: [PULL 10/18] hw/pci-host/pnv_phb5: avoid re-initializing mr_regs in
 realize
Date: Sat,  2 Jan 2027 00:33:32 +0530
Message-ID: <20270101190322.26493-30-harshpb@linux.ibm.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20270101190322.26493-20-harshpb@linux.ibm.com>
References: <20270101190322.26493-20-harshpb@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA3NSBTYWx0ZWRfX8ZUYHeBe9/HV
 a/L+PLTDg4gK1+KTP3sq0eUH/WxzWixdP6R/bFZHTSXlK+MtMzq6MOpzZi25irUhcLmwdINHzva
 srcIuZ3qEM7HCAvj6ZdSinUpO4SorJYyI9YYEiHkBVKjguxVSsid03A7K+omz9yNoFNIw/hW7La
 SoFzsybJZ2j+JWKGeO19DeGXSekn4lVtjnZaSY0lDUZzC+0OJKAsThI6YPapzUrcUaHrr9VRX3h
 +doWoU/wp+KaTiGBipQJmugrK7MuQC85GNzezlcxg676HQX4rDph1cb+jUvbafvEbiyv/7/HBgV
 8YYlOVcvaz8KvLdd2oEHbDuuRQoKkgPC0gUUo0Sv763sabpWEgXHFy6zNwUCpcE6/6r5UMVf/qb
 u88IfIdwEJvkYalXv4C6iO+oq0ZssYnyUhHk0q03YW26z6TlhlYLROqjl3SY1yrknVgH9gEH5uw
 R1X1fxoJdxbPFBgeEEQ==
X-Authority-Analysis: v=2.4 cv=IuSL47/g c=1 sm=1 tr=0 ts=6b37f8b7 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=f7IdgyKtn90A:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22
 a=pGLkceISAAAA:8 a=VnNF1IyMAAAA:8 a=CJoq5gGuDj2bXfPeECAA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-GUID: 8nuB61JL94qUXgP7xCxKd9ZxnXjykHVk
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA3NSBTYWx0ZWRfX5/qlUqqIHJke
 nDx8XCb8wWbaNCz7H0MJAqyz0l7K1ZNMjAmwa9TmwTuUrf9WzLuIefdIh78jzHvHRwiAZN3MCRw
 yyj/Ro8jjWEHX8rlAg+eQcXv6HhEWhE=
X-Proofpoint-ORIG-GUID: ZglPNbS3ch6xXCMkdUpBTe2mgmahNedO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_05,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0
 spamscore=0 impostorscore=0 bulkscore=0 malwarescore=0 priorityscore=1501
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

From: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>

pnv_phb5_realize() calls pnv_phb4_realize(), which already initializes
phb->mr_regs via memory_region_init_io() with pnv_phb4_reg_ops and
registers it as a QOM child of the PHB. Re-initializing &phb->mr_regs
immediately afterward with pnv_phb5_reg_ops overwrites the MemoryRegion
struct without finalizing the first instance, leaking its QOM property
hash table and name string (852 bytes across 6 PHB instances on
powernv10) and leaving a dangling QOM child property.

Store the register MemoryRegionOps and PHB version in PnvPHB4Class so
pnv_phb4_realize() initializes phb->mr_regs once with the proper ops
and name for both PHB4 and PHB5, and drop the redundant
pnv_phb5_realize().

Fixes: ea87cc5e3cec ("hw/pci-host: Split PowerNV PHB5 code from PHB4 files")
AI-used-for: code
Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
Reviewed-by: Aditya Gupta <adityag@linux.ibm.com>
Message-ID: <20261225-pnv-phb5-mr-leak-v1-1-0d0c49a4c56d@gmail.com>
Signed-off-by: Harsh Prateek Bora <harshpb@linux.ibm.com>
---
 include/hw/pci-host/pnv_phb4.h |  3 +++
 hw/pci-host/pnv_phb4.c         |  9 ++++++---
 hw/pci-host/pnv_phb5.c         | 18 +++---------------
 3 files changed, 12 insertions(+), 18 deletions(-)

diff --git a/include/hw/pci-host/pnv_phb4.h b/include/hw/pci-host/pnv_phb4.h
index 8d5822f339..26f6ec6a9c 100644
--- a/include/hw/pci-host/pnv_phb4.h
+++ b/include/hw/pci-host/pnv_phb4.h
@@ -167,6 +167,9 @@ typedef struct PnvPHB4Class {
      *            0 => RW bit
      */
     uint64_t ro_mask[PNV_PHB4_NUM_REGS];
+
+    uint32_t version;
+    const MemoryRegionOps *reg_ops;
 } PnvPHB4Class;
 
 void pnv_phb4_pic_print_info(PnvPHB4 *phb, GString *buf);
diff --git a/hw/pci-host/pnv_phb4.c b/hw/pci-host/pnv_phb4.c
index a8d64c0e5a..ecf4d78e68 100644
--- a/hw/pci-host/pnv_phb4.c
+++ b/hw/pci-host/pnv_phb4.c
@@ -2026,6 +2026,7 @@ void pnv_phb4_realize(DeviceState *dev, Error **errp)
 {
     PnvPHB4 *phb = PNV_PHB4(dev);
     XiveSource *xsrc = &phb->xsrc;
+    PnvPHB4Class *phb4c = PNV_PHB4_GET_CLASS(phb);
     int nr_irqs;
     char name[32];
 
@@ -2033,9 +2034,9 @@ void pnv_phb4_realize(DeviceState *dev, Error **errp)
     phb->big_phb = phb->phb_id == 0 || phb->phb_id == 3;
 
     /* Controller Registers */
-    snprintf(name, sizeof(name), "phb4-%d.%d-regs", phb->chip_id,
-             phb->phb_id);
-    memory_region_init_io(&phb->mr_regs, OBJECT(phb), &pnv_phb4_reg_ops, phb,
+    snprintf(name, sizeof(name), "phb%d-%d.%d-regs", phb4c->version,
+             phb->chip_id, phb->phb_id);
+    memory_region_init_io(&phb->mr_regs, OBJECT(phb), phb4c->reg_ops, phb,
                           name, 0x2000);
 
     /* Setup XIVE Source */
@@ -2160,6 +2161,8 @@ static void pnv_phb4_class_init(ObjectClass *klass, const void *data)
     rc->phases.enter = pnv_phb4_reset;
 
     /* Initialize RO-mask of registers */
+    phb4c->version = 4;
+    phb4c->reg_ops = &pnv_phb4_reg_ops;
     pnv_phb4_ro_mask_init(phb4c);
 }
 
diff --git a/hw/pci-host/pnv_phb5.c b/hw/pci-host/pnv_phb5.c
index ec6dfbe2b2..12eda31c43 100644
--- a/hw/pci-host/pnv_phb5.c
+++ b/hw/pci-host/pnv_phb5.c
@@ -175,26 +175,14 @@ static const MemoryRegionOps pnv_phb5_reg_ops = {
     .endianness = DEVICE_BIG_ENDIAN,
 };
 
-static void pnv_phb5_realize(DeviceState *dev, Error **errp)
-{
-    PnvPHB4 *phb = PNV_PHB4(dev);
-    char name[32];
-
-    pnv_phb4_realize(dev, errp);
-
-    /* Controller Registers */
-    snprintf(name, sizeof(name), "phb5-%d.%d-regs", phb->chip_id,
-             phb->phb_id);
-    memory_region_init_io(&phb->mr_regs, OBJECT(phb), &pnv_phb5_reg_ops, phb,
-                          name, 0x2000);
-}
-
 static void pnv_phb5_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     ResettableClass *rc = RESETTABLE_CLASS(klass);
+    PnvPHB4Class *phb4c = PNV_PHB4_CLASS(klass);
 
-    dc->realize         = pnv_phb5_realize;
+    phb4c->version      = 5;
+    phb4c->reg_ops      = &pnv_phb5_reg_ops;
     dc->user_creatable  = false;
 
     rc->phases.enter = pnv_phb5_reset;
-- 
2.52.0


