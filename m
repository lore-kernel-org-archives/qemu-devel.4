Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2B14606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 19:05:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Npj8wy7p
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjhvb-0001B1-G6; Fri, 01 Jan 2027 14:04:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xjhvE-0000jA-GT
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 14:04:17 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xjhv9-00078Q-HO
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 14:04:15 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 701J0KVt3002380; Fri, 1 Jan 2027 19:04:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=n5qddPluX3OOqK7aO
 nRJuZNJwXK8Fchp/5CpD3wIGKo=; b=Npj8wy7p8/hL8dRt0573E5eyvSYOjN8E1
 gmeNHxHFZQNlPld5r4MVD0o2ATgvxi/cPwWVum2q2A0cJdKz/RxG/pSm9uvCP/mj
 4NskyWEZBUYSePfF20MNFT81rWMmEembntz50YU5dsgtjKrLvhnF5ZY+dyvv/afJ
 83nEQ9VmXWxwNwMvAdsQUTNz5TtLjPYO4oDWwWVTTWyrL0TZ+0zEPadof08vBBV9
 C8Xa/sBBzdSHc2x57y46x+8buLdzHRHOpGICPQf3JLN1oZERG/Jogz7QRFKGBjsp
 rcIEuCmsXYPCIPXlRdpYJ97whLhK84EuGenJr1AXwO78C5ePePVEQ==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt58rdwgg-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 19:04:09 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 701InN421047025; Fri, 1 Jan 2027 19:04:09 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jx4yra2ac-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 19:04:09 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 701J47SG29229718
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 1 Jan 2027 19:04:07 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C7F2E58060;
 Fri,  1 Jan 2027 19:04:07 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3920A58056;
 Fri,  1 Jan 2027 19:04:05 +0000 (GMT)
Received: from Mac.com (unknown [9.43.59.224])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri,  1 Jan 2027 19:04:04 +0000 (GMT)
From: Harsh Prateek Bora <harshpb@linux.ibm.com>
To: qemu-devel@nongnu.org
Cc: Thomas Huth <thuth@redhat.com>, Gautam Menghani <gautam@linux.ibm.com>
Subject: [PULL 06/18] hw/ppc/spapr: Remove obsolete code for the pseries-5.0
 machine
Date: Sat,  2 Jan 2027 00:33:28 +0530
Message-ID: <20270101190322.26493-26-harshpb@linux.ibm.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20270101190322.26493-20-harshpb@linux.ibm.com>
References: <20270101190322.26493-20-harshpb@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA3NSBTYWx0ZWRfXzHGdzNsI+Vl/
 xNX0e1tAJrgf+hscga2F51ANMw/i4FYn4Sv+vqHmJiKGJ0msDALLmkS/P0/EUDL2DNbyhz4ImFn
 ELIRVbYKGvrNe6tj46do/Hr/OxqzPmsDVNqM/NhvMb01lHktxyCAsasn/PBdvY7KcR+m39W2pYy
 aPz5O+5/e6jPQNBiTte+3drU5bR0bwXl/4usWFsNEdro8KLuilLUKEDeG2nDniEWdtHyWYaJ+lw
 AerSn49UmmcoFsOL/mUOgYJ+htrKcy5vQDR3eXpAoJiiP0fBB4y1zWmgtpOT86RKZ0WAzZeGpYQ
 M2txxtAWxcqA3Yj9i+nHS6w2NsxsMYHfG3m+vs11fCjGIqPh6HxP6nHmP3Jy2dHiOKx7rBN5NL+
 TWXZtEOTFYlfJGfYmpgrI3xbsSBgMzRZCgi+CoUPy0RgNhyj+Qr+Jgb0p3Ys6dX/tDMlclkEghN
 uGnMODBFwDWznGzd60w==
X-Authority-Analysis: v=2.4 cv=IuSL47/g c=1 sm=1 tr=0 ts=6b37f8aa cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=YY_-XKmoFe4A:10 a=f7IdgyKtn90A:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22
 a=20KFwNOVAAAA:8 a=VnNF1IyMAAAA:8 a=y2WpOTuRCA8eRsAoX8sA:9
 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-GUID: a26mEv4qKyQw3l03CKasohBfcbR1NbhE
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA3NSBTYWx0ZWRfX1OBsmtlGX1vZ
 LMLEVhkUuoTk4qnvBoHwubCmxOliJPr1waU5gP3Qp/zUupv8dbxbMCV80reLv2kKDCT9io32FMu
 m+FJtUsF9Ggl5tFRuhJl1XXaGYLk/Lk=
X-Proofpoint-ORIG-GUID: a26mEv4qKyQw3l03CKasohBfcbR1NbhE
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

From: Thomas Huth <thuth@redhat.com>

The pseries-5.0 machine has already been disabled automatically
since it is older than 6 years. Remove this dead code now,
together with the now unused "pre_5_1_assoc" parts.

Signed-off-by: Thomas Huth <thuth@redhat.com>
Reviewed-by: Gautam Menghani <gautam@linux.ibm.com>
Message-ID: <20261201075536.40736-2-thuth@redhat.com>
Signed-off-by: Harsh Prateek Bora <harshpb@linux.ibm.com>
---
 include/hw/pci-host/spapr.h |  3 ---
 include/hw/ppc/spapr.h      |  1 -
 hw/ppc/spapr.c              | 19 -------------------
 hw/ppc/spapr_numa.c         |  9 +--------
 hw/ppc/spapr_pci.c          |  2 --
 5 files changed, 1 insertion(+), 33 deletions(-)

diff --git a/include/hw/pci-host/spapr.h b/include/hw/pci-host/spapr.h
index 0db87f1281..3c9344fc61 100644
--- a/include/hw/pci-host/spapr.h
+++ b/include/hw/pci-host/spapr.h
@@ -81,9 +81,6 @@ struct SpaprPhbState {
     uint32_t numa_node;
 
     bool pcie_ecs; /* Allow access to PCIe extended config space? */
-
-    /* Fields for migration compatibility hacks */
-    bool pre_5_1_assoc;
 };
 
 #define SPAPR_PCI_MEM_WIN_BUS_OFFSET 0x80000000ULL
diff --git a/include/hw/ppc/spapr.h b/include/hw/ppc/spapr.h
index 98a9099b8a..4db3a267ba 100644
--- a/include/hw/ppc/spapr.h
+++ b/include/hw/ppc/spapr.h
@@ -143,7 +143,6 @@ struct SpaprCapabilities {
 struct SpaprMachineClass {
     MachineClass parent_class;
 
-    bool pre_5_1_assoc_refpoints;
     bool pre_5_2_numa_associativity;
     bool pre_6_2_numa_affinity;
     SpaprResizeHpt resize_hpt_default;
diff --git a/hw/ppc/spapr.c b/hw/ppc/spapr.c
index 22327c373e..844fe7beb4 100644
--- a/hw/ppc/spapr.c
+++ b/hw/ppc/spapr.c
@@ -5010,25 +5010,6 @@ static void spapr_machine_5_1_class_options(MachineClass *mc)
 
 DEFINE_SPAPR_MACHINE(5, 1);
 
-/*
- * pseries-5.0
- */
-static void spapr_machine_5_0_class_options(MachineClass *mc)
-{
-    SpaprMachineClass *smc = SPAPR_MACHINE_CLASS(mc);
-    static GlobalProperty compat[] = {
-        { TYPE_SPAPR_PCI_HOST_BRIDGE, "pre-5.1-associativity", "on" },
-    };
-
-    spapr_machine_5_1_class_options(mc);
-    compat_props_add(mc->compat_props, hw_compat_5_0, hw_compat_5_0_len);
-    compat_props_add(mc->compat_props, compat, G_N_ELEMENTS(compat));
-    mc->numa_mem_supported = true;
-    smc->pre_5_1_assoc_refpoints = true;
-}
-
-DEFINE_SPAPR_MACHINE(5, 0);
-
 static void spapr_machine_register_types(void)
 {
     type_register_static(&spapr_machine_info);
diff --git a/hw/ppc/spapr_numa.c b/hw/ppc/spapr_numa.c
index ea6762d3d2..faa35f1227 100644
--- a/hw/ppc/spapr_numa.c
+++ b/hw/ppc/spapr_numa.c
@@ -283,9 +283,7 @@ static void spapr_numa_FORM1_affinity_init(SpaprMachineState *spapr,
         spapr->FORM1_assoc_array[i][0] = cpu_to_be32(FORM1_DIST_REF_POINTS);
 
         for (j = 1; j < FORM1_DIST_REF_POINTS; j++) {
-            uint32_t gpu_assoc = smc->pre_5_1_assoc_refpoints ?
-                                 SPAPR_GPU_NUMA_ID : cpu_to_be32(i);
-            spapr->FORM1_assoc_array[i][j] = gpu_assoc;
+            spapr->FORM1_assoc_array[i][j] = cpu_to_be32(i);
         }
 
         spapr->FORM1_assoc_array[i][FORM1_DIST_REF_POINTS] = cpu_to_be32(i);
@@ -471,11 +469,6 @@ static void spapr_numa_FORM1_write_rtas_dt(SpaprMachineState *spapr,
 
         memcpy(refpoints, legacy_refpoints, sizeof(legacy_refpoints));
         memcpy(maxdomains, legacy_maxdomains, sizeof(legacy_maxdomains));
-
-        /* pseries-5.0 and older reference-points array is {0x4, 0x4} */
-        if (smc->pre_5_1_assoc_refpoints) {
-            nr_refpoints = 2;
-        }
     }
 
     _FDT(fdt_setprop(fdt, rtas, "ibm,associativity-reference-points",
diff --git a/hw/ppc/spapr_pci.c b/hw/ppc/spapr_pci.c
index 837253d1ef..043a4a5d72 100644
--- a/hw/ppc/spapr_pci.c
+++ b/hw/ppc/spapr_pci.c
@@ -2043,8 +2043,6 @@ static const Property spapr_phb_properties[] = {
     DEFINE_PROP_UINT32("numa_node", SpaprPhbState, numa_node, -1),
     DEFINE_PROP_BOOL("pcie-extended-configuration-space", SpaprPhbState,
                      pcie_ecs, true),
-    DEFINE_PROP_BOOL("pre-5.1-associativity", SpaprPhbState,
-                     pre_5_1_assoc, false),
 };
 
 static const VMStateDescription vmstate_spapr_pci_lsi = {
-- 
2.52.0


