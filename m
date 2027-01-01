Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94BDA606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 19:04:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=gCTgrm9K
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjhvR-0000yy-A8; Fri, 01 Jan 2027 14:04:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xjhvF-0000jv-U7
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 14:04:21 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xjhvB-0007YJ-Ue
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 14:04:17 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 701J0Ooh3297896; Fri, 1 Jan 2027 19:04:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=bXevETppr9Cj8Ztpb
 Vh1escGxekWuMwW+hAL+b412FI=; b=gCTgrm9KW0JrGX/nIYYsSC85H8251uUtS
 SEuTfXCa5dZaPGg0b/vSbFFa3zTbXx9knOGw+QxdK5UMf9Joe2yfwZDxA8CD3ssj
 PdAkdKewMalXnJSOh2BejD+W+/HFTdNBt0TuYJPkwiZEaXn95rQXV4FJi0yUHpyS
 XE71yoHZH4ix0JrQ229IW+DFVcPFplAcVSJiqfbeQBzEO+cLocelwGunrPQpin92
 czqmmV4wAOAqoBdLreiMtNjmQItFyPHX84hInCYJraT/yHoyyLAfgf2L6L6RB3Ke
 SAcUI+CGFQgiUSe1ncbtQxFn6Bxmrstv315GAd6Lxc95tal/UP7zA==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt40edppv-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 19:04:12 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 701InREb2625834; Fri, 1 Jan 2027 19:04:12 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jvpqut22h-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 19:04:12 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 701J4BfL26411544
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 1 Jan 2027 19:04:11 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 2D33D58061;
 Fri,  1 Jan 2027 19:04:11 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D2E065803F;
 Fri,  1 Jan 2027 19:04:08 +0000 (GMT)
Received: from Mac.com (unknown [9.43.59.224])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri,  1 Jan 2027 19:04:08 +0000 (GMT)
From: Harsh Prateek Bora <harshpb@linux.ibm.com>
To: qemu-devel@nongnu.org
Cc: Thomas Huth <thuth@redhat.com>, Gautam Menghani <gautam@linux.ibm.com>
Subject: [PULL 07/18] hw/ppc/spapr: Remove obsolete code for the pseries-5.1
 machine
Date: Sat,  2 Jan 2027 00:33:29 +0530
Message-ID: <20270101190322.26493-27-harshpb@linux.ibm.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20270101190322.26493-20-harshpb@linux.ibm.com>
References: <20270101190322.26493-20-harshpb@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA3NSBTYWx0ZWRfX8V2XUlPOzyRK
 Y0daSYlNBzYSAan/zhAT/RFBpinMyyCMk46gq+MskLjynDU2C5BqWDhRobyjhdNyGiJ1LQw29D8
 su1kyHdaSQib2SCda5gjpAdp79l34So=
X-Proofpoint-ORIG-GUID: axQV5DPi2oQ71v6LhK7qh7IcLRo4O8bH
X-Proofpoint-GUID: axQV5DPi2oQ71v6LhK7qh7IcLRo4O8bH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA3NSBTYWx0ZWRfX8TuhB1whGkOh
 gaBTYjLfNwNXUi2rU4FNofhNQL32qSxusX+4xQjj88JlHUpBX7sG19lF/THaAu6NShk4ffayP6+
 qy/bUTV4wOLhUv+o4AsINqB78EdkFXK/2gPjbtyk+/I9+RL/UHkNE9fcHF4TU7cQ+ClAeZbbqdl
 SE6FEv+lL4A/NMnRJPCI/WVkmvUVxYa6siMBl40rpRGcqLUICfwwtE6uZQ1VeQXKrxCvxVdwPsK
 LSEvTlEkfVsvvUvxG2f4xcxn5zn7tSOLVLaYkKD+fpgfogvAXND+YAioBJ01/t3r4DixAZMheFv
 Rzkb+ovyO6FKld/KJMyEwW74PCyBkCyr4F0n6doIklZZ6ByFUTi2FQkB35zmUiT17f7rCh3uU9x
 gTlSzNKU7w7VNjKOjRDdIDLeVX4ea8J0K7HCEd6yEpaTa+KEd6d3KpHclqJxZzPXr4EJlREtm69
 GjSNcr7apNKhW8s/G4Q==
X-Authority-Analysis: v=2.4 cv=bufZl0ai c=1 sm=1 tr=0 ts=6b37f8ac cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=YY_-XKmoFe4A:10 a=f7IdgyKtn90A:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22
 a=20KFwNOVAAAA:8 a=VnNF1IyMAAAA:8 a=pvHbB-JRzky7h2pdTBgA:9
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Thomas Huth <thuth@redhat.com>

The pseries-5.1 machine has already been disabled automatically
since it is older than 6 years. Remove this dead code now,
together with the now unused "pre_5_2_numa_associativity" parts.

Signed-off-by: Thomas Huth <thuth@redhat.com>
Reviewed-by: Gautam Menghani <gautam@linux.ibm.com>
Message-ID: <20261201075536.40736-3-thuth@redhat.com>
Signed-off-by: Harsh Prateek Bora <harshpb@linux.ibm.com>
---
 include/hw/ppc/spapr.h |  1 -
 hw/ppc/spapr.c         | 14 --------------
 hw/ppc/spapr_numa.c    | 33 ++-------------------------------
 3 files changed, 2 insertions(+), 46 deletions(-)

diff --git a/include/hw/ppc/spapr.h b/include/hw/ppc/spapr.h
index 4db3a267ba..175aa8320c 100644
--- a/include/hw/ppc/spapr.h
+++ b/include/hw/ppc/spapr.h
@@ -143,7 +143,6 @@ struct SpaprCapabilities {
 struct SpaprMachineClass {
     MachineClass parent_class;
 
-    bool pre_5_2_numa_associativity;
     bool pre_6_2_numa_affinity;
     SpaprResizeHpt resize_hpt_default;
     SpaprCapabilities default_caps;
diff --git a/hw/ppc/spapr.c b/hw/ppc/spapr.c
index 844fe7beb4..b6bc86848d 100644
--- a/hw/ppc/spapr.c
+++ b/hw/ppc/spapr.c
@@ -4996,20 +4996,6 @@ static void spapr_machine_5_2_class_options(MachineClass *mc)
 
 DEFINE_SPAPR_MACHINE(5, 2);
 
-/*
- * pseries-5.1
- */
-static void spapr_machine_5_1_class_options(MachineClass *mc)
-{
-    SpaprMachineClass *smc = SPAPR_MACHINE_CLASS(mc);
-
-    spapr_machine_5_2_class_options(mc);
-    compat_props_add(mc->compat_props, hw_compat_5_1, hw_compat_5_1_len);
-    smc->pre_5_2_numa_associativity = true;
-}
-
-DEFINE_SPAPR_MACHINE(5, 1);
-
 static void spapr_machine_register_types(void)
 {
     type_register_static(&spapr_machine_info);
diff --git a/hw/ppc/spapr_numa.c b/hw/ppc/spapr_numa.c
index faa35f1227..fb47f3c736 100644
--- a/hw/ppc/spapr_numa.c
+++ b/hw/ppc/spapr_numa.c
@@ -261,7 +261,6 @@ static void spapr_numa_FORM1_affinity_check(MachineState *machine)
 static void spapr_numa_FORM1_affinity_init(SpaprMachineState *spapr,
                                            MachineState *machine)
 {
-    SpaprMachineClass *smc = SPAPR_MACHINE_GET_CLASS(spapr);
     int nb_numa_nodes = machine->numa_state->num_nodes;
     int i, j;
 
@@ -290,13 +289,10 @@ static void spapr_numa_FORM1_affinity_init(SpaprMachineState *spapr,
     }
 
     /*
-     * Guests pseries-5.1 and older uses zeroed associativity domains,
+     * Guests that have only one NUMA node use zeroed associativity domains,
      * i.e. no domain definition based on NUMA distance input.
-     *
-     * Same thing with guests that have only one NUMA node.
      */
-    if (smc->pre_5_2_numa_associativity ||
-        machine->numa_state->num_nodes <= 1) {
+    if (machine->numa_state->num_nodes <= 1) {
         return;
     }
 
@@ -430,7 +426,6 @@ static void spapr_numa_FORM1_write_rtas_dt(SpaprMachineState *spapr,
                                            void *fdt, int rtas)
 {
     MachineState *ms = MACHINE(spapr);
-    SpaprMachineClass *smc = SPAPR_MACHINE_GET_CLASS(spapr);
     uint32_t refpoints[] = {
         cpu_to_be32(0x4),
         cpu_to_be32(0x3),
@@ -447,30 +442,6 @@ static void spapr_numa_FORM1_write_rtas_dt(SpaprMachineState *spapr,
         cpu_to_be32(maxdomain)
     };
 
-    if (smc->pre_5_2_numa_associativity ||
-        ms->numa_state->num_nodes <= 1) {
-        uint32_t legacy_refpoints[] = {
-            cpu_to_be32(0x4),
-            cpu_to_be32(0x4),
-            cpu_to_be32(0x2),
-        };
-        uint32_t legacy_maxdomains[] = {
-            cpu_to_be32(4),
-            cpu_to_be32(0),
-            cpu_to_be32(0),
-            cpu_to_be32(0),
-            cpu_to_be32(maxdomain ? maxdomain : 1),
-        };
-
-        G_STATIC_ASSERT(sizeof(legacy_refpoints) <= sizeof(refpoints));
-        G_STATIC_ASSERT(sizeof(legacy_maxdomains) <= sizeof(maxdomains));
-
-        nr_refpoints = 3;
-
-        memcpy(refpoints, legacy_refpoints, sizeof(legacy_refpoints));
-        memcpy(maxdomains, legacy_maxdomains, sizeof(legacy_maxdomains));
-    }
-
     _FDT(fdt_setprop(fdt, rtas, "ibm,associativity-reference-points",
                      refpoints, nr_refpoints * sizeof(refpoints[0])));
 
-- 
2.52.0


